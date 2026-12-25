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

% === ABox: OCS 051/2024 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_051_2024','Contrato_OCS_051_2024.pdf','e8a9fd1094f2070cdb7fba2794d1f34aa6da954639939bc7d261c246a2d9605d',56).
fkm_document_for_contract('doc_ocs_051_2024','contrato_ocs_051_2024').
source_page('doc_ocs_051_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 051/2024 CONTRATO SAP Nº 4400005804 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CERTISIGN CERTIFICADORA DIGITAL S/A, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CERTISIGN CERTIFICADORA DIGITAL S/A, com sede em Avenida Brigadeiro Faria Lima nº 1.485, 6º andar da Torre Norte do Condomínio Centro Empresarial Mario Garnero, Pinheiros, CEP 01451-001 – São Paulo, SP, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.554.285/0001-75, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_051_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores referente ao lote II - Certificados internacionais SSL para uso em servidores Web -, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua assinatura ou de 14/12/2023, o que ocorrer por último. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2').
source_page('doc_ocs_051_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 77.000,00 (setenta e sete mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 3').
source_page('doc_ocs_051_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal 4').
source_page('doc_ocs_051_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício 5').
source_page('doc_ocs_051_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. 6').
source_page('doc_ocs_051_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 02/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea 7').
source_page('doc_ocs_051_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do 8').
source_page('doc_ocs_051_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; 9').
source_page('doc_ocs_051_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço; XIII. a Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato; XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado. 10').
source_page('doc_ocs_051_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, 11').
source_page('doc_ocs_051_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; 12').
source_page('doc_ocs_051_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; 13').
source_page('doc_ocs_051_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; 14').
source_page('doc_ocs_051_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a 15').
source_page('doc_ocs_051_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 16').
source_page('doc_ocs_051_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, EDUARDO CARNEIRO DA CUNHA, que atualmente exerce a função de Coordenador de Serviço da ATI /DESET/GINF, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática 17').
source_page('doc_ocs_051_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do 18').
source_page('doc_ocs_051_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. 19').
source_page('doc_ocs_051_2024',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à 20').
source_page('doc_ocs_051_2024',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; 21').
source_page('doc_ocs_051_2024',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá 22').
source_page('doc_ocs_051_2024',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina. RAFAEL BASTOS Assinado DIOGO MORENO Assinado de forma digital de forma digital por RAFAEL BASTOS por DIOGO MORENO PEREIRA PEREIRA PEIXOTO:01283 PEIXOTO:01283566770 Dados: 2024.02.29 GOMES:0927844 GOMES:09278449741 566770 10:56:55 -03''00'' 9741 Dados: 2024.02.29 11:44:48 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES DIEGO FERREIRA Assinado de forma digital por DIEGO FERREIRA MARTINS:0462591 MARTINS:04625910692 Dados: 2024.02.27 17:18:12 0692 -03''00'' _____________________________________________________________________ CERTISIGN CERTIFICADORA DIGITAL S/A Testemunhas: Assinado de forma ALISON DE OLIVEIRA digital por ALISON DE 2024.02.29 GONCALVES OLIVEIRA GONCALVES SOUZA:4124976682 SOUZA:41249766826 14:39:14 Assinado digitalmente por Leonardo de Barros C. Neves Dados: 2024.02.27 6 __________________________________ 16:30:30 -03''00'' -03''00'' __________________________________ 23').
source_page('doc_ocs_051_2024',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses). 1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 1- Lote I Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30 1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) Até 100 de propósito específico 3 SAN (subject alternative name) para certificado digital internacional Até 140 SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico 1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60 1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4- Lote IV Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20 24').
source_page('doc_ocs_051_2024',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento – CMP Tabela 5- Lote V Id Descrição do certificado Quantidade 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10 1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 6 - Lote VI Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP C. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE 25').
source_page('doc_ocs_051_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA. 3. DESCRIÇÃO DO OBJETO 3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem. 3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão. 3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços 3.3.1. Certificado digital e-Social (A1) 3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social – Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil; 3.3.1.2. O Certificado Digital deve atender às especificações do “Manual de Orientação do e-Social”1. 3.3.2. Certificado digital e-CNPJ (A3) 3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil; 3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). 3.3.2.3. Gestão dos tokens no BNDES 3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9. 3.3.3. Visitas solicitadas 3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 1 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf 26').
source_page('doc_ocs_051_2024',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.4. Lote II: Certificados internacionais SSL para uso em servidores Web 3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores; 3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis. 3.4.3. Certificado digital internacional SSL OV Wildcard 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado. 3.4.4. Certificado digital internacional SSL OV de propósito específico 3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br. 3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional. 3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado; 3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV 3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4 3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado; 3.4.6. Certificado digital internacional SSL EV de propósito específico 3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo; 3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; 2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 5.2.-Certificados-ICP-Brasil 27').
source_page('doc_ocs_051_2024',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF) 3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3); 3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES; 3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). 3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI. 3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas. 3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança – PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital; 3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais; 3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação; 3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS); 3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares; 3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens. 3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou por videoconferência. 3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em qualquer uma das unidades funcionais do BNDES listadas no item 2. 3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para atendimento nos seus postos de atendimento. 28').
source_page('doc_ocs_051_2024',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso. 3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas “visitas solicitadas” pelo BNDES e devem ser executadas pela Contratada para garantir a prestação do serviço no prazo contratado e sem custos adicionais para o BNDES. 3.5.10. Renovação de certificado digital e-CPF (A3) 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na emissão do certificado. 3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada. 3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário. 3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original. 3.5.11. Gestão dos tokens no BNDES 3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9. 3.5.12. Visitas solicitadas 3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB 3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil 3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil3 ou documentação que vier a sucedê-lo. 3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil 3 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 5.2.-Certificados-ICP-Brasil 29').
source_page('doc_ocs_051_2024',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo. 3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil 3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo. 3.6.4. Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1) 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil; 3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP-Brasil; 3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo. 3.6.5. Visitas solicitadas 3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP 3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil; 3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança – Módulo de compensação de boletos de pagamento CMP – em sua última versão, da Nuclea (antiga Câmara Interbancária de Pagamentos – CIP) ou em manual que vier a sucedê-lo. 4 Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 5.2.-Certificados-ICP-Brasil 5 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 5.2.-Certificados-ICP-Brasil 6 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf 7 30').
source_page('doc_ocs_051_2024',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.7.3. Visitas solicitadas 3.7.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 3.8. Lote VI - Certificados digitais padrão ICP-Brasil (A1) servidores e serviços 3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1) 3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produção ou homologação, do tipo A1, emitido em hierarquia válida e atual da ICP-Brasil e campo obrigatório SERIALNUMBER contendo o CNPJ do BNDES para utilização nas integrações com o FGC e o BB (Banco do Brasil); 3.8.1.2. O Certificado Digital deve atender às especificações do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuições” e “Manual para Instituição Associada para a integração com o BB”, definidos pelo FGC e pelo BB, disponíveis no portal do FGC a seguir, ou outros que venham a substituí-los: FGC-Censo8 FGC-Contribuições9 FGC-BB10 3.8.2. Certificado digital Cadastro Positivo (A1) 3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP), tipo A1, padrão ICP-Brasil; 3.8.2.2. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no “Manual de Segurança da RSFN”; 3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do manual técnico da Câmara de Cessão de Crédito – C3 – em sua última versão. A C3 é parte integrante da Nuclea. 3.8.3. Certificado digital Infoconv (A1) 3.8.3.1. Certificados digitais de servidor para uso por empresas ou órgãos da administração pública, que assinam contratos com a Receita Federal e com o Serviço Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informações para Convenentes via WebServices (INFOCONV), tipo A1, padrão ICP- Brasil; 8 https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf 9 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf 10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v10-publicado- em-20211207.pdf 31').
source_page('doc_ocs_051_2024',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. 3.8.4. Visitas solicitadas 3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 3.9. Funcionamento e garantia dos tokens para certificados A3 3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato 3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais. 3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens. 3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada. 3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES. 3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido. 3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada. 3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los. 3.9.1. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PIN sem bloquear o respectivo PIN. 3.9.2. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK. 3.9.3. A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. 3.9.3.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados. 32').
source_page('doc_ocs_051_2024',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.9.3.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES. 3.9.4. A Contratada deverá prestar efetivo suporte à instalação do software necessário para o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento. 3.9.5. A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento feito pelo BNDES. 3.9.6. Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. 3.10. Visitas solicitadas pelo BNDES 3.10.1. As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil. 3.10.2. Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia. 3.10.3. As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local). 3.10.4. As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar. 3.10.5. As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido: 3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. 3.10.5.2. Segundo, por validação por videoconferência. 3.10.5.3. Por último, a opção da validação por visita presencial solicitada. 4. CONDIÇÕES GERAIS 4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação. 33').
source_page('doc_ocs_051_2024',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. 4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC. 4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo. 4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil. 4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES. 4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados; 4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados. 4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. 4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. 4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. 4.10. Não será permitida a subcontratação para os serviços objeto desta contratação. 4.11. A Contratada poderá se utilizar de Autoridades de Registro desde que tenham vinculação com a própria Autoridade Certificadora, ou que possuam acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI – Instituto Nacional de Tecnologia da Informação. 34').
source_page('doc_ocs_051_2024',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão de certificados de validade internacional. 4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES. 4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.3 Iniciar atendimento / suporte a instalação de 3.9.4 Até 1 dia software Terminar atendimento / suporte a instalação de 3.9.4 Até 10 dias software Substituir token Até 10 dias 3.9.6 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3 4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo à Contratada qualquer substituição que se faça necessária devido a substituição, atualização ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES. 4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital. 5. REQUISITOS DA PROPOSTA 5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 35').
source_page('doc_ocs_051_2024',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.2.1. Descrição clara do Lote do OBJETO a que se refere. 5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 5.2.3. Identificação do responsável, com seu CPF e e-mail. 5.2.4. Data e assinatura do responsável. 5.2.5. Prazo de validade da proposta. 5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. 5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE. 5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; 5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital 5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 36').
source_page('doc_ocs_051_2024',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.13. Comprovação que está credenciada como Autoridade Certificadora no Instituto Nacional de Tecnologia da Informação – disponível em https://www.gov.br/iti/pt-br/assuntos/icp- brasil/autoridades-certificadoras. 6. AJUSTES DE PAGAMENTO 6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item 4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de pagamento, à aplicação das penalidades previstas no item 7. 6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura. 6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 7. PENALIDADES 7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 7.1.1. Advertência; 7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das obrigações contratuais; e 7.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 37').
source_page('doc_ocs_051_2024',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 8. PRAZO DE VIGÊNCIA DO CONTRATO 8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 ou da data de assinatura do contrato, o que ocorrer por último. 9. CONDIÇÕES DE PAGAMENTO 9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado: 9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade; 9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e 9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade. 9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto: 9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e 9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados. 9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a Nota Fiscal/Fatura correspondente ao objeto recebido. 9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados digitais e as visitas destinadas à emissão dos certificados digitais. 9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às visitas realizadas. 9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão. 38').
source_page('doc_ocs_051_2024',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 10. REAJUSTE 10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI 11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) 11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: 11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. 11.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 11.1.2.1. É responsabilidade do preposto: 11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados; 11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados; 11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada; 11.1.2.1.4. Informar a documentação necessária para a validação do certificado; 11.1.2.1.5. Orientar na resolução de pendências da validação da documentação; 11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; 11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; 11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados; 11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; 11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. 11.1.3. A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato. 39').
source_page('doc_ocs_051_2024',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 11.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 11.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais; 11.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 11.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 11.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 11.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; 12. VALOR ESTIMADO DA LICITAÇÃO 12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). 12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: 40').
source_page('doc_ocs_051_2024',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 10- Estimativa lote I Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00 Valor total global ==> R$ 55.972,40 12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==> 229.782,00 12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) R$ 1 Certificado digital e-CPF (A3) Até 1.500 R$ 381.000,00 254,00 Certificado digital e-CPF em nuvem R$ 2 Até 2.500 R$ 512.375,00 (A3) 204,95 Renovação certificado digital e-CPF R$ 3 Até 750 R$ 195.472,50 (A3) 260,63 R$ 4 Visitas solicitadas Até 60 R$ 23.400,00 390,00 R$ Valor total global ==> 1.112.247,50 41').
source_page('doc_ocs_051_2024',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) Tabela 13- Estimativa lote IV Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1) Certificado digital para 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) Certificado digital SPB – 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 R$ Valor total global ==> 107.179,00 12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento Até 20 R$ 1.890,00 R$ 37.800,00 - CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00 12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 2 Até 20 R$ 1.883,00 R$ 37.660,00 (A1) 42').
source_page('doc_ocs_051_2024',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00 Valor total global ==> R$ 114.370,00 43').
source_page('doc_ocs_051_2024',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 44').
source_page('doc_ocs_051_2024',45,'CertiSign Pregao Eletrénico n° 013/2023 Banco Nacional de Desenvolvimento Econémico e Social - BNDES Abertura: 02.01.2024 as 15h00min ANEXO II PROPOSTA COMERCIAL O Licitante Certisign Certificadora Digital S/A, declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregdo em referéncia, bem como todas as condigées de execug&o do objeto, propondo sua execug&o pelo valor global de R$ 77.000,00 (Setenta e sete mil reais), observado(s) 0(s) valor(es) unitario(s) cotado(s) nas(s) planilha(s) acima Declara ainda, conforme disposto no Anexo | da Instrugaéo Normativa SGD/ME n° 01/2019, baseada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhista, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Certisign Certificadora Digital S/A informa que a validade da presente proposta é de 60 (sessenta) dias, a contar da data da abertura da sessdo publica. Lote 02 Item Descri¢cao Qtde. | Unid. Valor Unitario Valor Total Certificado digital internacional SSL OV | 30 Unid. | R$ 1.012,00 R$ 30.360,00 01 (Organization Validation) Wildcard (mil e doze reais) (trinta mil trezentos e sessenta reais) Certificado digital internacional SSL OV | 100 Unid. | R$ 306,00 R$ 30.600,00 02 (Organization Validation) de proposito especifico (trezentos e seis reais) | (trinta mil e seiscentos reais) SAN (subject alternative name) para Certificado 140 Unid. | R$ 46,00 R$ 6.440,00 03 digital internacional SSL OV (quarenta e seis reais) | (seis mil quatrocentos e quarenta reais) Certificado digital internacional SSL EV (Extended | 20 Unid. | R$ 480,00 R$ 9.600,00 04 Validation) de proposito especifico (quatrocentos e oitenta | (nove mil e seiscentos reais) reais) Valor Total: R$ 77.000,00 (Setenta e sete mil reais). Declaramos que nos pregos cotados estao inclusas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis. Declaramos que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas Dados da empresa: Razao Social: Certisign Certificadora Digital S/A Este documento foi assinado digitalmente por Marcelo Cardoso Barbara Junior _ Para verificar as assinaturas va ao site https://certisign portaldeassinaturas.com.br/VerificadorAssinaturas/VerficaMwwecenmsion com br FAES-D049-D181-7DBD. a ao a ~ & 9 ® $ 3 & Ww < ra ° 2 3 ° ® N 5 ® S 3 8 2 Gy > 3 £ 2 ro £ Q 8 < S $ % Ss = G 2 5 E 8 8 Pa £ S = 3 g S — G a ° 2 5 = & ° 2 G = 5 a 2 = 3 3 & 3S 2 g S a > 2 t 5 g Fr a £ = £ ao Este documento foi assinado di Para verificar as assit').
source_page('doc_ocs_051_2024',46,'Endereço: Avenida Brigadeiro Faria Lima, 1485 - 6 º andar | torre norte ± CEP 01452-002 ± Pinheiros - São Paulo SP e-mail: editais@certisign.com.br CNPJ (MF): 01.554.285/0001-75 Inscrição Estadual: 149.714.249.119 Inscrição Municipal: 3.641.489-1 Banco Itaú Unibanco S.A. - Agência: 8738 Conta Corrente: 01641-2 Dados dos responsáveis para assinatura do contrato: Nome: Marco Americo Deneszczuk Antonio Para verificar as assinaturas vá ao site https://certisign.portaldeassinaturas.com.br/VerificadorAssinaturas/Verificador/ e utilize o código FAE5-D049-D181-7DBD. Nacionalidade: Estado Civil: RG nº: ; CPF nº: ; Domicílio: ; Cargo/Função ocupada: Diretor; Nome: John Christer Salén Nacionalidade: Estado Civil: RG nº: ; CPF nº: ; Domicílio: ; Cargo/Função ocupada: Diretor; Outras Considerações A Certisign emite somente a Nota Fiscal na versão eletrônica (NF-e), documento este que substitui as tradicionais notas fiscais impressas, conforme portaria SF nº 72/2006 da prefeitura de São Paulo e ajuste SINIEF (Sistema Nacional de Informações Econômicas e Fiscais) 07/05. O link para acesso a Nota Fiscal eletrônica de serviços (certificados digitais) é enviada pela Prefeitura de São Paulo (o email remetente é nfe-auto@prefeitura.sp.gov.br) para o endereço de e-mail cadastrado para recebimento de notas fiscais eletrônicas junto à Prefeitura. Caso não haja nenhum endereço de e-mail cadastrado, a nota fiscal de serviços eletrônica será encaminhada para o e-mail indicado no aceite de faturamento. Obs.: Caso necessite consulte, após 5 dias, sua NFe no link https://nfe.prefeitura.sp.gov.br . O link para acesso a Nota Fiscal Eletrônica de venda de mercadoria (token, smart card e leitoras) será enviado pela SEFAZ SP - Secretaria da Fazenda do Estado de São Paulo (o e-mail remetente é microsigafin@certisign.com.br) para o e-mail de cobrança cadastrado no momento do pedido (endereço de entrega da Nota Fiscal eletrônica). Este documento foi assinado digitalmente por Marcelo Cardoso Barbara Junior. Importante: Desabilite o filtro anti-spam para os endereços de e-mail acima, caso contrário a Nota Fiscal Eletrônica não será recebida. São Paulo, 02 de janeiro de 2024. ___________________________________ Certisign Certificadora Digital S/A CNPJ: 01.554.285/0001-75 Marcelo Cardoso Barbara Junior Procurador CPF: RG nº: Este documento foi assinado digitalmente por Marcelo Cardoso Barbara Junior. wwwecertisign Para verificar as assinaturas vá ao site https://certisign.portaldeassinaturas.com.br/VerificadorAssinaturas/Verificador/ com br utilize o código FAE5-D049-D181-7DBD.').
source_page('doc_ocs_051_2024',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução penalidades. contratual. Fatos retardadores ou impeditivos Período sem da execução do Contrato próprios certificado digital e Planejamento Contratada do risco ordinário da atividade aplicação de empresarial. empresarial ou da execução. penalidades. Cumprimento pelo Risco Atinente BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade Planejamento diminuição do lucro Contratada empresarial, bem como por erro da tributário. da Contratada. Contratada na avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção serviço. cambial (hedge). Risco da Elevação dos custos operacionais Atividade para o desenvolvimento da Empresarial atividade empresarial em geral e Aumento do custo Reajuste anual de para a execução do objeto em do produto e/ou do BNDES preço. particular, tais como aumento de serviço. preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando Planejamento superior ao índice de reajuste Aumento do custo Contratada empresarial. previsto na Cláusula de Equilíbrio do produto e/ou do Econômico- Financeiro do Contrato. serviço. Ressarcimento, Geração de custos pela Contratada, trabalhistas e/ou ou retenção de Responsabilização do BNDES por previdenciários para pagamento e Riscos verbas trabalhistas e o BNDES, além de compensação Trabalhista e previdenciárias dos profissionais da eventuais Contratada com valores a Previdenciário Contratada alocados na execução honorários esta devidos, da do objeto contratual. advocatícios, multas quantia e verbas despendida pelo sucumbenciais. BNDES. 47').
source_page('doc_ocs_051_2024',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de Risco recolhimento indevido em valor Débito ou pagamento e Tributário menor ou maior que o necessário, crédito tributário compensação Contratada e Fiscal (não ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando devido, sem tributário). esta devidos, da que haja culpa do BNDES. quantia despendida pelo BNDES. 48').
source_page('doc_ocs_051_2024',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL CERTISIGN CERTIFICADORA DIGITAL S/A, com sede na em Avenida Brigadeiro Faria Lima nº 1.485, 6º andar da Torre Norte do Condomínio Centro Empresarial Mario Garnero, Pinheiros, CEP 01451-001 – São Paulo, SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.554.285/0001-75, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. – BNDESPAR e Agência Especial de Financiamento Industrial S.A. – FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 051/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 49').
source_page('doc_ocs_051_2024',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 051/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 051/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 051/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 50').
source_page('doc_ocs_051_2024',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 051/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 51').
source_page('doc_ocs_051_2024',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 051/2024. DE ACORDO, DIEGO FERREIRA Assinado de forma digital por MARTINS:046259 DIEGO FERREIRA MARTINS:04625910692 10692 Dados: 2024.02.27 17:18:44 -03''00'' RESPONSÁVEL 52').
source_page('doc_ocs_051_2024',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS TERCEIRIZADOS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 051/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 53').
source_page('doc_ocs_051_2024',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 051/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 051/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 051/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 54').
source_page('doc_ocs_051_2024',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 051/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 55').
source_page('doc_ocs_051_2024',56,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 051/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 56').
source_page_extraction_method('doc_ocs_051_2024',45,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_051_2024','legal_service_agreement').
instance_of('c051_2024_provider','agent').
instance_of('c051_2024_customer','agent').
contract('contrato_ocs_051_2024').
plays_role('c051_2024_provider','hired_service_provider_role','contrato_ocs_051_2024').
plays_role('c051_2024_customer','service_customer_role','contrato_ocs_051_2024').
contract_metadata('contrato_ocs_051_2024','numero_ocs','051/2024').
contract_metadata_source('contrato_ocs_051_2024','numero_ocs','doc_ocs_051_2024',1).
contract_metadata('contrato_ocs_051_2024','numero_sap','4400005804').
contract_metadata_source('contrato_ocs_051_2024','numero_sap','doc_ocs_051_2024',1).
contract_metadata('contrato_ocs_051_2024','contratado','CERTISIGN CERTIFICADORA DIGITAL S/A').
contract_metadata_source('contrato_ocs_051_2024','contratado','doc_ocs_051_2024',1).
contract_metadata('contrato_ocs_051_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_051_2024','contratante','doc_ocs_051_2024',1).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00001','Preambulo','CONTRATO SAP Nº 4400005804').
clause_of('c051_2024_main_00001','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',1,'Preambulo','CONTRATO SAP Nº 4400005804').
contract_source_location('doc_ocs_051_2024',1,pages([1])).
contract_provenance('c051_2024_main_00001','doc_ocs_051_2024',paragraphs([1])).
contract_provenance_page('c051_2024_main_00001','doc_ocs_051_2024',pages([1])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CERTISIGN CERTIFICADORA DIGITAL S/A, NA FORMA ABAIXO:').
clause_of('c051_2024_main_00002','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E CERTISIGN CERTIFICADORA DIGITAL S/A, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_051_2024',2,pages([1])).
contract_provenance('c051_2024_main_00002','doc_ocs_051_2024',paragraphs([2])).
contract_provenance_page('c051_2024_main_00002','doc_ocs_051_2024',pages([1])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CERTISIGN CERTIFICADORA DIGITAL S/A, com sede em Avenida Brigadeiro Faria Lima nº 1.485, 6º andar da Torre Norte do Condomínio Centro Empresarial Mario Garnero, Pinheiros, CEP 01451-001 – São Paulo, SP, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.554.285/0001-75, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c051_2024_main_00003','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e CERTISIGN CERTIFICADORA DIGITAL S/A, com sede em Avenida Brigadeiro Faria Lima nº 1.485, 6º andar da Torre Norte do Condomínio Centro Empresarial Mario Garnero, Pinheiros, CEP 01451-001 – São Paulo, SP, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.554.285/0001-75, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_051_2024',3,pages([1])).
contract_provenance('c051_2024_main_00003','doc_ocs_051_2024',paragraphs([3])).
contract_provenance_page('c051_2024_main_00003','doc_ocs_051_2024',pages([1])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores referente ao lote II - Certificados internacionais SSL para uso em servidores Web -, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c051_2024_main_00004','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores referente ao lote II - Certificados internacionais SSL para uso em servidores Web -, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_051_2024',4,pages([2])).
contract_provenance('c051_2024_main_00004','doc_ocs_051_2024',paragraphs([4])).
contract_provenance_page('c051_2024_main_00004','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua assinatura ou de 14/12/2023, o que ocorrer por último.').
clause_of('c051_2024_main_00005','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua assinatura ou de 14/12/2023, o que ocorrer por último.').
contract_source_location('doc_ocs_051_2024',5,pages([2])).
contract_provenance('c051_2024_main_00005','doc_ocs_051_2024',paragraphs([5])).
contract_provenance_page('c051_2024_main_00005','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00006','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c051_2024_main_00006','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',6,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_051_2024',6,pages([2])).
contract_provenance('c051_2024_main_00006','doc_ocs_051_2024',paragraphs([6])).
contract_provenance_page('c051_2024_main_00006','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00007','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c051_2024_main_00007','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',7,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_051_2024',7,pages([2])).
contract_provenance('c051_2024_main_00007','doc_ocs_051_2024',paragraphs([7])).
contract_provenance_page('c051_2024_main_00007','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c051_2024_main_00008','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_051_2024',8,pages([2])).
contract_provenance('c051_2024_main_00008','doc_ocs_051_2024',paragraphs([8])).
contract_provenance_page('c051_2024_main_00008','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00009','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c051_2024_main_00009','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',9,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_051_2024',9,pages([2])).
contract_provenance('c051_2024_main_00009','doc_ocs_051_2024',paragraphs([9])).
contract_provenance_page('c051_2024_main_00009','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00010','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 77.000,00 (setenta e sete mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c051_2024_main_00010','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',10,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 77.000,00 (setenta e sete mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_051_2024',10,pages([3])).
contract_provenance('c051_2024_main_00010','doc_ocs_051_2024',paragraphs([10])).
contract_provenance_page('c051_2024_main_00010','doc_ocs_051_2024',pages([3])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00011','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c051_2024_main_00011','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',11,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_051_2024',11,pages([3])).
contract_provenance('c051_2024_main_00011','doc_ocs_051_2024',paragraphs([11])).
contract_provenance_page('c051_2024_main_00011','doc_ocs_051_2024',pages([3])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00012','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c051_2024_main_00012','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',12,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_051_2024',12,pages([3])).
contract_provenance('c051_2024_main_00012','doc_ocs_051_2024',paragraphs([12])).
contract_provenance_page('c051_2024_main_00012','doc_ocs_051_2024',pages([3])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00013','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c051_2024_main_00013','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',13,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_051_2024',13,pages([3])).
contract_provenance('c051_2024_main_00013','doc_ocs_051_2024',paragraphs([13])).
contract_provenance_page('c051_2024_main_00013','doc_ocs_051_2024',pages([3])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00014','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c051_2024_main_00014','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',14,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_051_2024',14,pages([3])).
contract_provenance('c051_2024_main_00014','doc_ocs_051_2024',paragraphs([14])).
contract_provenance_page('c051_2024_main_00014','doc_ocs_051_2024',pages([3])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00015','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c051_2024_main_00015','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',15,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_051_2024',15,pages([3])).
contract_provenance('c051_2024_main_00015','doc_ocs_051_2024',paragraphs([15])).
contract_provenance_page('c051_2024_main_00015','doc_ocs_051_2024',pages([3])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00016','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c051_2024_main_00016','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',16,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_051_2024',16,pages([4])).
contract_provenance('c051_2024_main_00016','doc_ocs_051_2024',paragraphs([16])).
contract_provenance_page('c051_2024_main_00016','doc_ocs_051_2024',pages([4])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00017','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c051_2024_main_00017','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',17,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_051_2024',17,pages([4])).
contract_provenance('c051_2024_main_00017','doc_ocs_051_2024',paragraphs([17])).
contract_provenance_page('c051_2024_main_00017','doc_ocs_051_2024',pages([4])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00018','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c051_2024_main_00018','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',18,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_051_2024',18,pages([4])).
contract_provenance('c051_2024_main_00018','doc_ocs_051_2024',paragraphs([18])).
contract_provenance_page('c051_2024_main_00018','doc_ocs_051_2024',pages([4])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c051_2024_main_00019','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',19,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_051_2024',19,pages([4])).
contract_provenance('c051_2024_main_00019','doc_ocs_051_2024',paragraphs([19])).
contract_provenance_page('c051_2024_main_00019','doc_ocs_051_2024',pages([4])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal').
clause_of('c051_2024_main_00020','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal').
contract_source_location('doc_ocs_051_2024',20,pages([4])).
contract_provenance('c051_2024_main_00020','doc_ocs_051_2024',paragraphs([20])).
contract_provenance_page('c051_2024_main_00020','doc_ocs_051_2024',pages([4])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c051_2024_main_00021','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',21,'CLÁUSULA SÉTIMA – PAGAMENTO','exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_051_2024',21,pages([5])).
contract_provenance('c051_2024_main_00021','doc_ocs_051_2024',paragraphs([21])).
contract_provenance_page('c051_2024_main_00021','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c051_2024_main_00022','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_051_2024',22,pages([5])).
contract_provenance('c051_2024_main_00022','doc_ocs_051_2024',paragraphs([22])).
contract_provenance_page('c051_2024_main_00022','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c051_2024_main_00023','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',23,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_051_2024',23,pages([5])).
contract_provenance('c051_2024_main_00023','doc_ocs_051_2024',paragraphs([23])).
contract_provenance_page('c051_2024_main_00023','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c051_2024_main_00024','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',24,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_051_2024',24,pages([5])).
contract_provenance('c051_2024_main_00024','doc_ocs_051_2024',paragraphs([24])).
contract_provenance_page('c051_2024_main_00024','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c051_2024_main_00025','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',25,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_051_2024',25,pages([5])).
contract_provenance('c051_2024_main_00025','doc_ocs_051_2024',paragraphs([25])).
contract_provenance_page('c051_2024_main_00025','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c051_2024_main_00026','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',26,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_051_2024',26,pages([5])).
contract_provenance('c051_2024_main_00026','doc_ocs_051_2024',paragraphs([26])).
contract_provenance_page('c051_2024_main_00026','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c051_2024_main_00027','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',27,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_051_2024',27,pages([5])).
contract_provenance('c051_2024_main_00027','doc_ocs_051_2024',paragraphs([27])).
contract_provenance_page('c051_2024_main_00027','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c051_2024_main_00028','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',28,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_051_2024',28,pages([5])).
contract_provenance('c051_2024_main_00028','doc_ocs_051_2024',paragraphs([28])).
contract_provenance_page('c051_2024_main_00028','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c051_2024_main_00029','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',29,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_051_2024',29,pages([5])).
contract_provenance('c051_2024_main_00029','doc_ocs_051_2024',paragraphs([29])).
contract_provenance_page('c051_2024_main_00029','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c051_2024_main_00030','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',30,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_051_2024',30,pages([5])).
contract_provenance('c051_2024_main_00030','doc_ocs_051_2024',paragraphs([30])).
contract_provenance_page('c051_2024_main_00030','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c051_2024_main_00031','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',31,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_051_2024',31,pages([5])).
contract_provenance('c051_2024_main_00031','doc_ocs_051_2024',paragraphs([31])).
contract_provenance_page('c051_2024_main_00031','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c051_2024_main_00032','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',32,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_051_2024',32,pages([5])).
contract_provenance('c051_2024_main_00032','doc_ocs_051_2024',paragraphs([32])).
contract_provenance_page('c051_2024_main_00032','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c051_2024_main_00033','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',33,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_051_2024',33,pages([5])).
contract_provenance('c051_2024_main_00033','doc_ocs_051_2024',paragraphs([33])).
contract_provenance_page('c051_2024_main_00033','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c051_2024_main_00034','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',34,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_051_2024',34,pages([5])).
contract_provenance('c051_2024_main_00034','doc_ocs_051_2024',paragraphs([34])).
contract_provenance_page('c051_2024_main_00034','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c051_2024_main_00035','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',35,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_051_2024',35,pages([5])).
contract_provenance('c051_2024_main_00035','doc_ocs_051_2024',paragraphs([35])).
contract_provenance_page('c051_2024_main_00035','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c051_2024_main_00036','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_051_2024',36,pages([5])).
contract_provenance('c051_2024_main_00036','doc_ocs_051_2024',paragraphs([36])).
contract_provenance_page('c051_2024_main_00036','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c051_2024_main_00037','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_051_2024',37,pages([5])).
contract_provenance('c051_2024_main_00037','doc_ocs_051_2024',paragraphs([37])).
contract_provenance_page('c051_2024_main_00037','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício').
clause_of('c051_2024_main_00038','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',38,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício').
contract_source_location('doc_ocs_051_2024',38,pages([5])).
contract_provenance('c051_2024_main_00038','doc_ocs_051_2024',paragraphs([38])).
contract_provenance_page('c051_2024_main_00038','doc_ocs_051_2024',pages([5])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c051_2024_main_00039','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',39,'CLÁUSULA SÉTIMA – PAGAMENTO','fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_051_2024',39,pages([6])).
contract_provenance('c051_2024_main_00039','doc_ocs_051_2024',paragraphs([39])).
contract_provenance_page('c051_2024_main_00039','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c051_2024_main_00040','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_051_2024',40,pages([6])).
contract_provenance('c051_2024_main_00040','doc_ocs_051_2024',paragraphs([40])).
contract_provenance_page('c051_2024_main_00040','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c051_2024_main_00041','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_051_2024',41,pages([6])).
contract_provenance('c051_2024_main_00041','doc_ocs_051_2024',paragraphs([41])).
contract_provenance_page('c051_2024_main_00041','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c051_2024_main_00042','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_051_2024',42,pages([6])).
contract_provenance('c051_2024_main_00042','doc_ocs_051_2024',paragraphs([42])).
contract_provenance_page('c051_2024_main_00042','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c051_2024_main_00043','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',43,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_051_2024',43,pages([6])).
contract_provenance('c051_2024_main_00043','doc_ocs_051_2024',paragraphs([43])).
contract_provenance_page('c051_2024_main_00043','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c051_2024_main_00044','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',44,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_051_2024',44,pages([6])).
contract_provenance('c051_2024_main_00044','doc_ocs_051_2024',paragraphs([44])).
contract_provenance_page('c051_2024_main_00044','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c051_2024_main_00045','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',45,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_051_2024',45,pages([6])).
contract_provenance('c051_2024_main_00045','doc_ocs_051_2024',paragraphs([45])).
contract_provenance_page('c051_2024_main_00045','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c051_2024_main_00046','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',46,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_051_2024',46,pages([6])).
contract_provenance('c051_2024_main_00046','doc_ocs_051_2024',paragraphs([46])).
contract_provenance_page('c051_2024_main_00046','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c051_2024_main_00047','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_051_2024',47,pages([6])).
contract_provenance('c051_2024_main_00047','doc_ocs_051_2024',paragraphs([47])).
contract_provenance_page('c051_2024_main_00047','doc_ocs_051_2024',pages([6])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c051_2024_main_00048','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_051_2024',48,pages([7])).
contract_provenance('c051_2024_main_00048','doc_ocs_051_2024',paragraphs([48])).
contract_provenance_page('c051_2024_main_00048','doc_ocs_051_2024',pages([7])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c051_2024_main_00049','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_051_2024',49,pages([7])).
contract_provenance('c051_2024_main_00049','doc_ocs_051_2024',paragraphs([49])).
contract_provenance_page('c051_2024_main_00049','doc_ocs_051_2024',pages([7])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c051_2024_main_00050','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_051_2024',50,pages([7])).
contract_provenance('c051_2024_main_00050','doc_ocs_051_2024',paragraphs([50])).
contract_provenance_page('c051_2024_main_00050','doc_ocs_051_2024',pages([7])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c051_2024_main_00051','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_051_2024',51,pages([7])).
contract_provenance('c051_2024_main_00051','doc_ocs_051_2024',paragraphs([51])).
contract_provenance_page('c051_2024_main_00051','doc_ocs_051_2024',pages([7])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 02/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c051_2024_main_00052','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 02/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_051_2024',52,pages([7])).
contract_provenance('c051_2024_main_00052','doc_ocs_051_2024',paragraphs([52])).
contract_provenance_page('c051_2024_main_00052','doc_ocs_051_2024',pages([7])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea').
clause_of('c051_2024_main_00053','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea').
contract_source_location('doc_ocs_051_2024',53,pages([7])).
contract_provenance('c051_2024_main_00053','doc_ocs_051_2024',paragraphs([53])).
contract_provenance_page('c051_2024_main_00053','doc_ocs_051_2024',pages([7])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c051_2024_main_00054','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_051_2024',54,pages([8])).
contract_provenance('c051_2024_main_00054','doc_ocs_051_2024',paragraphs([54])).
contract_provenance_page('c051_2024_main_00054','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c051_2024_main_00055','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_051_2024',55,pages([8])).
contract_provenance('c051_2024_main_00055','doc_ocs_051_2024',paragraphs([55])).
contract_provenance_page('c051_2024_main_00055','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c051_2024_main_00056','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_051_2024',56,pages([8])).
contract_provenance('c051_2024_main_00056','doc_ocs_051_2024',paragraphs([56])).
contract_provenance_page('c051_2024_main_00056','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c051_2024_main_00057','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_051_2024',57,pages([8])).
contract_provenance('c051_2024_main_00057','doc_ocs_051_2024',paragraphs([57])).
contract_provenance_page('c051_2024_main_00057','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c051_2024_main_00058','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_051_2024',58,pages([8])).
contract_provenance('c051_2024_main_00058','doc_ocs_051_2024',paragraphs([58])).
contract_provenance_page('c051_2024_main_00058','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c051_2024_main_00059','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_051_2024',59,pages([8])).
contract_provenance('c051_2024_main_00059','doc_ocs_051_2024',paragraphs([59])).
contract_provenance_page('c051_2024_main_00059','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c051_2024_main_00060','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_051_2024',60,pages([8])).
contract_provenance('c051_2024_main_00060','doc_ocs_051_2024',paragraphs([60])).
contract_provenance_page('c051_2024_main_00060','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c051_2024_main_00061','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_051_2024',61,pages([8])).
contract_provenance('c051_2024_main_00061','doc_ocs_051_2024',paragraphs([61])).
contract_provenance_page('c051_2024_main_00061','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do').
clause_of('c051_2024_main_00062','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do').
contract_source_location('doc_ocs_051_2024',62,pages([8])).
contract_provenance('c051_2024_main_00062','doc_ocs_051_2024',paragraphs([62])).
contract_provenance_page('c051_2024_main_00062','doc_ocs_051_2024',pages([8])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c051_2024_main_00063','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_051_2024',63,pages([9])).
contract_provenance('c051_2024_main_00063','doc_ocs_051_2024',paragraphs([63])).
contract_provenance_page('c051_2024_main_00063','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c051_2024_main_00064','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_051_2024',64,pages([9])).
contract_provenance('c051_2024_main_00064','doc_ocs_051_2024',paragraphs([64])).
contract_provenance_page('c051_2024_main_00064','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00065','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c051_2024_main_00065','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',65,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_051_2024',65,pages([9])).
contract_provenance('c051_2024_main_00065','doc_ocs_051_2024',paragraphs([65])).
contract_provenance_page('c051_2024_main_00065','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00066','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c051_2024_main_00066','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',66,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_051_2024',66,pages([9])).
contract_provenance('c051_2024_main_00066','doc_ocs_051_2024',paragraphs([66])).
contract_provenance_page('c051_2024_main_00066','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00067','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c051_2024_main_00067','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',67,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_051_2024',67,pages([9])).
contract_provenance('c051_2024_main_00067','doc_ocs_051_2024',paragraphs([67])).
contract_provenance_page('c051_2024_main_00067','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00068','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c051_2024_main_00068','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',68,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_051_2024',68,pages([9])).
contract_provenance('c051_2024_main_00068','doc_ocs_051_2024',paragraphs([68])).
contract_provenance_page('c051_2024_main_00068','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00069','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c051_2024_main_00069','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',69,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_051_2024',69,pages([9])).
contract_provenance('c051_2024_main_00069','doc_ocs_051_2024',paragraphs([69])).
contract_provenance_page('c051_2024_main_00069','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00070','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c051_2024_main_00070','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',70,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_051_2024',70,pages([9])).
contract_provenance('c051_2024_main_00070','doc_ocs_051_2024',paragraphs([70])).
contract_provenance_page('c051_2024_main_00070','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00071','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c051_2024_main_00071','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',71,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_051_2024',71,pages([9])).
contract_provenance('c051_2024_main_00071','doc_ocs_051_2024',paragraphs([71])).
contract_provenance_page('c051_2024_main_00071','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00072','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c051_2024_main_00072','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',72,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_051_2024',72,pages([9])).
contract_provenance('c051_2024_main_00072','doc_ocs_051_2024',paragraphs([72])).
contract_provenance_page('c051_2024_main_00072','doc_ocs_051_2024',pages([9])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00073','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c051_2024_main_00073','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',73,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_051_2024',73,pages([10])).
contract_provenance('c051_2024_main_00073','doc_ocs_051_2024',paragraphs([73])).
contract_provenance_page('c051_2024_main_00073','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00074','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c051_2024_main_00074','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',74,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_051_2024',74,pages([10])).
contract_provenance('c051_2024_main_00074','doc_ocs_051_2024',paragraphs([74])).
contract_provenance_page('c051_2024_main_00074','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00075','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c051_2024_main_00075','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',75,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_051_2024',75,pages([10])).
contract_provenance('c051_2024_main_00075','doc_ocs_051_2024',paragraphs([75])).
contract_provenance_page('c051_2024_main_00075','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c051_2024_main_00076','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_051_2024',76,pages([10])).
contract_provenance('c051_2024_main_00076','doc_ocs_051_2024',paragraphs([76])).
contract_provenance_page('c051_2024_main_00076','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c051_2024_main_00077','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_051_2024',77,pages([10])).
contract_provenance('c051_2024_main_00077','doc_ocs_051_2024',paragraphs([77])).
contract_provenance_page('c051_2024_main_00077','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas;').
clause_of('c051_2024_main_00078','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas;').
contract_source_location('doc_ocs_051_2024',78,pages([10])).
contract_provenance('c051_2024_main_00078','doc_ocs_051_2024',paragraphs([78])).
contract_provenance_page('c051_2024_main_00078','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c051_2024_main_00079','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_051_2024',79,pages([10])).
contract_provenance('c051_2024_main_00079','doc_ocs_051_2024',paragraphs([79])).
contract_provenance_page('c051_2024_main_00079','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
clause_of('c051_2024_main_00080','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço;').
contract_source_location('doc_ocs_051_2024',80,pages([10])).
contract_provenance('c051_2024_main_00080','doc_ocs_051_2024',paragraphs([80])).
contract_provenance_page('c051_2024_main_00080','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. a Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato;').
clause_of('c051_2024_main_00081','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. a Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato;').
contract_source_location('doc_ocs_051_2024',81,pages([10])).
contract_provenance('c051_2024_main_00081','doc_ocs_051_2024',paragraphs([81])).
contract_provenance_page('c051_2024_main_00081','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c051_2024_main_00082','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
contract_source_location('doc_ocs_051_2024',82,pages([10])).
contract_provenance('c051_2024_main_00082','doc_ocs_051_2024',paragraphs([82])).
contract_provenance_page('c051_2024_main_00082','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado.').
clause_of('c051_2024_main_00083','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado.').
contract_source_location('doc_ocs_051_2024',83,pages([10])).
contract_provenance('c051_2024_main_00083','doc_ocs_051_2024',paragraphs([83])).
contract_provenance_page('c051_2024_main_00083','doc_ocs_051_2024',pages([10])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c051_2024_main_00084','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',84,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_051_2024',84,pages([11])).
contract_provenance('c051_2024_main_00084','doc_ocs_051_2024',paragraphs([84])).
contract_provenance_page('c051_2024_main_00084','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c051_2024_main_00085','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',85,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_051_2024',85,pages([11])).
contract_provenance('c051_2024_main_00085','doc_ocs_051_2024',paragraphs([85])).
contract_provenance_page('c051_2024_main_00085','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c051_2024_main_00086','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',86,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_051_2024',86,pages([11])).
contract_provenance('c051_2024_main_00086','doc_ocs_051_2024',paragraphs([86])).
contract_provenance_page('c051_2024_main_00086','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c051_2024_main_00087','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',87,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_051_2024',87,pages([11])).
contract_provenance('c051_2024_main_00087','doc_ocs_051_2024',paragraphs([87])).
contract_provenance_page('c051_2024_main_00087','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c051_2024_main_00088','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',88,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_051_2024',88,pages([11])).
contract_provenance('c051_2024_main_00088','doc_ocs_051_2024',paragraphs([88])).
contract_provenance_page('c051_2024_main_00088','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c051_2024_main_00089','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',89,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_051_2024',89,pages([11])).
contract_provenance('c051_2024_main_00089','doc_ocs_051_2024',paragraphs([89])).
contract_provenance_page('c051_2024_main_00089','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c051_2024_main_00090','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',90,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_051_2024',90,pages([11])).
contract_provenance('c051_2024_main_00090','doc_ocs_051_2024',paragraphs([90])).
contract_provenance_page('c051_2024_main_00090','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c051_2024_main_00091','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',91,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_051_2024',91,pages([11])).
contract_provenance('c051_2024_main_00091','doc_ocs_051_2024',paragraphs([91])).
contract_provenance_page('c051_2024_main_00091','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores,').
clause_of('c051_2024_main_00092','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',92,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores,').
contract_source_location('doc_ocs_051_2024',92,pages([11])).
contract_provenance('c051_2024_main_00092','doc_ocs_051_2024',paragraphs([92])).
contract_provenance_page('c051_2024_main_00092','doc_ocs_051_2024',pages([11])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c051_2024_main_00093','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',93,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_051_2024',93,pages([12])).
contract_provenance('c051_2024_main_00093','doc_ocs_051_2024',paragraphs([93])).
contract_provenance_page('c051_2024_main_00093','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c051_2024_main_00094','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',94,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_051_2024',94,pages([12])).
contract_provenance('c051_2024_main_00094','doc_ocs_051_2024',paragraphs([94])).
contract_provenance_page('c051_2024_main_00094','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c051_2024_main_00095','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',95,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_051_2024',95,pages([12])).
contract_provenance('c051_2024_main_00095','doc_ocs_051_2024',paragraphs([95])).
contract_provenance_page('c051_2024_main_00095','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c051_2024_main_00096','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',96,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_051_2024',96,pages([12])).
contract_provenance('c051_2024_main_00096','doc_ocs_051_2024',paragraphs([96])).
contract_provenance_page('c051_2024_main_00096','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c051_2024_main_00097','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',97,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_051_2024',97,pages([12])).
contract_provenance('c051_2024_main_00097','doc_ocs_051_2024',paragraphs([97])).
contract_provenance_page('c051_2024_main_00097','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00098','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c051_2024_main_00098','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',98,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_051_2024',98,pages([12])).
contract_provenance('c051_2024_main_00098','doc_ocs_051_2024',paragraphs([98])).
contract_provenance_page('c051_2024_main_00098','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00099','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c051_2024_main_00099','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',99,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_051_2024',99,pages([12])).
contract_provenance('c051_2024_main_00099','doc_ocs_051_2024',paragraphs([99])).
contract_provenance_page('c051_2024_main_00099','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00100','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c051_2024_main_00100','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',100,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_051_2024',100,pages([12])).
contract_provenance('c051_2024_main_00100','doc_ocs_051_2024',paragraphs([100])).
contract_provenance_page('c051_2024_main_00100','doc_ocs_051_2024',pages([12])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00101','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c051_2024_main_00101','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',101,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_051_2024',101,pages([13])).
contract_provenance('c051_2024_main_00101','doc_ocs_051_2024',paragraphs([101])).
contract_provenance_page('c051_2024_main_00101','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00102','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c051_2024_main_00102','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',102,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_051_2024',102,pages([13])).
contract_provenance('c051_2024_main_00102','doc_ocs_051_2024',paragraphs([102])).
contract_provenance_page('c051_2024_main_00102','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00103','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c051_2024_main_00103','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',103,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_051_2024',103,pages([13])).
contract_provenance('c051_2024_main_00103','doc_ocs_051_2024',paragraphs([103])).
contract_provenance_page('c051_2024_main_00103','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00104','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c051_2024_main_00104','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',104,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_051_2024',104,pages([13])).
contract_provenance('c051_2024_main_00104','doc_ocs_051_2024',paragraphs([104])).
contract_provenance_page('c051_2024_main_00104','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00105','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c051_2024_main_00105','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',105,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_051_2024',105,pages([13])).
contract_provenance('c051_2024_main_00105','doc_ocs_051_2024',paragraphs([105])).
contract_provenance_page('c051_2024_main_00105','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00106','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c051_2024_main_00106','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',106,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_051_2024',106,pages([14])).
contract_provenance('c051_2024_main_00106','doc_ocs_051_2024',paragraphs([106])).
contract_provenance_page('c051_2024_main_00106','doc_ocs_051_2024',pages([14])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00107','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c051_2024_main_00107','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',107,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_051_2024',107,pages([15])).
contract_provenance('c051_2024_main_00107','doc_ocs_051_2024',paragraphs([107])).
contract_provenance_page('c051_2024_main_00107','doc_ocs_051_2024',pages([15])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00108','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c051_2024_main_00108','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',108,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_051_2024',108,pages([15])).
contract_provenance('c051_2024_main_00108','doc_ocs_051_2024',paragraphs([108])).
contract_provenance_page('c051_2024_main_00108','doc_ocs_051_2024',pages([15])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00109','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a').
clause_of('c051_2024_main_00109','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',109,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a').
contract_source_location('doc_ocs_051_2024',109,pages([15])).
contract_provenance('c051_2024_main_00109','doc_ocs_051_2024',paragraphs([109])).
contract_provenance_page('c051_2024_main_00109','doc_ocs_051_2024',pages([15])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00110','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c051_2024_main_00110','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',110,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_051_2024',110,pages([16])).
contract_provenance('c051_2024_main_00110','doc_ocs_051_2024',paragraphs([110])).
contract_provenance_page('c051_2024_main_00110','doc_ocs_051_2024',pages([16])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00111','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c051_2024_main_00111','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',111,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_051_2024',111,pages([16])).
contract_provenance('c051_2024_main_00111','doc_ocs_051_2024',paragraphs([111])).
contract_provenance_page('c051_2024_main_00111','doc_ocs_051_2024',pages([16])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00112','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c051_2024_main_00112','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',112,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_051_2024',112,pages([16])).
contract_provenance('c051_2024_main_00112','doc_ocs_051_2024',paragraphs([112])).
contract_provenance_page('c051_2024_main_00112','doc_ocs_051_2024',pages([16])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00113','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c051_2024_main_00113','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',113,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_051_2024',113,pages([16])).
contract_provenance('c051_2024_main_00113','doc_ocs_051_2024',paragraphs([113])).
contract_provenance_page('c051_2024_main_00113','doc_ocs_051_2024',pages([16])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00114','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c051_2024_main_00114','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',114,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_051_2024',114,pages([16])).
contract_provenance('c051_2024_main_00114','doc_ocs_051_2024',paragraphs([114])).
contract_provenance_page('c051_2024_main_00114','doc_ocs_051_2024',pages([16])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00115','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c051_2024_main_00115','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',115,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_051_2024',115,pages([17])).
contract_provenance('c051_2024_main_00115','doc_ocs_051_2024',paragraphs([115])).
contract_provenance_page('c051_2024_main_00115','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00116','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c051_2024_main_00116','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',116,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_051_2024',116,pages([17])).
contract_provenance('c051_2024_main_00116','doc_ocs_051_2024',paragraphs([116])).
contract_provenance_page('c051_2024_main_00116','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00117','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, EDUARDO CARNEIRO DA CUNHA, que atualmente exerce a função de Coordenador de Serviço da ATI /DESET/GINF, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c051_2024_main_00117','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',117,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, EDUARDO CARNEIRO DA CUNHA, que atualmente exerce a função de Coordenador de Serviço da ATI /DESET/GINF, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_051_2024',117,pages([17])).
contract_provenance('c051_2024_main_00117','doc_ocs_051_2024',paragraphs([117])).
contract_provenance_page('c051_2024_main_00117','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00118','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c051_2024_main_00118','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',118,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_051_2024',118,pages([17])).
contract_provenance('c051_2024_main_00118','doc_ocs_051_2024',paragraphs([118])).
contract_provenance_page('c051_2024_main_00118','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00119','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c051_2024_main_00119','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',119,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_051_2024',119,pages([17])).
contract_provenance('c051_2024_main_00119','doc_ocs_051_2024',paragraphs([119])).
contract_provenance_page('c051_2024_main_00119','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00120','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c051_2024_main_00120','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',120,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_051_2024',120,pages([17])).
contract_provenance('c051_2024_main_00120','doc_ocs_051_2024',paragraphs([120])).
contract_provenance_page('c051_2024_main_00120','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00121','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c051_2024_main_00121','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',121,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_051_2024',121,pages([17])).
contract_provenance('c051_2024_main_00121','doc_ocs_051_2024',paragraphs([121])).
contract_provenance_page('c051_2024_main_00121','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00122','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c051_2024_main_00122','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',122,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_051_2024',122,pages([17])).
contract_provenance('c051_2024_main_00122','doc_ocs_051_2024',paragraphs([122])).
contract_provenance_page('c051_2024_main_00122','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00123','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c051_2024_main_00123','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',123,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_051_2024',123,pages([17])).
contract_provenance('c051_2024_main_00123','doc_ocs_051_2024',paragraphs([123])).
contract_provenance_page('c051_2024_main_00123','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00124','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática').
clause_of('c051_2024_main_00124','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',124,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática').
contract_source_location('doc_ocs_051_2024',124,pages([17])).
contract_provenance('c051_2024_main_00124','doc_ocs_051_2024',paragraphs([124])).
contract_provenance_page('c051_2024_main_00124','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00125','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c051_2024_main_00125','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',125,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_051_2024',125,pages([18])).
contract_provenance('c051_2024_main_00125','doc_ocs_051_2024',paragraphs([125])).
contract_provenance_page('c051_2024_main_00125','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00126','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c051_2024_main_00126','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',126,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_051_2024',126,pages([18])).
contract_provenance('c051_2024_main_00126','doc_ocs_051_2024',paragraphs([126])).
contract_provenance_page('c051_2024_main_00126','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00127','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c051_2024_main_00127','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',127,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_051_2024',127,pages([18])).
contract_provenance('c051_2024_main_00127','doc_ocs_051_2024',paragraphs([127])).
contract_provenance_page('c051_2024_main_00127','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00128','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c051_2024_main_00128','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',128,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_051_2024',128,pages([18])).
contract_provenance('c051_2024_main_00128','doc_ocs_051_2024',paragraphs([128])).
contract_provenance_page('c051_2024_main_00128','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00129','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c051_2024_main_00129','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',129,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_051_2024',129,pages([18])).
contract_provenance('c051_2024_main_00129','doc_ocs_051_2024',paragraphs([129])).
contract_provenance_page('c051_2024_main_00129','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00130','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c051_2024_main_00130','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',130,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_051_2024',130,pages([18])).
contract_provenance('c051_2024_main_00130','doc_ocs_051_2024',paragraphs([130])).
contract_provenance_page('c051_2024_main_00130','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00131','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c051_2024_main_00131','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',131,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_051_2024',131,pages([18])).
contract_provenance('c051_2024_main_00131','doc_ocs_051_2024',paragraphs([131])).
contract_provenance_page('c051_2024_main_00131','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00132','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do').
clause_of('c051_2024_main_00132','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',132,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do').
contract_source_location('doc_ocs_051_2024',132,pages([18])).
contract_provenance('c051_2024_main_00132','doc_ocs_051_2024',paragraphs([132])).
contract_provenance_page('c051_2024_main_00132','doc_ocs_051_2024',pages([18])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00133','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c051_2024_main_00133','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',133,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_051_2024',133,pages([19])).
contract_provenance('c051_2024_main_00133','doc_ocs_051_2024',paragraphs([133])).
contract_provenance_page('c051_2024_main_00133','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00134','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c051_2024_main_00134','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',134,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_051_2024',134,pages([19])).
contract_provenance('c051_2024_main_00134','doc_ocs_051_2024',paragraphs([134])).
contract_provenance_page('c051_2024_main_00134','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00135','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c051_2024_main_00135','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',135,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_051_2024',135,pages([19])).
contract_provenance('c051_2024_main_00135','doc_ocs_051_2024',paragraphs([135])).
contract_provenance_page('c051_2024_main_00135','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00136','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c051_2024_main_00136','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',136,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_051_2024',136,pages([19])).
contract_provenance('c051_2024_main_00136','doc_ocs_051_2024',paragraphs([136])).
contract_provenance_page('c051_2024_main_00136','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00137','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c051_2024_main_00137','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',137,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_051_2024',137,pages([19])).
contract_provenance('c051_2024_main_00137','doc_ocs_051_2024',paragraphs([137])).
contract_provenance_page('c051_2024_main_00137','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00138','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c051_2024_main_00138','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',138,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_051_2024',138,pages([19])).
contract_provenance('c051_2024_main_00138','doc_ocs_051_2024',paragraphs([138])).
contract_provenance_page('c051_2024_main_00138','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00139','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c051_2024_main_00139','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',139,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_051_2024',139,pages([19])).
contract_provenance('c051_2024_main_00139','doc_ocs_051_2024',paragraphs([139])).
contract_provenance_page('c051_2024_main_00139','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00140','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c051_2024_main_00140','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',140,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_051_2024',140,pages([19])).
contract_provenance('c051_2024_main_00140','doc_ocs_051_2024',paragraphs([140])).
contract_provenance_page('c051_2024_main_00140','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00141','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c051_2024_main_00141','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',141,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_051_2024',141,pages([19])).
contract_provenance('c051_2024_main_00141','doc_ocs_051_2024',paragraphs([141])).
contract_provenance_page('c051_2024_main_00141','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00142','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c051_2024_main_00142','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',142,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_051_2024',142,pages([19])).
contract_provenance('c051_2024_main_00142','doc_ocs_051_2024',paragraphs([142])).
contract_provenance_page('c051_2024_main_00142','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00143','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c051_2024_main_00143','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',143,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_051_2024',143,pages([20])).
contract_provenance('c051_2024_main_00143','doc_ocs_051_2024',paragraphs([143])).
contract_provenance_page('c051_2024_main_00143','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00144','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c051_2024_main_00144','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',144,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_051_2024',144,pages([20])).
contract_provenance('c051_2024_main_00144','doc_ocs_051_2024',paragraphs([144])).
contract_provenance_page('c051_2024_main_00144','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00145','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c051_2024_main_00145','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',145,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_051_2024',145,pages([20])).
contract_provenance('c051_2024_main_00145','doc_ocs_051_2024',paragraphs([145])).
contract_provenance_page('c051_2024_main_00145','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00146','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c051_2024_main_00146','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',146,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_051_2024',146,pages([20])).
contract_provenance('c051_2024_main_00146','doc_ocs_051_2024',paragraphs([146])).
contract_provenance_page('c051_2024_main_00146','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00147','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c051_2024_main_00147','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',147,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_051_2024',147,pages([20])).
contract_provenance('c051_2024_main_00147','doc_ocs_051_2024',paragraphs([147])).
contract_provenance_page('c051_2024_main_00147','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00148','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c051_2024_main_00148','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',148,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_051_2024',148,pages([20])).
contract_provenance('c051_2024_main_00148','doc_ocs_051_2024',paragraphs([148])).
contract_provenance_page('c051_2024_main_00148','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00149','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c051_2024_main_00149','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',149,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_051_2024',149,pages([20])).
contract_provenance('c051_2024_main_00149','doc_ocs_051_2024',paragraphs([149])).
contract_provenance_page('c051_2024_main_00149','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00150','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c051_2024_main_00150','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',150,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_051_2024',150,pages([20])).
contract_provenance('c051_2024_main_00150','doc_ocs_051_2024',paragraphs([150])).
contract_provenance_page('c051_2024_main_00150','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00151','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c051_2024_main_00151','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',151,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_051_2024',151,pages([20])).
contract_provenance('c051_2024_main_00151','doc_ocs_051_2024',paragraphs([151])).
contract_provenance_page('c051_2024_main_00151','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00152','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c051_2024_main_00152','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',152,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_051_2024',152,pages([20])).
contract_provenance('c051_2024_main_00152','doc_ocs_051_2024',paragraphs([152])).
contract_provenance_page('c051_2024_main_00152','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00153','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à').
clause_of('c051_2024_main_00153','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',153,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à').
contract_source_location('doc_ocs_051_2024',153,pages([20])).
contract_provenance('c051_2024_main_00153','doc_ocs_051_2024',paragraphs([153])).
contract_provenance_page('c051_2024_main_00153','doc_ocs_051_2024',pages([20])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00154','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c051_2024_main_00154','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',154,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_051_2024',154,pages([21])).
contract_provenance('c051_2024_main_00154','doc_ocs_051_2024',paragraphs([154])).
contract_provenance_page('c051_2024_main_00154','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00155','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c051_2024_main_00155','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',155,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_051_2024',155,pages([21])).
contract_provenance('c051_2024_main_00155','doc_ocs_051_2024',paragraphs([155])).
contract_provenance_page('c051_2024_main_00155','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00156','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c051_2024_main_00156','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',156,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_051_2024',156,pages([21])).
contract_provenance('c051_2024_main_00156','doc_ocs_051_2024',paragraphs([156])).
contract_provenance_page('c051_2024_main_00156','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00157','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c051_2024_main_00157','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',157,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_051_2024',157,pages([21])).
contract_provenance('c051_2024_main_00157','doc_ocs_051_2024',paragraphs([157])).
contract_provenance_page('c051_2024_main_00157','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00158','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c051_2024_main_00158','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',158,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_051_2024',158,pages([21])).
contract_provenance('c051_2024_main_00158','doc_ocs_051_2024',paragraphs([158])).
contract_provenance_page('c051_2024_main_00158','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00159','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c051_2024_main_00159','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',159,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_051_2024',159,pages([21])).
contract_provenance('c051_2024_main_00159','doc_ocs_051_2024',paragraphs([159])).
contract_provenance_page('c051_2024_main_00159','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00160','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c051_2024_main_00160','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',160,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_051_2024',160,pages([21])).
contract_provenance('c051_2024_main_00160','doc_ocs_051_2024',paragraphs([160])).
contract_provenance_page('c051_2024_main_00160','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00161','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c051_2024_main_00161','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',161,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_051_2024',161,pages([21])).
contract_provenance('c051_2024_main_00161','doc_ocs_051_2024',paragraphs([161])).
contract_provenance_page('c051_2024_main_00161','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00162','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c051_2024_main_00162','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',162,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_051_2024',162,pages([21])).
contract_provenance('c051_2024_main_00162','doc_ocs_051_2024',paragraphs([162])).
contract_provenance_page('c051_2024_main_00162','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00163','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c051_2024_main_00163','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',163,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_051_2024',163,pages([21])).
contract_provenance('c051_2024_main_00163','doc_ocs_051_2024',paragraphs([163])).
contract_provenance_page('c051_2024_main_00163','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00164','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c051_2024_main_00164','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',164,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_051_2024',164,pages([21])).
contract_provenance('c051_2024_main_00164','doc_ocs_051_2024',paragraphs([164])).
contract_provenance_page('c051_2024_main_00164','doc_ocs_051_2024',pages([21])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00165','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c051_2024_main_00165','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',165,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_051_2024',165,pages([22])).
contract_provenance('c051_2024_main_00165','doc_ocs_051_2024',paragraphs([165])).
contract_provenance_page('c051_2024_main_00165','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00166','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c051_2024_main_00166','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',166,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_051_2024',166,pages([22])).
contract_provenance('c051_2024_main_00166','doc_ocs_051_2024',paragraphs([166])).
contract_provenance_page('c051_2024_main_00166','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00167','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c051_2024_main_00167','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',167,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_051_2024',167,pages([22])).
contract_provenance('c051_2024_main_00167','doc_ocs_051_2024',paragraphs([167])).
contract_provenance_page('c051_2024_main_00167','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00168','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c051_2024_main_00168','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',168,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_051_2024',168,pages([22])).
contract_provenance('c051_2024_main_00168','doc_ocs_051_2024',paragraphs([168])).
contract_provenance_page('c051_2024_main_00168','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00169','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c051_2024_main_00169','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',169,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_051_2024',169,pages([22])).
contract_provenance('c051_2024_main_00169','doc_ocs_051_2024',paragraphs([169])).
contract_provenance_page('c051_2024_main_00169','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00170','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c051_2024_main_00170','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',170,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_051_2024',170,pages([22])).
contract_provenance('c051_2024_main_00170','doc_ocs_051_2024',paragraphs([170])).
contract_provenance_page('c051_2024_main_00170','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00171','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c051_2024_main_00171','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',171,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_051_2024',171,pages([22])).
contract_provenance('c051_2024_main_00171','doc_ocs_051_2024',paragraphs([171])).
contract_provenance_page('c051_2024_main_00171','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00172','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c051_2024_main_00172','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',172,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_051_2024',172,pages([22])).
contract_provenance('c051_2024_main_00172','doc_ocs_051_2024',paragraphs([172])).
contract_provenance_page('c051_2024_main_00172','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00173','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c051_2024_main_00173','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',173,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_051_2024',173,pages([22])).
contract_provenance('c051_2024_main_00173','doc_ocs_051_2024',paragraphs([173])).
contract_provenance_page('c051_2024_main_00173','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00174','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá').
clause_of('c051_2024_main_00174','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',174,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá').
contract_source_location('doc_ocs_051_2024',174,pages([22])).
contract_provenance('c051_2024_main_00174','doc_ocs_051_2024',paragraphs([174])).
contract_provenance_page('c051_2024_main_00174','doc_ocs_051_2024',pages([22])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00175','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c051_2024_main_00175','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',175,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_051_2024',175,pages([23])).
contract_provenance('c051_2024_main_00175','doc_ocs_051_2024',paragraphs([175])).
contract_provenance_page('c051_2024_main_00175','doc_ocs_051_2024',pages([23])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00176','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c051_2024_main_00176','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',176,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_051_2024',176,pages([23])).
contract_provenance('c051_2024_main_00176','doc_ocs_051_2024',paragraphs([176])).
contract_provenance_page('c051_2024_main_00176','doc_ocs_051_2024',pages([23])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00177','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c051_2024_main_00177','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',177,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_051_2024',177,pages([23])).
contract_provenance('c051_2024_main_00177','doc_ocs_051_2024',paragraphs([177])).
contract_provenance_page('c051_2024_main_00177','doc_ocs_051_2024',pages([23])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00178','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c051_2024_main_00178','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',178,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_051_2024',178,pages([23])).
contract_provenance('c051_2024_main_00178','doc_ocs_051_2024',paragraphs([178])).
contract_provenance_page('c051_2024_main_00178','doc_ocs_051_2024',pages([23])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00179','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','RAFAEL BASTOS Assinado DIOGO MORENO Assinado de forma digital de forma digital por RAFAEL BASTOS por DIOGO MORENO PEREIRA PEREIRA PEIXOTO:01283 PEIXOTO:01283566770 Dados: 2024.02.29 GOMES:0927844 GOMES:09278449741 566770 10:56:55 -03''00'' 9741 Dados: 2024.02.29 11:44:48 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c051_2024_main_00179','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',179,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','RAFAEL BASTOS Assinado DIOGO MORENO Assinado de forma digital de forma digital por RAFAEL BASTOS por DIOGO MORENO PEREIRA PEREIRA PEIXOTO:01283 PEIXOTO:01283566770 Dados: 2024.02.29 GOMES:0927844 GOMES:09278449741 566770 10:56:55 -03''00'' 9741 Dados: 2024.02.29 11:44:48 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_051_2024',179,pages([23])).
contract_provenance('c051_2024_main_00179','doc_ocs_051_2024',paragraphs([179])).
contract_provenance_page('c051_2024_main_00179','doc_ocs_051_2024',pages([23])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00180','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','DIEGO FERREIRA Assinado de forma digital por DIEGO FERREIRA MARTINS:0462591 MARTINS:04625910692 Dados: 2024.02.27 17:18:12 0692 -03''00'' _____________________________________________________________________ CERTISIGN CERTIFICADORA DIGITAL S/A').
clause_of('c051_2024_main_00180','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',180,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','DIEGO FERREIRA Assinado de forma digital por DIEGO FERREIRA MARTINS:0462591 MARTINS:04625910692 Dados: 2024.02.27 17:18:12 0692 -03''00'' _____________________________________________________________________ CERTISIGN CERTIFICADORA DIGITAL S/A').
contract_source_location('doc_ocs_051_2024',180,pages([23])).
contract_provenance('c051_2024_main_00180','doc_ocs_051_2024',paragraphs([180])).
contract_provenance_page('c051_2024_main_00180','doc_ocs_051_2024',pages([23])).
contract_clause('contrato_ocs_051_2024','c051_2024_main_00181','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas: Assinado de forma ALISON DE OLIVEIRA digital por ALISON DE 2024.02.29 GONCALVES OLIVEIRA GONCALVES SOUZA:4124976682 SOUZA:41249766826 14:39:14 Assinado digitalmente por Leonardo de Barros C. Neves Dados: 2024.02.27 __________________________________ 16:30:30 -03''00'' -03''00'' __________________________________').
clause_of('c051_2024_main_00181','contrato_ocs_051_2024').
contract_source_unit('doc_ocs_051_2024',181,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas: Assinado de forma ALISON DE OLIVEIRA digital por ALISON DE 2024.02.29 GONCALVES OLIVEIRA GONCALVES SOUZA:4124976682 SOUZA:41249766826 14:39:14 Assinado digitalmente por Leonardo de Barros C. Neves Dados: 2024.02.27 __________________________________ 16:30:30 -03''00'' -03''00'' __________________________________').
contract_source_location('doc_ocs_051_2024',181,pages([23])).
contract_provenance('c051_2024_main_00181','doc_ocs_051_2024',paragraphs([181])).
contract_provenance_page('c051_2024_main_00181','doc_ocs_051_2024',pages([23])).
contract_clause('contrato_ocs_051_2024','c051_2024_et_00001','Preambulo','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c051_2024_et_00001','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_051_2024',1,'pagina_24').
et_source_location('et_ocs_051_2024',1,pages([24])).
et_specification('et_ocs_051_2024',1,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_provenance('c051_2024_et_00001','et_ocs_051_2024',paragraphs([1])).
et_provenance_page('c051_2024_et_00001','et_ocs_051_2024',pages([24])).
et_clause_scope('c051_2024_et_00001','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00002','ET 1','1. OBJETO').
clause_of('c051_2024_et_00002','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',2,'1. OBJETO').
et_source_item('et_ocs_051_2024',2,'1').
et_source_location('et_ocs_051_2024',2,pages([24])).
et_specification('et_ocs_051_2024',2,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1. OBJETO').
et_provenance('c051_2024_et_00002','et_ocs_051_2024',paragraphs([2])).
et_provenance_page('c051_2024_et_00002','et_ocs_051_2024',pages([24])).
et_clause_scope('c051_2024_et_00002','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00003','ET 1.1','1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses).').
clause_of('c051_2024_et_00003','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',3,'1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses).').
et_source_item('et_ocs_051_2024',3,'1.1').
et_source_location('et_ocs_051_2024',3,pages([24])).
et_specification('et_ocs_051_2024',3,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses).').
et_provenance('c051_2024_et_00003','et_ocs_051_2024',paragraphs([3])).
et_provenance_page('c051_2024_et_00003','et_ocs_051_2024',pages([24])).
et_clause_scope('c051_2024_et_00003','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00004','ET 1.2','1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 1- Lote I Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30').
clause_of('c051_2024_et_00004','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',4,'1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 1- Lote I Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30').
et_source_item('et_ocs_051_2024',4,'1.2').
et_source_location('et_ocs_051_2024',4,pages([24])).
et_specification('et_ocs_051_2024',4,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 1- Lote I Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30').
et_provenance('c051_2024_et_00004','et_ocs_051_2024',paragraphs([4])).
et_provenance_page('c051_2024_et_00004','et_ocs_051_2024',pages([24])).
et_clause_scope('c051_2024_et_00004','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00005','ET 1.3','1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) Até 100 de propósito específico 3 SAN (subject alternative name) para certificado digital internacional Até 140 SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico').
clause_of('c051_2024_et_00005','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',5,'1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) Até 100 de propósito específico 3 SAN (subject alternative name) para certificado digital internacional Até 140 SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico').
et_source_item('et_ocs_051_2024',5,'1.3').
et_source_location('et_ocs_051_2024',5,pages([24])).
et_specification('et_ocs_051_2024',5,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) Até 100 de propósito específico 3 SAN (subject alternative name) para certificado digital internacional Até 140 SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico').
et_provenance('c051_2024_et_00005','et_ocs_051_2024',paragraphs([5])).
et_provenance_page('c051_2024_et_00005','et_ocs_051_2024',pages([24])).
et_clause_scope('c051_2024_et_00005','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00006','ET 1.4','1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60').
clause_of('c051_2024_et_00006','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',6,'1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60').
et_source_item('et_ocs_051_2024',6,'1.4').
et_source_location('et_ocs_051_2024',6,pages([24])).
et_specification('et_ocs_051_2024',6,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60').
et_provenance('c051_2024_et_00006','et_ocs_051_2024',paragraphs([6])).
et_provenance_page('c051_2024_et_00006','et_ocs_051_2024',pages([24])).
et_clause_scope('c051_2024_et_00006','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00007','ET 1.5','1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4- Lote IV Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20').
clause_of('c051_2024_et_00007','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',7,'1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4- Lote IV Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20').
et_source_item('et_ocs_051_2024',7,'1.5').
et_source_location('et_ocs_051_2024',7,pages([24])).
et_specification('et_ocs_051_2024',7,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) Tabela 4- Lote IV Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1) Até 20 5 Visitas solicitadas Até 20').
et_provenance('c051_2024_et_00007','et_ocs_051_2024',paragraphs([7])).
et_provenance_page('c051_2024_et_00007','et_ocs_051_2024',pages([24])).
et_clause_scope('c051_2024_et_00007','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00008','ET 1.6','1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento – CMP Tabela 5- Lote V Id Descrição do certificado Quantidade 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10').
clause_of('c051_2024_et_00008','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',8,'1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento – CMP Tabela 5- Lote V Id Descrição do certificado Quantidade 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10').
et_source_item('et_ocs_051_2024',8,'1.6').
et_source_location('et_ocs_051_2024',8,pages([25])).
et_specification('et_ocs_051_2024',8,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento – CMP Tabela 5- Lote V Id Descrição do certificado Quantidade 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10').
et_provenance('c051_2024_et_00008','et_ocs_051_2024',paragraphs([8])).
et_provenance_page('c051_2024_et_00008','et_ocs_051_2024',pages([25])).
et_clause_scope('c051_2024_et_00008','noncontracted_lot_v').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00009','ET 1.7','1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 6 - Lote VI Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10').
clause_of('c051_2024_et_00009','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',9,'1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 6 - Lote VI Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10').
et_source_item('et_ocs_051_2024',9,'1.7').
et_source_location('et_ocs_051_2024',9,pages([25])).
et_specification('et_ocs_051_2024',9,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 6 - Lote VI Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 4 Visitas solicitadas Até 10').
et_provenance('c051_2024_et_00009','et_ocs_051_2024',paragraphs([9])).
et_provenance_page('c051_2024_et_00009','et_ocs_051_2024',pages([25])).
et_clause_scope('c051_2024_et_00009','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00010','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c051_2024_et_00010','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',10,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_051_2024',10,'2').
et_source_location('et_ocs_051_2024',10,pages([25])).
et_specification('et_ocs_051_2024',10,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c051_2024_et_00010','et_ocs_051_2024',paragraphs([10])).
et_provenance_page('c051_2024_et_00010','et_ocs_051_2024',pages([25])).
et_clause_scope('c051_2024_et_00010','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00011','ET 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP C. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
clause_of('c051_2024_et_00011','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',11,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP C. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
et_source_item('et_ocs_051_2024',11,'2.1').
et_source_location('et_ocs_051_2024',11,pages([25])).
et_specification('et_ocs_051_2024',11,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 – São Paulo - SP C. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 – Brasília - DF D. Recife DENOR – Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 – Recife - PE').
et_provenance('c051_2024_et_00011','et_ocs_051_2024',paragraphs([11])).
et_provenance_page('c051_2024_et_00011','et_ocs_051_2024',pages([25])).
et_clause_scope('c051_2024_et_00011','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00012','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
clause_of('c051_2024_et_00012','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',12,'2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
et_source_item('et_ocs_051_2024',12,'2.2').
et_source_location('et_ocs_051_2024',12,pages([26])).
et_specification('et_ocs_051_2024',12,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
et_provenance('c051_2024_et_00012','et_ocs_051_2024',paragraphs([12])).
et_provenance_page('c051_2024_et_00012','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00012','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00013','ET 3','3. DESCRIÇÃO DO OBJETO').
clause_of('c051_2024_et_00013','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',13,'3. DESCRIÇÃO DO OBJETO').
et_source_item('et_ocs_051_2024',13,'3').
et_source_location('et_ocs_051_2024',13,pages([26])).
et_specification('et_ocs_051_2024',13,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3. DESCRIÇÃO DO OBJETO').
et_provenance('c051_2024_et_00013','et_ocs_051_2024',paragraphs([13])).
et_provenance_page('c051_2024_et_00013','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00013','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00014','ET 3.1','3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem.').
clause_of('c051_2024_et_00014','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',14,'3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem.').
et_source_item('et_ocs_051_2024',14,'3.1').
et_source_location('et_ocs_051_2024',14,pages([26])).
et_specification('et_ocs_051_2024',14,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem.').
et_provenance('c051_2024_et_00014','et_ocs_051_2024',paragraphs([14])).
et_provenance_page('c051_2024_et_00014','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00014','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00015','ET 3.2','3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão.').
clause_of('c051_2024_et_00015','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',15,'3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão.').
et_source_item('et_ocs_051_2024',15,'3.2').
et_source_location('et_ocs_051_2024',15,pages([26])).
et_specification('et_ocs_051_2024',15,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão.').
et_provenance('c051_2024_et_00015','et_ocs_051_2024',paragraphs([15])).
et_provenance_page('c051_2024_et_00015','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00015','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00016','ET 3.3','3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços').
clause_of('c051_2024_et_00016','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',16,'3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços').
et_source_item('et_ocs_051_2024',16,'3.3').
et_source_location('et_ocs_051_2024',16,pages([26])).
et_specification('et_ocs_051_2024',16,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços').
et_provenance('c051_2024_et_00016','et_ocs_051_2024',paragraphs([16])).
et_provenance_page('c051_2024_et_00016','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00016','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00017','ET 3.3.1','3.3.1. Certificado digital e-Social (A1)').
clause_of('c051_2024_et_00017','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',17,'3.3.1. Certificado digital e-Social (A1)').
et_source_item('et_ocs_051_2024',17,'3.3.1').
et_source_location('et_ocs_051_2024',17,pages([26])).
et_specification('et_ocs_051_2024',17,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.1. Certificado digital e-Social (A1)').
et_provenance('c051_2024_et_00017','et_ocs_051_2024',paragraphs([17])).
et_provenance_page('c051_2024_et_00017','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00017','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00018','ET 3.3.1.1','3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social – Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil;').
clause_of('c051_2024_et_00018','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',18,'3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social – Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil;').
et_source_item('et_ocs_051_2024',18,'3.3.1.1').
et_source_location('et_ocs_051_2024',18,pages([26])).
et_specification('et_ocs_051_2024',18,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social – Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil;').
et_provenance('c051_2024_et_00018','et_ocs_051_2024',paragraphs([18])).
et_provenance_page('c051_2024_et_00018','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00018','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00019','ET 3.3.1.2','3.3.1.2. O Certificado Digital deve atender às especificações do “Manual de Orientação do e-Social”1.').
clause_of('c051_2024_et_00019','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',19,'3.3.1.2. O Certificado Digital deve atender às especificações do “Manual de Orientação do e-Social”1.').
et_source_item('et_ocs_051_2024',19,'3.3.1.2').
et_source_location('et_ocs_051_2024',19,pages([26])).
et_specification('et_ocs_051_2024',19,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.1.2. O Certificado Digital deve atender às especificações do “Manual de Orientação do e-Social”1.').
et_provenance('c051_2024_et_00019','et_ocs_051_2024',paragraphs([19])).
et_provenance_page('c051_2024_et_00019','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00019','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00020','ET 3.3.2','3.3.2. Certificado digital e-CNPJ (A3)').
clause_of('c051_2024_et_00020','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',20,'3.3.2. Certificado digital e-CNPJ (A3)').
et_source_item('et_ocs_051_2024',20,'3.3.2').
et_source_location('et_ocs_051_2024',20,pages([26])).
et_specification('et_ocs_051_2024',20,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.2. Certificado digital e-CNPJ (A3)').
et_provenance('c051_2024_et_00020','et_ocs_051_2024',paragraphs([20])).
et_provenance_page('c051_2024_et_00020','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00020','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00021','ET 3.3.2.1','3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil;').
clause_of('c051_2024_et_00021','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',21,'3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil;').
et_source_item('et_ocs_051_2024',21,'3.3.2.1').
et_source_location('et_ocs_051_2024',21,pages([26])).
et_specification('et_ocs_051_2024',21,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil;').
et_provenance('c051_2024_et_00021','et_ocs_051_2024',paragraphs([21])).
et_provenance_page('c051_2024_et_00021','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00021','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00022','ET 3.3.2.2','3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
clause_of('c051_2024_et_00022','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',22,'3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_source_item('et_ocs_051_2024',22,'3.3.2.2').
et_source_location('et_ocs_051_2024',22,pages([26])).
et_specification('et_ocs_051_2024',22,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_provenance('c051_2024_et_00022','et_ocs_051_2024',paragraphs([22])).
et_provenance_page('c051_2024_et_00022','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00022','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00023','ET 3.3.2.3','3.3.2.3. Gestão dos tokens no BNDES').
clause_of('c051_2024_et_00023','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',23,'3.3.2.3. Gestão dos tokens no BNDES').
et_source_item('et_ocs_051_2024',23,'3.3.2.3').
et_source_location('et_ocs_051_2024',23,pages([26])).
et_specification('et_ocs_051_2024',23,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.2.3. Gestão dos tokens no BNDES').
et_provenance('c051_2024_et_00023','et_ocs_051_2024',paragraphs([23])).
et_provenance_page('c051_2024_et_00023','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00023','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00024','ET 3.3.2.3.1','3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
clause_of('c051_2024_et_00024','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',24,'3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
et_source_item('et_ocs_051_2024',24,'3.3.2.3.1').
et_source_location('et_ocs_051_2024',24,pages([26])).
et_specification('et_ocs_051_2024',24,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
et_provenance('c051_2024_et_00024','et_ocs_051_2024',paragraphs([24])).
et_provenance_page('c051_2024_et_00024','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00024','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00025','ET 3.3.3','3.3.3. Visitas solicitadas').
clause_of('c051_2024_et_00025','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',25,'3.3.3. Visitas solicitadas').
et_source_item('et_ocs_051_2024',25,'3.3.3').
et_source_location('et_ocs_051_2024',25,pages([26])).
et_specification('et_ocs_051_2024',25,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.3. Visitas solicitadas').
et_provenance('c051_2024_et_00025','et_ocs_051_2024',paragraphs([25])).
et_provenance_page('c051_2024_et_00025','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00025','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00026','ET 3.3.3.1','3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
clause_of('c051_2024_et_00026','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',26,'3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
et_source_item('et_ocs_051_2024',26,'3.3.3.1').
et_source_location('et_ocs_051_2024',26,pages([26])).
et_specification('et_ocs_051_2024',26,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
et_provenance('c051_2024_et_00026','et_ocs_051_2024',paragraphs([26])).
et_provenance_page('c051_2024_et_00026','et_ocs_051_2024',pages([26])).
et_clause_scope('c051_2024_et_00026','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00027','ET 3.4','3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
clause_of('c051_2024_et_00027','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',27,'3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
et_source_item('et_ocs_051_2024',27,'3.4').
et_source_location('et_ocs_051_2024',27,pages([27])).
et_specification('et_ocs_051_2024',27,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
et_provenance('c051_2024_et_00027','et_ocs_051_2024',paragraphs([27])).
et_provenance_page('c051_2024_et_00027','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00027','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00028','ET 3.4.1','3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores;').
clause_of('c051_2024_et_00028','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',28,'3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores;').
et_source_item('et_ocs_051_2024',28,'3.4.1').
et_source_location('et_ocs_051_2024',28,pages([27])).
et_specification('et_ocs_051_2024',28,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores;').
et_provenance('c051_2024_et_00028','et_ocs_051_2024',paragraphs([28])).
et_provenance_page('c051_2024_et_00028','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00028','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00029','ET 3.4.2','3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis.').
clause_of('c051_2024_et_00029','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',29,'3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis.').
et_source_item('et_ocs_051_2024',29,'3.4.2').
et_source_location('et_ocs_051_2024',29,pages([27])).
et_specification('et_ocs_051_2024',29,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis.').
et_provenance('c051_2024_et_00029','et_ocs_051_2024',paragraphs([29])).
et_provenance_page('c051_2024_et_00029','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00029','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00030','ET 3.4.3','3.4.3. Certificado digital internacional SSL OV Wildcard').
clause_of('c051_2024_et_00030','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',30,'3.4.3. Certificado digital internacional SSL OV Wildcard').
et_source_item('et_ocs_051_2024',30,'3.4.3').
et_source_location('et_ocs_051_2024',30,pages([27])).
et_specification('et_ocs_051_2024',30,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.3. Certificado digital internacional SSL OV Wildcard').
et_provenance('c051_2024_et_00030','et_ocs_051_2024',paragraphs([30])).
et_provenance_page('c051_2024_et_00030','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00030','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00031','ET 3.4.3.1','3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado.').
clause_of('c051_2024_et_00031','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',31,'3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado.').
et_source_item('et_ocs_051_2024',31,'3.4.3.1').
et_source_location('et_ocs_051_2024',31,pages([27])).
et_specification('et_ocs_051_2024',31,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado.').
et_provenance('c051_2024_et_00031','et_ocs_051_2024',paragraphs([31])).
et_provenance_page('c051_2024_et_00031','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00031','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00032','ET 3.4.4','3.4.4. Certificado digital internacional SSL OV de propósito específico').
clause_of('c051_2024_et_00032','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',32,'3.4.4. Certificado digital internacional SSL OV de propósito específico').
et_source_item('et_ocs_051_2024',32,'3.4.4').
et_source_location('et_ocs_051_2024',32,pages([27])).
et_specification('et_ocs_051_2024',32,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.4. Certificado digital internacional SSL OV de propósito específico').
et_provenance('c051_2024_et_00032','et_ocs_051_2024',paragraphs([32])).
et_provenance_page('c051_2024_et_00032','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00032','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00033','ET 3.4.4.1','3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br.').
clause_of('c051_2024_et_00033','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',33,'3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br.').
et_source_item('et_ocs_051_2024',33,'3.4.4.1').
et_source_location('et_ocs_051_2024',33,pages([27])).
et_specification('et_ocs_051_2024',33,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br.').
et_provenance('c051_2024_et_00033','et_ocs_051_2024',paragraphs([33])).
et_provenance_page('c051_2024_et_00033','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00033','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00034','ET 3.4.4.2','3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional.').
clause_of('c051_2024_et_00034','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',34,'3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional.').
et_source_item('et_ocs_051_2024',34,'3.4.4.2').
et_source_location('et_ocs_051_2024',34,pages([27])).
et_specification('et_ocs_051_2024',34,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional.').
et_provenance('c051_2024_et_00034','et_ocs_051_2024',paragraphs([34])).
et_provenance_page('c051_2024_et_00034','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00034','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00035','ET 3.4.4.3','3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado;').
clause_of('c051_2024_et_00035','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',35,'3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado;').
et_source_item('et_ocs_051_2024',35,'3.4.4.3').
et_source_location('et_ocs_051_2024',35,pages([27])).
et_specification('et_ocs_051_2024',35,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado;').
et_provenance('c051_2024_et_00035','et_ocs_051_2024',paragraphs([35])).
et_provenance_page('c051_2024_et_00035','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00035','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00036','ET 3.4.5','3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV').
clause_of('c051_2024_et_00036','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',36,'3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV').
et_source_item('et_ocs_051_2024',36,'3.4.5').
et_source_location('et_ocs_051_2024',36,pages([27])).
et_specification('et_ocs_051_2024',36,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV').
et_provenance('c051_2024_et_00036','et_ocs_051_2024',paragraphs([36])).
et_provenance_page('c051_2024_et_00036','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00036','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00037','ET 3.4.5.1','3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4').
clause_of('c051_2024_et_00037','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',37,'3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4').
et_source_item('et_ocs_051_2024',37,'3.4.5.1').
et_source_location('et_ocs_051_2024',37,pages([27])).
et_specification('et_ocs_051_2024',37,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4').
et_provenance('c051_2024_et_00037','et_ocs_051_2024',paragraphs([37])).
et_provenance_page('c051_2024_et_00037','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00037','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00038','ET 3.4.5.2','3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado;').
clause_of('c051_2024_et_00038','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',38,'3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado;').
et_source_item('et_ocs_051_2024',38,'3.4.5.2').
et_source_location('et_ocs_051_2024',38,pages([27])).
et_specification('et_ocs_051_2024',38,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado;').
et_provenance('c051_2024_et_00038','et_ocs_051_2024',paragraphs([38])).
et_provenance_page('c051_2024_et_00038','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00038','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00039','ET 3.4.6','3.4.6. Certificado digital internacional SSL EV de propósito específico').
clause_of('c051_2024_et_00039','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',39,'3.4.6. Certificado digital internacional SSL EV de propósito específico').
et_source_item('et_ocs_051_2024',39,'3.4.6').
et_source_location('et_ocs_051_2024',39,pages([27])).
et_specification('et_ocs_051_2024',39,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.6. Certificado digital internacional SSL EV de propósito específico').
et_provenance('c051_2024_et_00039','et_ocs_051_2024',paragraphs([39])).
et_provenance_page('c051_2024_et_00039','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00039','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00040','ET 3.4.6.1','3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo;').
clause_of('c051_2024_et_00040','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',40,'3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo;').
et_source_item('et_ocs_051_2024',40,'3.4.6.1').
et_source_location('et_ocs_051_2024',40,pages([27])).
et_specification('et_ocs_051_2024',40,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo;').
et_provenance('c051_2024_et_00040','et_ocs_051_2024',paragraphs([40])).
et_provenance_page('c051_2024_et_00040','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00040','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00041','ET 3.4.6.2','3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c051_2024_et_00041','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',41,'3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_051_2024',41,'3.4.6.2').
et_source_location('et_ocs_051_2024',41,pages([27])).
et_specification('et_ocs_051_2024',41,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c051_2024_et_00041','et_ocs_051_2024',paragraphs([41])).
et_provenance_page('c051_2024_et_00041','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00041','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00042','ET 5.2','5.2.-Certificados-ICP-Brasil').
clause_of('c051_2024_et_00042','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',42,'5.2.-Certificados-ICP-Brasil').
et_source_item('et_ocs_051_2024',42,'5.2').
et_source_location('et_ocs_051_2024',42,pages([27])).
et_specification('et_ocs_051_2024',42,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.-Certificados-ICP-Brasil').
et_provenance('c051_2024_et_00042','et_ocs_051_2024',paragraphs([42])).
et_provenance_page('c051_2024_et_00042','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_et_00042','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00043','ET 3.5','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
clause_of('c051_2024_et_00043','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',43,'3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
et_source_item('et_ocs_051_2024',43,'3.5').
et_source_location('et_ocs_051_2024',43,pages([28])).
et_specification('et_ocs_051_2024',43,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
et_provenance('c051_2024_et_00043','et_ocs_051_2024',paragraphs([43])).
et_provenance_page('c051_2024_et_00043','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00043','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00044','ET 3.5.1','3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3);').
clause_of('c051_2024_et_00044','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',44,'3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3);').
et_source_item('et_ocs_051_2024',44,'3.5.1').
et_source_location('et_ocs_051_2024',44,pages([28])).
et_specification('et_ocs_051_2024',44,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3);').
et_provenance('c051_2024_et_00044','et_ocs_051_2024',paragraphs([44])).
et_provenance_page('c051_2024_et_00044','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00044','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00045','ET 3.5.2','3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES;').
clause_of('c051_2024_et_00045','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',45,'3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES;').
et_source_item('et_ocs_051_2024',45,'3.5.2').
et_source_location('et_ocs_051_2024',45,pages([28])).
et_specification('et_ocs_051_2024',45,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES;').
et_provenance('c051_2024_et_00045','et_ocs_051_2024',paragraphs([45])).
et_provenance_page('c051_2024_et_00045','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00045','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00046','ET 3.5.3','3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
clause_of('c051_2024_et_00046','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',46,'3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_source_item('et_ocs_051_2024',46,'3.5.3').
et_source_location('et_ocs_051_2024',46,pages([28])).
et_specification('et_ocs_051_2024',46,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_provenance('c051_2024_et_00046','et_ocs_051_2024',paragraphs([46])).
et_provenance_page('c051_2024_et_00046','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00046','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00047','ET 3.5.4','3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI.').
clause_of('c051_2024_et_00047','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',47,'3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI.').
et_source_item('et_ocs_051_2024',47,'3.5.4').
et_source_location('et_ocs_051_2024',47,pages([28])).
et_specification('et_ocs_051_2024',47,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI.').
et_provenance('c051_2024_et_00047','et_ocs_051_2024',paragraphs([47])).
et_provenance_page('c051_2024_et_00047','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00047','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00048','ET 3.5.5','3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas.').
clause_of('c051_2024_et_00048','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',48,'3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas.').
et_source_item('et_ocs_051_2024',48,'3.5.5').
et_source_location('et_ocs_051_2024',48,pages([28])).
et_specification('et_ocs_051_2024',48,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas.').
et_provenance('c051_2024_et_00048','et_ocs_051_2024',paragraphs([48])).
et_provenance_page('c051_2024_et_00048','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00048','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00049','ET 3.5.6','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança – PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
clause_of('c051_2024_et_00049','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',49,'3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança – PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
et_source_item('et_ocs_051_2024',49,'3.5.6').
et_source_location('et_ocs_051_2024',49,pages([28])).
et_specification('et_ocs_051_2024',49,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança – PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
et_provenance('c051_2024_et_00049','et_ocs_051_2024',paragraphs([49])).
et_provenance_page('c051_2024_et_00049','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00049','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00050','ET 3.5.6.1','3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais;').
clause_of('c051_2024_et_00050','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',50,'3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais;').
et_source_item('et_ocs_051_2024',50,'3.5.6.1').
et_source_location('et_ocs_051_2024',50,pages([28])).
et_specification('et_ocs_051_2024',50,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais;').
et_provenance('c051_2024_et_00050','et_ocs_051_2024',paragraphs([50])).
et_provenance_page('c051_2024_et_00050','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00050','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00051','ET 3.5.6.2','3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação;').
clause_of('c051_2024_et_00051','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',51,'3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação;').
et_source_item('et_ocs_051_2024',51,'3.5.6.2').
et_source_location('et_ocs_051_2024',51,pages([28])).
et_specification('et_ocs_051_2024',51,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação;').
et_provenance('c051_2024_et_00051','et_ocs_051_2024',paragraphs([51])).
et_provenance_page('c051_2024_et_00051','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00051','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00052','ET 3.5.6.3','3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS);').
clause_of('c051_2024_et_00052','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',52,'3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS);').
et_source_item('et_ocs_051_2024',52,'3.5.6.3').
et_source_location('et_ocs_051_2024',52,pages([28])).
et_specification('et_ocs_051_2024',52,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS);').
et_provenance('c051_2024_et_00052','et_ocs_051_2024',paragraphs([52])).
et_provenance_page('c051_2024_et_00052','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00052','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00053','ET 3.5.6.4','3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares;').
clause_of('c051_2024_et_00053','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',53,'3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares;').
et_source_item('et_ocs_051_2024',53,'3.5.6.4').
et_source_location('et_ocs_051_2024',53,pages([28])).
et_specification('et_ocs_051_2024',53,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares;').
et_provenance('c051_2024_et_00053','et_ocs_051_2024',paragraphs([53])).
et_provenance_page('c051_2024_et_00053','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00053','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00054','ET 3.5.7','3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens.').
clause_of('c051_2024_et_00054','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',54,'3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens.').
et_source_item('et_ocs_051_2024',54,'3.5.7').
et_source_location('et_ocs_051_2024',54,pages([28])).
et_specification('et_ocs_051_2024',54,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens.').
et_provenance('c051_2024_et_00054','et_ocs_051_2024',paragraphs([54])).
et_provenance_page('c051_2024_et_00054','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00054','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00055','ET 3.5.8','3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou por videoconferência.').
clause_of('c051_2024_et_00055','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',55,'3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou por videoconferência.').
et_source_item('et_ocs_051_2024',55,'3.5.8').
et_source_location('et_ocs_051_2024',55,pages([28])).
et_specification('et_ocs_051_2024',55,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou por videoconferência.').
et_provenance('c051_2024_et_00055','et_ocs_051_2024',paragraphs([55])).
et_provenance_page('c051_2024_et_00055','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00055','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00056','ET 3.5.9','3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em qualquer uma das unidades funcionais do BNDES listadas no item 2.').
clause_of('c051_2024_et_00056','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',56,'3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em qualquer uma das unidades funcionais do BNDES listadas no item 2.').
et_source_item('et_ocs_051_2024',56,'3.5.9').
et_source_location('et_ocs_051_2024',56,pages([28])).
et_specification('et_ocs_051_2024',56,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em qualquer uma das unidades funcionais do BNDES listadas no item 2.').
et_provenance('c051_2024_et_00056','et_ocs_051_2024',paragraphs([56])).
et_provenance_page('c051_2024_et_00056','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00056','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00057','ET 3.5.9.1','3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para atendimento nos seus postos de atendimento.').
clause_of('c051_2024_et_00057','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',57,'3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para atendimento nos seus postos de atendimento.').
et_source_item('et_ocs_051_2024',57,'3.5.9.1').
et_source_location('et_ocs_051_2024',57,pages([28])).
et_specification('et_ocs_051_2024',57,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para atendimento nos seus postos de atendimento.').
et_provenance('c051_2024_et_00057','et_ocs_051_2024',paragraphs([57])).
et_provenance_page('c051_2024_et_00057','et_ocs_051_2024',pages([28])).
et_clause_scope('c051_2024_et_00057','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00058','ET 3.5.9.1','3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
clause_of('c051_2024_et_00058','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',58,'3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
et_source_item('et_ocs_051_2024',58,'3.5.9.1').
et_source_location('et_ocs_051_2024',58,pages([29])).
et_specification('et_ocs_051_2024',58,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
et_provenance('c051_2024_et_00058','et_ocs_051_2024',paragraphs([58])).
et_provenance_page('c051_2024_et_00058','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00058','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00059','ET 3.5.9.2','3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas “visitas solicitadas” pelo BNDES e devem ser executadas pela Contratada para garantir a prestação do serviço no prazo contratado e sem custos adicionais para o BNDES.').
clause_of('c051_2024_et_00059','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',59,'3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas “visitas solicitadas” pelo BNDES e devem ser executadas pela Contratada para garantir a prestação do serviço no prazo contratado e sem custos adicionais para o BNDES.').
et_source_item('et_ocs_051_2024',59,'3.5.9.2').
et_source_location('et_ocs_051_2024',59,pages([29])).
et_specification('et_ocs_051_2024',59,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas “visitas solicitadas” pelo BNDES e devem ser executadas pela Contratada para garantir a prestação do serviço no prazo contratado e sem custos adicionais para o BNDES.').
et_provenance('c051_2024_et_00059','et_ocs_051_2024',paragraphs([59])).
et_provenance_page('c051_2024_et_00059','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00059','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00060','ET 3.5.10','3.5.10. Renovação de certificado digital e-CPF (A3)').
clause_of('c051_2024_et_00060','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',60,'3.5.10. Renovação de certificado digital e-CPF (A3)').
et_source_item('et_ocs_051_2024',60,'3.5.10').
et_source_location('et_ocs_051_2024',60,pages([29])).
et_specification('et_ocs_051_2024',60,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.10. Renovação de certificado digital e-CPF (A3)').
et_provenance('c051_2024_et_00060','et_ocs_051_2024',paragraphs([60])).
et_provenance_page('c051_2024_et_00060','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00060','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00061','ET 3.5.10.1','3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na emissão do certificado.').
clause_of('c051_2024_et_00061','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',61,'3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na emissão do certificado.').
et_source_item('et_ocs_051_2024',61,'3.5.10.1').
et_source_location('et_ocs_051_2024',61,pages([29])).
et_specification('et_ocs_051_2024',61,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na emissão do certificado.').
et_provenance('c051_2024_et_00061','et_ocs_051_2024',paragraphs([61])).
et_provenance_page('c051_2024_et_00061','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00061','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00062','ET 3.5.10.2','3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada.').
clause_of('c051_2024_et_00062','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',62,'3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada.').
et_source_item('et_ocs_051_2024',62,'3.5.10.2').
et_source_location('et_ocs_051_2024',62,pages([29])).
et_specification('et_ocs_051_2024',62,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada.').
et_provenance('c051_2024_et_00062','et_ocs_051_2024',paragraphs([62])).
et_provenance_page('c051_2024_et_00062','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00062','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00063','ET 3.5.10.3','3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário.').
clause_of('c051_2024_et_00063','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',63,'3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário.').
et_source_item('et_ocs_051_2024',63,'3.5.10.3').
et_source_location('et_ocs_051_2024',63,pages([29])).
et_specification('et_ocs_051_2024',63,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário.').
et_provenance('c051_2024_et_00063','et_ocs_051_2024',paragraphs([63])).
et_provenance_page('c051_2024_et_00063','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00063','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00064','ET 3.5.10.4','3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
clause_of('c051_2024_et_00064','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',64,'3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
et_source_item('et_ocs_051_2024',64,'3.5.10.4').
et_source_location('et_ocs_051_2024',64,pages([29])).
et_specification('et_ocs_051_2024',64,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
et_provenance('c051_2024_et_00064','et_ocs_051_2024',paragraphs([64])).
et_provenance_page('c051_2024_et_00064','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00064','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00065','ET 3.5.11','3.5.11. Gestão dos tokens no BNDES').
clause_of('c051_2024_et_00065','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',65,'3.5.11. Gestão dos tokens no BNDES').
et_source_item('et_ocs_051_2024',65,'3.5.11').
et_source_location('et_ocs_051_2024',65,pages([29])).
et_specification('et_ocs_051_2024',65,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.11. Gestão dos tokens no BNDES').
et_provenance('c051_2024_et_00065','et_ocs_051_2024',paragraphs([65])).
et_provenance_page('c051_2024_et_00065','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00065','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00066','ET 3.5.11.1','3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
clause_of('c051_2024_et_00066','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',66,'3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
et_source_item('et_ocs_051_2024',66,'3.5.11.1').
et_source_location('et_ocs_051_2024',66,pages([29])).
et_specification('et_ocs_051_2024',66,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
et_provenance('c051_2024_et_00066','et_ocs_051_2024',paragraphs([66])).
et_provenance_page('c051_2024_et_00066','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00066','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00067','ET 3.5.12','3.5.12. Visitas solicitadas').
clause_of('c051_2024_et_00067','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',67,'3.5.12. Visitas solicitadas').
et_source_item('et_ocs_051_2024',67,'3.5.12').
et_source_location('et_ocs_051_2024',67,pages([29])).
et_specification('et_ocs_051_2024',67,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.12. Visitas solicitadas').
et_provenance('c051_2024_et_00067','et_ocs_051_2024',paragraphs([67])).
et_provenance_page('c051_2024_et_00067','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00067','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00068','ET 3.5.12.1','3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
clause_of('c051_2024_et_00068','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',68,'3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_source_item('et_ocs_051_2024',68,'3.5.12.1').
et_source_location('et_ocs_051_2024',68,pages([29])).
et_specification('et_ocs_051_2024',68,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_provenance('c051_2024_et_00068','et_ocs_051_2024',paragraphs([68])).
et_provenance_page('c051_2024_et_00068','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00068','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00069','ET 3.6','3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
clause_of('c051_2024_et_00069','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',69,'3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
et_source_item('et_ocs_051_2024',69,'3.6').
et_source_location('et_ocs_051_2024',69,pages([29])).
et_specification('et_ocs_051_2024',69,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
et_provenance('c051_2024_et_00069','et_ocs_051_2024',paragraphs([69])).
et_provenance_page('c051_2024_et_00069','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00069','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00070','ET 3.6.1','3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil').
clause_of('c051_2024_et_00070','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',70,'3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil').
et_source_item('et_ocs_051_2024',70,'3.6.1').
et_source_location('et_ocs_051_2024',70,pages([29])).
et_specification('et_ocs_051_2024',70,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil').
et_provenance('c051_2024_et_00070','et_ocs_051_2024',paragraphs([70])).
et_provenance_page('c051_2024_et_00070','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00070','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00071','ET 3.6.1.1','3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil3 ou documentação que vier a sucedê-lo.').
clause_of('c051_2024_et_00071','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',71,'3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil3 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_051_2024',71,'3.6.1.1').
et_source_location('et_ocs_051_2024',71,pages([29])).
et_specification('et_ocs_051_2024',71,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil3 ou documentação que vier a sucedê-lo.').
et_provenance('c051_2024_et_00071','et_ocs_051_2024',paragraphs([71])).
et_provenance_page('c051_2024_et_00071','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00071','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00072','ET 3.6.2','3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c051_2024_et_00072','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',72,'3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_051_2024',72,'3.6.2').
et_source_location('et_ocs_051_2024',72,pages([29])).
et_specification('et_ocs_051_2024',72,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c051_2024_et_00072','et_ocs_051_2024',paragraphs([72])).
et_provenance_page('c051_2024_et_00072','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00072','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00073','ET 5.2','5.2.-Certificados-ICP-Brasil').
clause_of('c051_2024_et_00073','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',73,'5.2.-Certificados-ICP-Brasil').
et_source_item('et_ocs_051_2024',73,'5.2').
et_source_location('et_ocs_051_2024',73,pages([29])).
et_specification('et_ocs_051_2024',73,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.-Certificados-ICP-Brasil').
et_provenance('c051_2024_et_00073','et_ocs_051_2024',paragraphs([73])).
et_provenance_page('c051_2024_et_00073','et_ocs_051_2024',pages([29])).
et_clause_scope('c051_2024_et_00073','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00074','ET 3.6.2.1','3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
clause_of('c051_2024_et_00074','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',74,'3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_051_2024',74,'3.6.2.1').
et_source_location('et_ocs_051_2024',74,pages([30])).
et_specification('et_ocs_051_2024',74,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
et_provenance('c051_2024_et_00074','et_ocs_051_2024',paragraphs([74])).
et_provenance_page('c051_2024_et_00074','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00074','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00075','ET 3.6.3','3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil').
clause_of('c051_2024_et_00075','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',75,'3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil').
et_source_item('et_ocs_051_2024',75,'3.6.3').
et_source_location('et_ocs_051_2024',75,pages([30])).
et_specification('et_ocs_051_2024',75,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil').
et_provenance('c051_2024_et_00075','et_ocs_051_2024',paragraphs([75])).
et_provenance_page('c051_2024_et_00075','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00075','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00076','ET 3.6.3.1','3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo.').
clause_of('c051_2024_et_00076','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',76,'3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_051_2024',76,'3.6.3.1').
et_source_location('et_ocs_051_2024',76,pages([30])).
et_specification('et_ocs_051_2024',76,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo.').
et_provenance('c051_2024_et_00076','et_ocs_051_2024',paragraphs([76])).
et_provenance_page('c051_2024_et_00076','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00076','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00077','ET 3.6.4','3.6.4. Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1)').
clause_of('c051_2024_et_00077','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',77,'3.6.4. Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1)').
et_source_item('et_ocs_051_2024',77,'3.6.4').
et_source_location('et_ocs_051_2024',77,pages([30])).
et_specification('et_ocs_051_2024',77,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.4. Certificado digital SPB – Sistema de Pagamentos Brasileiro (A1)').
et_provenance('c051_2024_et_00077','et_ocs_051_2024',paragraphs([77])).
et_provenance_page('c051_2024_et_00077','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00077','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00078','ET 3.6.4.1','3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil;').
clause_of('c051_2024_et_00078','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',78,'3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil;').
et_source_item('et_ocs_051_2024',78,'3.6.4.1').
et_source_location('et_ocs_051_2024',78,pages([30])).
et_specification('et_ocs_051_2024',78,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil;').
et_provenance('c051_2024_et_00078','et_ocs_051_2024',paragraphs([78])).
et_provenance_page('c051_2024_et_00078','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00078','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00079','ET 3.6.4.2','3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP-Brasil;').
clause_of('c051_2024_et_00079','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',79,'3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP-Brasil;').
et_source_item('et_ocs_051_2024',79,'3.6.4.2').
et_source_location('et_ocs_051_2024',79,pages([30])).
et_specification('et_ocs_051_2024',79,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB – Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP-Brasil;').
et_provenance('c051_2024_et_00079','et_ocs_051_2024',paragraphs([79])).
et_provenance_page('c051_2024_et_00079','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00079','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00080','ET 3.6.4.3','3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo.').
clause_of('c051_2024_et_00080','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',80,'3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_051_2024',80,'3.6.4.3').
et_source_location('et_ocs_051_2024',80,pages([30])).
et_specification('et_ocs_051_2024',80,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo.').
et_provenance('c051_2024_et_00080','et_ocs_051_2024',paragraphs([80])).
et_provenance_page('c051_2024_et_00080','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00080','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00081','ET 3.6.5','3.6.5. Visitas solicitadas').
clause_of('c051_2024_et_00081','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',81,'3.6.5. Visitas solicitadas').
et_source_item('et_ocs_051_2024',81,'3.6.5').
et_source_location('et_ocs_051_2024',81,pages([30])).
et_specification('et_ocs_051_2024',81,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.5. Visitas solicitadas').
et_provenance('c051_2024_et_00081','et_ocs_051_2024',paragraphs([81])).
et_provenance_page('c051_2024_et_00081','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00081','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00082','ET 3.6.5.1','3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
clause_of('c051_2024_et_00082','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',82,'3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_source_item('et_ocs_051_2024',82,'3.6.5.1').
et_source_location('et_ocs_051_2024',82,pages([30])).
et_specification('et_ocs_051_2024',82,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_provenance('c051_2024_et_00082','et_ocs_051_2024',paragraphs([82])).
et_provenance_page('c051_2024_et_00082','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00082','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00083','ET 3.7','3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP').
clause_of('c051_2024_et_00083','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',83,'3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP').
et_source_item('et_ocs_051_2024',83,'3.7').
et_source_location('et_ocs_051_2024',83,pages([30])).
et_specification('et_ocs_051_2024',83,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP').
et_provenance('c051_2024_et_00083','et_ocs_051_2024',paragraphs([83])).
et_provenance_page('c051_2024_et_00083','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00083','noncontracted_lot_v').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00084','ET 3.7.1','3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil;').
clause_of('c051_2024_et_00084','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',84,'3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil;').
et_source_item('et_ocs_051_2024',84,'3.7.1').
et_source_location('et_ocs_051_2024',84,pages([30])).
et_specification('et_ocs_051_2024',84,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil;').
et_provenance('c051_2024_et_00084','et_ocs_051_2024',paragraphs([84])).
et_provenance_page('c051_2024_et_00084','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00084','noncontracted_lot_v').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00085','ET 3.7.2','3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança – Módulo de compensação de boletos de pagamento CMP – em sua última versão, da Nuclea (antiga Câmara Interbancária de Pagamentos – CIP) ou em manual que vier a sucedê-lo. Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c051_2024_et_00085','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',85,'3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança – Módulo de compensação de boletos de pagamento CMP – em sua última versão, da Nuclea (antiga Câmara Interbancária de Pagamentos – CIP) ou em manual que vier a sucedê-lo. Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_051_2024',85,'3.7.2').
et_source_location('et_ocs_051_2024',85,pages([30])).
et_specification('et_ocs_051_2024',85,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança – Módulo de compensação de boletos de pagamento CMP – em sua última versão, da Nuclea (antiga Câmara Interbancária de Pagamentos – CIP) ou em manual que vier a sucedê-lo. Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c051_2024_et_00085','et_ocs_051_2024',paragraphs([85])).
et_provenance_page('c051_2024_et_00085','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00085','noncontracted_lot_v').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00086','ET 5.2','5.2.-Certificados-ICP-Brasil Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c051_2024_et_00086','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',86,'5.2.-Certificados-ICP-Brasil Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_051_2024',86,'5.2').
et_source_location('et_ocs_051_2024',86,pages([30])).
et_specification('et_ocs_051_2024',86,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.-Certificados-ICP-Brasil Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c051_2024_et_00086','et_ocs_051_2024',paragraphs([86])).
et_provenance_page('c051_2024_et_00086','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00086','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00087','ET 5.2','5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf').
clause_of('c051_2024_et_00087','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',87,'5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf').
et_source_item('et_ocs_051_2024',87,'5.2').
et_source_location('et_ocs_051_2024',87,pages([30])).
et_specification('et_ocs_051_2024',87,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf').
et_provenance('c051_2024_et_00087','et_ocs_051_2024',paragraphs([87])).
et_provenance_page('c051_2024_et_00087','et_ocs_051_2024',pages([30])).
et_clause_scope('c051_2024_et_00087','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00088','ET 3.7.3','3.7.3. Visitas solicitadas').
clause_of('c051_2024_et_00088','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',88,'3.7.3. Visitas solicitadas').
et_source_item('et_ocs_051_2024',88,'3.7.3').
et_source_location('et_ocs_051_2024',88,pages([31])).
et_specification('et_ocs_051_2024',88,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.7.3. Visitas solicitadas').
et_provenance('c051_2024_et_00088','et_ocs_051_2024',paragraphs([88])).
et_provenance_page('c051_2024_et_00088','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00088','noncontracted_lot_v').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00089','ET 3.7.3.1','3.7.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
clause_of('c051_2024_et_00089','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',89,'3.7.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_source_item('et_ocs_051_2024',89,'3.7.3.1').
et_source_location('et_ocs_051_2024',89,pages([31])).
et_specification('et_ocs_051_2024',89,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.7.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_provenance('c051_2024_et_00089','et_ocs_051_2024',paragraphs([89])).
et_provenance_page('c051_2024_et_00089','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00089','noncontracted_lot_v').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00090','ET 3.8','3.8. Lote VI - Certificados digitais padrão ICP-Brasil (A1) servidores e serviços').
clause_of('c051_2024_et_00090','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',90,'3.8. Lote VI - Certificados digitais padrão ICP-Brasil (A1) servidores e serviços').
et_source_item('et_ocs_051_2024',90,'3.8').
et_source_location('et_ocs_051_2024',90,pages([31])).
et_specification('et_ocs_051_2024',90,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8. Lote VI - Certificados digitais padrão ICP-Brasil (A1) servidores e serviços').
et_provenance('c051_2024_et_00090','et_ocs_051_2024',paragraphs([90])).
et_provenance_page('c051_2024_et_00090','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00090','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00091','ET 3.8.1','3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
clause_of('c051_2024_et_00091','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',91,'3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
et_source_item('et_ocs_051_2024',91,'3.8.1').
et_source_location('et_ocs_051_2024',91,pages([31])).
et_specification('et_ocs_051_2024',91,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
et_provenance('c051_2024_et_00091','et_ocs_051_2024',paragraphs([91])).
et_provenance_page('c051_2024_et_00091','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00091','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00092','ET 3.8.1.1','3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produção ou homologação, do tipo A1, emitido em hierarquia válida e atual da ICP-Brasil e campo obrigatório SERIALNUMBER contendo o CNPJ do BNDES para utilização nas integrações com o FGC e o BB (Banco do Brasil);').
clause_of('c051_2024_et_00092','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',92,'3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produção ou homologação, do tipo A1, emitido em hierarquia válida e atual da ICP-Brasil e campo obrigatório SERIALNUMBER contendo o CNPJ do BNDES para utilização nas integrações com o FGC e o BB (Banco do Brasil);').
et_source_item('et_ocs_051_2024',92,'3.8.1.1').
et_source_location('et_ocs_051_2024',92,pages([31])).
et_specification('et_ocs_051_2024',92,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produção ou homologação, do tipo A1, emitido em hierarquia válida e atual da ICP-Brasil e campo obrigatório SERIALNUMBER contendo o CNPJ do BNDES para utilização nas integrações com o FGC e o BB (Banco do Brasil);').
et_provenance('c051_2024_et_00092','et_ocs_051_2024',paragraphs([92])).
et_provenance_page('c051_2024_et_00092','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00092','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00093','ET 3.8.1.2','3.8.1.2. O Certificado Digital deve atender às especificações do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuições” e “Manual para Instituição Associada para a integração com o BB”, definidos pelo FGC e pelo BB, disponíveis no portal do FGC a seguir, ou outros que venham a substituí-los: FGC-Censo8 FGC-Contribuições9 FGC-BB10').
clause_of('c051_2024_et_00093','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',93,'3.8.1.2. O Certificado Digital deve atender às especificações do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuições” e “Manual para Instituição Associada para a integração com o BB”, definidos pelo FGC e pelo BB, disponíveis no portal do FGC a seguir, ou outros que venham a substituí-los: FGC-Censo8 FGC-Contribuições9 FGC-BB10').
et_source_item('et_ocs_051_2024',93,'3.8.1.2').
et_source_location('et_ocs_051_2024',93,pages([31])).
et_specification('et_ocs_051_2024',93,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.1.2. O Certificado Digital deve atender às especificações do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuições” e “Manual para Instituição Associada para a integração com o BB”, definidos pelo FGC e pelo BB, disponíveis no portal do FGC a seguir, ou outros que venham a substituí-los: FGC-Censo8 FGC-Contribuições9 FGC-BB10').
et_provenance('c051_2024_et_00093','et_ocs_051_2024',paragraphs([93])).
et_provenance_page('c051_2024_et_00093','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00093','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00094','ET 3.8.2','3.8.2. Certificado digital Cadastro Positivo (A1)').
clause_of('c051_2024_et_00094','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',94,'3.8.2. Certificado digital Cadastro Positivo (A1)').
et_source_item('et_ocs_051_2024',94,'3.8.2').
et_source_location('et_ocs_051_2024',94,pages([31])).
et_specification('et_ocs_051_2024',94,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.2. Certificado digital Cadastro Positivo (A1)').
et_provenance('c051_2024_et_00094','et_ocs_051_2024',paragraphs([94])).
et_provenance_page('c051_2024_et_00094','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00094','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00095','ET 3.8.2.1','3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP), tipo A1, padrão ICP-Brasil;').
clause_of('c051_2024_et_00095','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',95,'3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP), tipo A1, padrão ICP-Brasil;').
et_source_item('et_ocs_051_2024',95,'3.8.2.1').
et_source_location('et_ocs_051_2024',95,pages([31])).
et_specification('et_ocs_051_2024',95,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP), tipo A1, padrão ICP-Brasil;').
et_provenance('c051_2024_et_00095','et_ocs_051_2024',paragraphs([95])).
et_provenance_page('c051_2024_et_00095','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00095','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00096','ET 3.8.2.2','3.8.2.2. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no “Manual de Segurança da RSFN”;').
clause_of('c051_2024_et_00096','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',96,'3.8.2.2. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no “Manual de Segurança da RSFN”;').
et_source_item('et_ocs_051_2024',96,'3.8.2.2').
et_source_location('et_ocs_051_2024',96,pages([31])).
et_specification('et_ocs_051_2024',96,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.2.2. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no “Manual de Segurança da RSFN”;').
et_provenance('c051_2024_et_00096','et_ocs_051_2024',paragraphs([96])).
et_provenance_page('c051_2024_et_00096','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00096','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00097','ET 3.8.2.3','3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do manual técnico da Câmara de Cessão de Crédito – C3 – em sua última versão. A C3 é parte integrante da Nuclea.').
clause_of('c051_2024_et_00097','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',97,'3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do manual técnico da Câmara de Cessão de Crédito – C3 – em sua última versão. A C3 é parte integrante da Nuclea.').
et_source_item('et_ocs_051_2024',97,'3.8.2.3').
et_source_location('et_ocs_051_2024',97,pages([31])).
et_specification('et_ocs_051_2024',97,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do manual técnico da Câmara de Cessão de Crédito – C3 – em sua última versão. A C3 é parte integrante da Nuclea.').
et_provenance('c051_2024_et_00097','et_ocs_051_2024',paragraphs([97])).
et_provenance_page('c051_2024_et_00097','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00097','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00098','ET 3.8.3','3.8.3. Certificado digital Infoconv (A1)').
clause_of('c051_2024_et_00098','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',98,'3.8.3. Certificado digital Infoconv (A1)').
et_source_item('et_ocs_051_2024',98,'3.8.3').
et_source_location('et_ocs_051_2024',98,pages([31])).
et_specification('et_ocs_051_2024',98,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.3. Certificado digital Infoconv (A1)').
et_provenance('c051_2024_et_00098','et_ocs_051_2024',paragraphs([98])).
et_provenance_page('c051_2024_et_00098','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00098','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00099','ET 3.8.3.1','3.8.3.1. Certificados digitais de servidor para uso por empresas ou órgãos da administração pública, que assinam contratos com a Receita Federal e com o Serviço Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informações para Convenentes via WebServices (INFOCONV), tipo A1, padrão ICP- Brasil; https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf 9 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf 10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v10-publicado- em-20211207.pdf').
clause_of('c051_2024_et_00099','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',99,'3.8.3.1. Certificados digitais de servidor para uso por empresas ou órgãos da administração pública, que assinam contratos com a Receita Federal e com o Serviço Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informações para Convenentes via WebServices (INFOCONV), tipo A1, padrão ICP- Brasil; https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf 9 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf 10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v10-publicado- em-20211207.pdf').
et_source_item('et_ocs_051_2024',99,'3.8.3.1').
et_source_location('et_ocs_051_2024',99,pages([31])).
et_specification('et_ocs_051_2024',99,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.3.1. Certificados digitais de servidor para uso por empresas ou órgãos da administração pública, que assinam contratos com a Receita Federal e com o Serviço Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informações para Convenentes via WebServices (INFOCONV), tipo A1, padrão ICP- Brasil; https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf 9 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf 10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v10-publicado- em-20211207.pdf').
et_provenance('c051_2024_et_00099','et_ocs_051_2024',paragraphs([99])).
et_provenance_page('c051_2024_et_00099','et_ocs_051_2024',pages([31])).
et_clause_scope('c051_2024_et_00099','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00100','ET 3.8.3.2','3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB.').
clause_of('c051_2024_et_00100','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',100,'3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB.').
et_source_item('et_ocs_051_2024',100,'3.8.3.2').
et_source_location('et_ocs_051_2024',100,pages([32])).
et_specification('et_ocs_051_2024',100,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB.').
et_provenance('c051_2024_et_00100','et_ocs_051_2024',paragraphs([100])).
et_provenance_page('c051_2024_et_00100','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00100','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00101','ET 3.8.4','3.8.4. Visitas solicitadas').
clause_of('c051_2024_et_00101','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',101,'3.8.4. Visitas solicitadas').
et_source_item('et_ocs_051_2024',101,'3.8.4').
et_source_location('et_ocs_051_2024',101,pages([32])).
et_specification('et_ocs_051_2024',101,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.4. Visitas solicitadas').
et_provenance('c051_2024_et_00101','et_ocs_051_2024',paragraphs([101])).
et_provenance_page('c051_2024_et_00101','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00101','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00102','ET 3.8.4.1','3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
clause_of('c051_2024_et_00102','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',102,'3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_source_item('et_ocs_051_2024',102,'3.8.4.1').
et_source_location('et_ocs_051_2024',102,pages([32])).
et_specification('et_ocs_051_2024',102,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_provenance('c051_2024_et_00102','et_ocs_051_2024',paragraphs([102])).
et_provenance_page('c051_2024_et_00102','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00102','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00103','ET 3.9','3.9. Funcionamento e garantia dos tokens para certificados A3').
clause_of('c051_2024_et_00103','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',103,'3.9. Funcionamento e garantia dos tokens para certificados A3').
et_source_item('et_ocs_051_2024',103,'3.9').
et_source_location('et_ocs_051_2024',103,pages([32])).
et_specification('et_ocs_051_2024',103,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9. Funcionamento e garantia dos tokens para certificados A3').
et_provenance('c051_2024_et_00103','et_ocs_051_2024',paragraphs([103])).
et_provenance_page('c051_2024_et_00103','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00103','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00104','ET 3.9.1','3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato').
clause_of('c051_2024_et_00104','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',104,'3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato').
et_source_item('et_ocs_051_2024',104,'3.9.1').
et_source_location('et_ocs_051_2024',104,pages([32])).
et_specification('et_ocs_051_2024',104,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato').
et_provenance('c051_2024_et_00104','et_ocs_051_2024',paragraphs([104])).
et_provenance_page('c051_2024_et_00104','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00104','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00105','ET 3.9.2','3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais.').
clause_of('c051_2024_et_00105','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',105,'3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais.').
et_source_item('et_ocs_051_2024',105,'3.9.2').
et_source_location('et_ocs_051_2024',105,pages([32])).
et_specification('et_ocs_051_2024',105,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais.').
et_provenance('c051_2024_et_00105','et_ocs_051_2024',paragraphs([105])).
et_provenance_page('c051_2024_et_00105','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00105','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00106','ET 3.9.3','3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens.').
clause_of('c051_2024_et_00106','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',106,'3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens.').
et_source_item('et_ocs_051_2024',106,'3.9.3').
et_source_location('et_ocs_051_2024',106,pages([32])).
et_specification('et_ocs_051_2024',106,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens.').
et_provenance('c051_2024_et_00106','et_ocs_051_2024',paragraphs([106])).
et_provenance_page('c051_2024_et_00106','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00106','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00107','ET 3.9.4','3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada.').
clause_of('c051_2024_et_00107','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',107,'3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada.').
et_source_item('et_ocs_051_2024',107,'3.9.4').
et_source_location('et_ocs_051_2024',107,pages([32])).
et_specification('et_ocs_051_2024',107,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada.').
et_provenance('c051_2024_et_00107','et_ocs_051_2024',paragraphs([107])).
et_provenance_page('c051_2024_et_00107','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00107','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00108','ET 3.9.5','3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES.').
clause_of('c051_2024_et_00108','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',108,'3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES.').
et_source_item('et_ocs_051_2024',108,'3.9.5').
et_source_location('et_ocs_051_2024',108,pages([32])).
et_specification('et_ocs_051_2024',108,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES.').
et_provenance('c051_2024_et_00108','et_ocs_051_2024',paragraphs([108])).
et_provenance_page('c051_2024_et_00108','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00108','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00109','ET 3.9.6','3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido.').
clause_of('c051_2024_et_00109','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',109,'3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido.').
et_source_item('et_ocs_051_2024',109,'3.9.6').
et_source_location('et_ocs_051_2024',109,pages([32])).
et_specification('et_ocs_051_2024',109,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido.').
et_provenance('c051_2024_et_00109','et_ocs_051_2024',paragraphs([109])).
et_provenance_page('c051_2024_et_00109','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00109','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00110','ET 3.9.7','3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
clause_of('c051_2024_et_00110','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',110,'3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
et_source_item('et_ocs_051_2024',110,'3.9.7').
et_source_location('et_ocs_051_2024',110,pages([32])).
et_specification('et_ocs_051_2024',110,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
et_provenance('c051_2024_et_00110','et_ocs_051_2024',paragraphs([110])).
et_provenance_page('c051_2024_et_00110','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00110','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00111','ET 3.9.8','3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los.').
clause_of('c051_2024_et_00111','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',111,'3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los.').
et_source_item('et_ocs_051_2024',111,'3.9.8').
et_source_location('et_ocs_051_2024',111,pages([32])).
et_specification('et_ocs_051_2024',111,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los.').
et_provenance('c051_2024_et_00111','et_ocs_051_2024',paragraphs([111])).
et_provenance_page('c051_2024_et_00111','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00111','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00112','ET 3.9.1','3.9.1. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PIN sem bloquear o respectivo PIN.').
clause_of('c051_2024_et_00112','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',112,'3.9.1. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PIN sem bloquear o respectivo PIN.').
et_source_item('et_ocs_051_2024',112,'3.9.1').
et_source_location('et_ocs_051_2024',112,pages([32])).
et_specification('et_ocs_051_2024',112,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.1. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PIN sem bloquear o respectivo PIN.').
et_provenance('c051_2024_et_00112','et_ocs_051_2024',paragraphs([112])).
et_provenance_page('c051_2024_et_00112','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00112','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00113','ET 3.9.2','3.9.2. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK.').
clause_of('c051_2024_et_00113','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',113,'3.9.2. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK.').
et_source_item('et_ocs_051_2024',113,'3.9.2').
et_source_location('et_ocs_051_2024',113,pages([32])).
et_specification('et_ocs_051_2024',113,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.2. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK.').
et_provenance('c051_2024_et_00113','et_ocs_051_2024',paragraphs([113])).
et_provenance_page('c051_2024_et_00113','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00113','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00114','ET 3.9.3','3.9.3. A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES.').
clause_of('c051_2024_et_00114','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',114,'3.9.3. A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES.').
et_source_item('et_ocs_051_2024',114,'3.9.3').
et_source_location('et_ocs_051_2024',114,pages([32])).
et_specification('et_ocs_051_2024',114,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.3. A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES.').
et_provenance('c051_2024_et_00114','et_ocs_051_2024',paragraphs([114])).
et_provenance_page('c051_2024_et_00114','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00114','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00115','ET 3.9.3.1','3.9.3.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados.').
clause_of('c051_2024_et_00115','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',115,'3.9.3.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados.').
et_source_item('et_ocs_051_2024',115,'3.9.3.1').
et_source_location('et_ocs_051_2024',115,pages([32])).
et_specification('et_ocs_051_2024',115,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.3.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados.').
et_provenance('c051_2024_et_00115','et_ocs_051_2024',paragraphs([115])).
et_provenance_page('c051_2024_et_00115','et_ocs_051_2024',pages([32])).
et_clause_scope('c051_2024_et_00115','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00116','ET 3.9.3.2','3.9.3.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
clause_of('c051_2024_et_00116','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',116,'3.9.3.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
et_source_item('et_ocs_051_2024',116,'3.9.3.2').
et_source_location('et_ocs_051_2024',116,pages([33])).
et_specification('et_ocs_051_2024',116,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.3.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
et_provenance('c051_2024_et_00116','et_ocs_051_2024',paragraphs([116])).
et_provenance_page('c051_2024_et_00116','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00116','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00117','ET 3.9.4','3.9.4. A Contratada deverá prestar efetivo suporte à instalação do software necessário para o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento.').
clause_of('c051_2024_et_00117','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',117,'3.9.4. A Contratada deverá prestar efetivo suporte à instalação do software necessário para o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento.').
et_source_item('et_ocs_051_2024',117,'3.9.4').
et_source_location('et_ocs_051_2024',117,pages([33])).
et_specification('et_ocs_051_2024',117,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.4. A Contratada deverá prestar efetivo suporte à instalação do software necessário para o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento.').
et_provenance('c051_2024_et_00117','et_ocs_051_2024',paragraphs([117])).
et_provenance_page('c051_2024_et_00117','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00117','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00118','ET 3.9.5','3.9.5. A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento feito pelo BNDES.').
clause_of('c051_2024_et_00118','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',118,'3.9.5. A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento feito pelo BNDES.').
et_source_item('et_ocs_051_2024',118,'3.9.5').
et_source_location('et_ocs_051_2024',118,pages([33])).
et_specification('et_ocs_051_2024',118,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.5. A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento feito pelo BNDES.').
et_provenance('c051_2024_et_00118','et_ocs_051_2024',paragraphs([118])).
et_provenance_page('c051_2024_et_00118','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00118','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00119','ET 3.9.6','3.9.6. Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo.').
clause_of('c051_2024_et_00119','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',119,'3.9.6. Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo.').
et_source_item('et_ocs_051_2024',119,'3.9.6').
et_source_location('et_ocs_051_2024',119,pages([33])).
et_specification('et_ocs_051_2024',119,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.9.6. Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo.').
et_provenance('c051_2024_et_00119','et_ocs_051_2024',paragraphs([119])).
et_provenance_page('c051_2024_et_00119','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00119','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00120','ET 3.10','3.10. Visitas solicitadas pelo BNDES').
clause_of('c051_2024_et_00120','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',120,'3.10. Visitas solicitadas pelo BNDES').
et_source_item('et_ocs_051_2024',120,'3.10').
et_source_location('et_ocs_051_2024',120,pages([33])).
et_specification('et_ocs_051_2024',120,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10. Visitas solicitadas pelo BNDES').
et_provenance('c051_2024_et_00120','et_ocs_051_2024',paragraphs([120])).
et_provenance_page('c051_2024_et_00120','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00120','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00121','ET 3.10.1','3.10.1. As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil.').
clause_of('c051_2024_et_00121','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',121,'3.10.1. As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil.').
et_source_item('et_ocs_051_2024',121,'3.10.1').
et_source_location('et_ocs_051_2024',121,pages([33])).
et_specification('et_ocs_051_2024',121,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.1. As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil.').
et_provenance('c051_2024_et_00121','et_ocs_051_2024',paragraphs([121])).
et_provenance_page('c051_2024_et_00121','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00121','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00122','ET 3.10.2','3.10.2. Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia.').
clause_of('c051_2024_et_00122','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',122,'3.10.2. Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia.').
et_source_item('et_ocs_051_2024',122,'3.10.2').
et_source_location('et_ocs_051_2024',122,pages([33])).
et_specification('et_ocs_051_2024',122,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.2. Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia.').
et_provenance('c051_2024_et_00122','et_ocs_051_2024',paragraphs([122])).
et_provenance_page('c051_2024_et_00122','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00122','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00123','ET 3.10.3','3.10.3. As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local).').
clause_of('c051_2024_et_00123','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',123,'3.10.3. As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local).').
et_source_item('et_ocs_051_2024',123,'3.10.3').
et_source_location('et_ocs_051_2024',123,pages([33])).
et_specification('et_ocs_051_2024',123,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.3. As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local).').
et_provenance('c051_2024_et_00123','et_ocs_051_2024',paragraphs([123])).
et_provenance_page('c051_2024_et_00123','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00123','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00124','ET 3.10.4','3.10.4. As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar.').
clause_of('c051_2024_et_00124','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',124,'3.10.4. As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar.').
et_source_item('et_ocs_051_2024',124,'3.10.4').
et_source_location('et_ocs_051_2024',124,pages([33])).
et_specification('et_ocs_051_2024',124,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.4. As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar.').
et_provenance('c051_2024_et_00124','et_ocs_051_2024',paragraphs([124])).
et_provenance_page('c051_2024_et_00124','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00124','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00125','ET 3.10.5','3.10.5. As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido:').
clause_of('c051_2024_et_00125','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',125,'3.10.5. As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido:').
et_source_item('et_ocs_051_2024',125,'3.10.5').
et_source_location('et_ocs_051_2024',125,pages([33])).
et_specification('et_ocs_051_2024',125,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.5. As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido:').
et_provenance('c051_2024_et_00125','et_ocs_051_2024',paragraphs([125])).
et_provenance_page('c051_2024_et_00125','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00125','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00126','ET 3.10.5.1','3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8.').
clause_of('c051_2024_et_00126','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',126,'3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8.').
et_source_item('et_ocs_051_2024',126,'3.10.5.1').
et_source_location('et_ocs_051_2024',126,pages([33])).
et_specification('et_ocs_051_2024',126,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8.').
et_provenance('c051_2024_et_00126','et_ocs_051_2024',paragraphs([126])).
et_provenance_page('c051_2024_et_00126','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00126','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00127','ET 3.10.5.2','3.10.5.2. Segundo, por validação por videoconferência.').
clause_of('c051_2024_et_00127','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',127,'3.10.5.2. Segundo, por validação por videoconferência.').
et_source_item('et_ocs_051_2024',127,'3.10.5.2').
et_source_location('et_ocs_051_2024',127,pages([33])).
et_specification('et_ocs_051_2024',127,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.5.2. Segundo, por validação por videoconferência.').
et_provenance('c051_2024_et_00127','et_ocs_051_2024',paragraphs([127])).
et_provenance_page('c051_2024_et_00127','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00127','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00128','ET 3.10.5.3','3.10.5.3. Por último, a opção da validação por visita presencial solicitada.').
clause_of('c051_2024_et_00128','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',128,'3.10.5.3. Por último, a opção da validação por visita presencial solicitada.').
et_source_item('et_ocs_051_2024',128,'3.10.5.3').
et_source_location('et_ocs_051_2024',128,pages([33])).
et_specification('et_ocs_051_2024',128,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3.10.5.3. Por último, a opção da validação por visita presencial solicitada.').
et_provenance('c051_2024_et_00128','et_ocs_051_2024',paragraphs([128])).
et_provenance_page('c051_2024_et_00128','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00128','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00129','ET 4','4. CONDIÇÕES GERAIS').
clause_of('c051_2024_et_00129','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',129,'4. CONDIÇÕES GERAIS').
et_source_item('et_ocs_051_2024',129,'4').
et_source_location('et_ocs_051_2024',129,pages([33])).
et_specification('et_ocs_051_2024',129,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4. CONDIÇÕES GERAIS').
et_provenance('c051_2024_et_00129','et_ocs_051_2024',paragraphs([129])).
et_provenance_page('c051_2024_et_00129','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00129','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00130','ET 4.1','4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
clause_of('c051_2024_et_00130','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',130,'4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
et_source_item('et_ocs_051_2024',130,'4.1').
et_source_location('et_ocs_051_2024',130,pages([33])).
et_specification('et_ocs_051_2024',130,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
et_provenance('c051_2024_et_00130','et_ocs_051_2024',paragraphs([130])).
et_provenance_page('c051_2024_et_00130','et_ocs_051_2024',pages([33])).
et_clause_scope('c051_2024_et_00130','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00131','ET 4.2','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES.').
clause_of('c051_2024_et_00131','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',131,'4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES.').
et_source_item('et_ocs_051_2024',131,'4.2').
et_source_location('et_ocs_051_2024',131,pages([34])).
et_specification('et_ocs_051_2024',131,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES.').
et_provenance('c051_2024_et_00131','et_ocs_051_2024',paragraphs([131])).
et_provenance_page('c051_2024_et_00131','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00131','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00132','ET 4.3','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
clause_of('c051_2024_et_00132','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',132,'4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
et_source_item('et_ocs_051_2024',132,'4.3').
et_source_location('et_ocs_051_2024',132,pages([34])).
et_specification('et_ocs_051_2024',132,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
et_provenance('c051_2024_et_00132','et_ocs_051_2024',paragraphs([132])).
et_provenance_page('c051_2024_et_00132','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00132','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00133','ET 4.4','4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo.').
clause_of('c051_2024_et_00133','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',133,'4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo.').
et_source_item('et_ocs_051_2024',133,'4.4').
et_source_location('et_ocs_051_2024',133,pages([34])).
et_specification('et_ocs_051_2024',133,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo.').
et_provenance('c051_2024_et_00133','et_ocs_051_2024',paragraphs([133])).
et_provenance_page('c051_2024_et_00133','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00133','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00134','ET 4.5','4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil.').
clause_of('c051_2024_et_00134','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',134,'4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil.').
et_source_item('et_ocs_051_2024',134,'4.5').
et_source_location('et_ocs_051_2024',134,pages([34])).
et_specification('et_ocs_051_2024',134,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil.').
et_provenance('c051_2024_et_00134','et_ocs_051_2024',paragraphs([134])).
et_provenance_page('c051_2024_et_00134','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00134','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00135','ET 4.5.1','4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES.').
clause_of('c051_2024_et_00135','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',135,'4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES.').
et_source_item('et_ocs_051_2024',135,'4.5.1').
et_source_location('et_ocs_051_2024',135,pages([34])).
et_specification('et_ocs_051_2024',135,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES.').
et_provenance('c051_2024_et_00135','et_ocs_051_2024',paragraphs([135])).
et_provenance_page('c051_2024_et_00135','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00135','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00136','ET 4.6','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
clause_of('c051_2024_et_00136','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',136,'4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
et_source_item('et_ocs_051_2024',136,'4.6').
et_source_location('et_ocs_051_2024',136,pages([34])).
et_specification('et_ocs_051_2024',136,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
et_provenance('c051_2024_et_00136','et_ocs_051_2024',paragraphs([136])).
et_provenance_page('c051_2024_et_00136','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00136','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00137','ET 4.6.1','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
clause_of('c051_2024_et_00137','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',137,'4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
et_source_item('et_ocs_051_2024',137,'4.6.1').
et_source_location('et_ocs_051_2024',137,pages([34])).
et_specification('et_ocs_051_2024',137,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
et_provenance('c051_2024_et_00137','et_ocs_051_2024',paragraphs([137])).
et_provenance_page('c051_2024_et_00137','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00137','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00138','ET 4.7','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato.').
clause_of('c051_2024_et_00138','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',138,'4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato.').
et_source_item('et_ocs_051_2024',138,'4.7').
et_source_location('et_ocs_051_2024',138,pages([34])).
et_specification('et_ocs_051_2024',138,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato.').
et_provenance('c051_2024_et_00138','et_ocs_051_2024',paragraphs([138])).
et_provenance_page('c051_2024_et_00138','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00138','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00139','ET 4.8','4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência.').
clause_of('c051_2024_et_00139','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',139,'4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência.').
et_source_item('et_ocs_051_2024',139,'4.8').
et_source_location('et_ocs_051_2024',139,pages([34])).
et_specification('et_ocs_051_2024',139,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência.').
et_provenance('c051_2024_et_00139','et_ocs_051_2024',paragraphs([139])).
et_provenance_page('c051_2024_et_00139','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00139','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00140','ET 4.9','4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão.').
clause_of('c051_2024_et_00140','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',140,'4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão.').
et_source_item('et_ocs_051_2024',140,'4.9').
et_source_location('et_ocs_051_2024',140,pages([34])).
et_specification('et_ocs_051_2024',140,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão.').
et_provenance('c051_2024_et_00140','et_ocs_051_2024',paragraphs([140])).
et_provenance_page('c051_2024_et_00140','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00140','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00141','ET 4.10','4.10. Não será permitida a subcontratação para os serviços objeto desta contratação.').
clause_of('c051_2024_et_00141','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',141,'4.10. Não será permitida a subcontratação para os serviços objeto desta contratação.').
et_source_item('et_ocs_051_2024',141,'4.10').
et_source_location('et_ocs_051_2024',141,pages([34])).
et_specification('et_ocs_051_2024',141,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.10. Não será permitida a subcontratação para os serviços objeto desta contratação.').
et_provenance('c051_2024_et_00141','et_ocs_051_2024',paragraphs([141])).
et_provenance_page('c051_2024_et_00141','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00141','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00142','ET 4.11','4.11. A Contratada poderá se utilizar de Autoridades de Registro desde que tenham vinculação com a própria Autoridade Certificadora, ou que possuam acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI – Instituto Nacional de Tecnologia da Informação.').
clause_of('c051_2024_et_00142','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',142,'4.11. A Contratada poderá se utilizar de Autoridades de Registro desde que tenham vinculação com a própria Autoridade Certificadora, ou que possuam acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI – Instituto Nacional de Tecnologia da Informação.').
et_source_item('et_ocs_051_2024',142,'4.11').
et_source_location('et_ocs_051_2024',142,pages([34])).
et_specification('et_ocs_051_2024',142,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.11. A Contratada poderá se utilizar de Autoridades de Registro desde que tenham vinculação com a própria Autoridade Certificadora, ou que possuam acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI – Instituto Nacional de Tecnologia da Informação.').
et_provenance('c051_2024_et_00142','et_ocs_051_2024',paragraphs([142])).
et_provenance_page('c051_2024_et_00142','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_et_00142','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00143','ET 4.12','4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão de certificados de validade internacional.').
clause_of('c051_2024_et_00143','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',143,'4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão de certificados de validade internacional.').
et_source_item('et_ocs_051_2024',143,'4.12').
et_source_location('et_ocs_051_2024',143,pages([35])).
et_specification('et_ocs_051_2024',143,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão de certificados de validade internacional.').
et_provenance('c051_2024_et_00143','et_ocs_051_2024',paragraphs([143])).
et_provenance_page('c051_2024_et_00143','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00143','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00144','ET 4.13','4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES.').
clause_of('c051_2024_et_00144','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',144,'4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES.').
et_source_item('et_ocs_051_2024',144,'4.13').
et_source_location('et_ocs_051_2024',144,pages([35])).
et_specification('et_ocs_051_2024',144,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES.').
et_provenance('c051_2024_et_00144','et_ocs_051_2024',paragraphs([144])).
et_provenance_page('c051_2024_et_00144','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00144','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00145','ET 4.14','4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.3 Iniciar atendimento / suporte a instalação de 3.9.4 Até 1 dia software Terminar atendimento / suporte a instalação de 3.9.4 Até 10 dias software Substituir token Até 10 dias 3.9.6 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3').
clause_of('c051_2024_et_00145','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',145,'4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.3 Iniciar atendimento / suporte a instalação de 3.9.4 Até 1 dia software Terminar atendimento / suporte a instalação de 3.9.4 Até 10 dias software Substituir token Até 10 dias 3.9.6 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3').
et_source_item('et_ocs_051_2024',145,'4.14').
et_source_location('et_ocs_051_2024',145,pages([35])).
et_specification('et_ocs_051_2024',145,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.3 Iniciar atendimento / suporte a instalação de 3.9.4 Até 1 dia software Terminar atendimento / suporte a instalação de 3.9.4 Até 10 dias software Substituir token Até 10 dias 3.9.6 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3').
et_provenance('c051_2024_et_00145','et_ocs_051_2024',paragraphs([145])).
et_provenance_page('c051_2024_et_00145','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00145','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00146','ET 4.15','4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo à Contratada qualquer substituição que se faça necessária devido a substituição, atualização ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES.').
clause_of('c051_2024_et_00146','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',146,'4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo à Contratada qualquer substituição que se faça necessária devido a substituição, atualização ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES.').
et_source_item('et_ocs_051_2024',146,'4.15').
et_source_location('et_ocs_051_2024',146,pages([35])).
et_specification('et_ocs_051_2024',146,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo à Contratada qualquer substituição que se faça necessária devido a substituição, atualização ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES.').
et_provenance('c051_2024_et_00146','et_ocs_051_2024',paragraphs([146])).
et_provenance_page('c051_2024_et_00146','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00146','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00147','ET 4.16','4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital.').
clause_of('c051_2024_et_00147','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',147,'4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital.').
et_source_item('et_ocs_051_2024',147,'4.16').
et_source_location('et_ocs_051_2024',147,pages([35])).
et_specification('et_ocs_051_2024',147,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital.').
et_provenance('c051_2024_et_00147','et_ocs_051_2024',paragraphs([147])).
et_provenance_page('c051_2024_et_00147','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00147','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00148','ET 5','5. REQUISITOS DA PROPOSTA').
clause_of('c051_2024_et_00148','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',148,'5. REQUISITOS DA PROPOSTA').
et_source_item('et_ocs_051_2024',148,'5').
et_source_location('et_ocs_051_2024',148,pages([35])).
et_specification('et_ocs_051_2024',148,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5. REQUISITOS DA PROPOSTA').
et_provenance('c051_2024_et_00148','et_ocs_051_2024',paragraphs([148])).
et_provenance_page('c051_2024_et_00148','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00148','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00149','ET 5.1','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c051_2024_et_00149','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',149,'5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_051_2024',149,'5.1').
et_source_location('et_ocs_051_2024',149,pages([35])).
et_specification('et_ocs_051_2024',149,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_provenance('c051_2024_et_00149','et_ocs_051_2024',paragraphs([149])).
et_provenance_page('c051_2024_et_00149','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00149','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00150','ET 5.2','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c051_2024_et_00150','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',150,'5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_051_2024',150,'5.2').
et_source_location('et_ocs_051_2024',150,pages([35])).
et_specification('et_ocs_051_2024',150,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_provenance('c051_2024_et_00150','et_ocs_051_2024',paragraphs([150])).
et_provenance_page('c051_2024_et_00150','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_et_00150','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00151','ET 5.2.1','5.2.1. Descrição clara do Lote do OBJETO a que se refere.').
clause_of('c051_2024_et_00151','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',151,'5.2.1. Descrição clara do Lote do OBJETO a que se refere.').
et_source_item('et_ocs_051_2024',151,'5.2.1').
et_source_location('et_ocs_051_2024',151,pages([36])).
et_specification('et_ocs_051_2024',151,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.1. Descrição clara do Lote do OBJETO a que se refere.').
et_provenance('c051_2024_et_00151','et_ocs_051_2024',paragraphs([151])).
et_provenance_page('c051_2024_et_00151','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00151','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00152','ET 5.2.2','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c051_2024_et_00152','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',152,'5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_051_2024',152,'5.2.2').
et_source_location('et_ocs_051_2024',152,pages([36])).
et_specification('et_ocs_051_2024',152,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_provenance('c051_2024_et_00152','et_ocs_051_2024',paragraphs([152])).
et_provenance_page('c051_2024_et_00152','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00152','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00153','ET 5.2.3','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c051_2024_et_00153','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',153,'5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_051_2024',153,'5.2.3').
et_source_location('et_ocs_051_2024',153,pages([36])).
et_specification('et_ocs_051_2024',153,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_provenance('c051_2024_et_00153','et_ocs_051_2024',paragraphs([153])).
et_provenance_page('c051_2024_et_00153','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00153','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00154','ET 5.2.4','5.2.4. Data e assinatura do responsável.').
clause_of('c051_2024_et_00154','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',154,'5.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_051_2024',154,'5.2.4').
et_source_location('et_ocs_051_2024',154,pages([36])).
et_specification('et_ocs_051_2024',154,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.4. Data e assinatura do responsável.').
et_provenance('c051_2024_et_00154','et_ocs_051_2024',paragraphs([154])).
et_provenance_page('c051_2024_et_00154','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00154','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00155','ET 5.2.5','5.2.5. Prazo de validade da proposta.').
clause_of('c051_2024_et_00155','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',155,'5.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_051_2024',155,'5.2.5').
et_source_location('et_ocs_051_2024',155,pages([36])).
et_specification('et_ocs_051_2024',155,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.5. Prazo de validade da proposta.').
et_provenance('c051_2024_et_00155','et_ocs_051_2024',paragraphs([155])).
et_provenance_page('c051_2024_et_00155','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00155','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00156','ET 5.2.6','5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
clause_of('c051_2024_et_00156','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',156,'5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_source_item('et_ocs_051_2024',156,'5.2.6').
et_source_location('et_ocs_051_2024',156,pages([36])).
et_specification('et_ocs_051_2024',156,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_provenance('c051_2024_et_00156','et_ocs_051_2024',paragraphs([156])).
et_provenance_page('c051_2024_et_00156','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00156','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00157','ET 5.3','5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE.').
clause_of('c051_2024_et_00157','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',157,'5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE.').
et_source_item('et_ocs_051_2024',157,'5.3').
et_source_location('et_ocs_051_2024',157,pages([36])).
et_specification('et_ocs_051_2024',157,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE.').
et_provenance('c051_2024_et_00157','et_ocs_051_2024',paragraphs([157])).
et_provenance_page('c051_2024_et_00157','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00157','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00158','ET 5.4','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c051_2024_et_00158','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',158,'5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_051_2024',158,'5.4').
et_source_location('et_ocs_051_2024',158,pages([36])).
et_specification('et_ocs_051_2024',158,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c051_2024_et_00158','et_ocs_051_2024',paragraphs([158])).
et_provenance_page('c051_2024_et_00158','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00158','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00159','ET 5.5','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c051_2024_et_00159','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',159,'5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_051_2024',159,'5.5').
et_source_location('et_ocs_051_2024',159,pages([36])).
et_specification('et_ocs_051_2024',159,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c051_2024_et_00159','et_ocs_051_2024',paragraphs([159])).
et_provenance_page('c051_2024_et_00159','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00159','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00160','ET 5.6','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c051_2024_et_00160','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',160,'5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_051_2024',160,'5.6').
et_source_location('et_ocs_051_2024',160,pages([36])).
et_specification('et_ocs_051_2024',160,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c051_2024_et_00160','et_ocs_051_2024',paragraphs([160])).
et_provenance_page('c051_2024_et_00160','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00160','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00161','ET 5.7','5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c051_2024_et_00161','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',161,'5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_051_2024',161,'5.7').
et_source_location('et_ocs_051_2024',161,pages([36])).
et_specification('et_ocs_051_2024',161,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c051_2024_et_00161','et_ocs_051_2024',paragraphs([161])).
et_provenance_page('c051_2024_et_00161','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00161','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00162','ET 5.8','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c051_2024_et_00162','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',162,'5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_051_2024',162,'5.8').
et_source_location('et_ocs_051_2024',162,pages([36])).
et_specification('et_ocs_051_2024',162,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c051_2024_et_00162','et_ocs_051_2024',paragraphs([162])).
et_provenance_page('c051_2024_et_00162','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00162','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00163','ET 5.9','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c051_2024_et_00163','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',163,'5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_051_2024',163,'5.9').
et_source_location('et_ocs_051_2024',163,pages([36])).
et_specification('et_ocs_051_2024',163,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_provenance('c051_2024_et_00163','et_ocs_051_2024',paragraphs([163])).
et_provenance_page('c051_2024_et_00163','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00163','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00164','ET 5.10','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c051_2024_et_00164','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',164,'5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_051_2024',164,'5.10').
et_source_location('et_ocs_051_2024',164,pages([36])).
et_specification('et_ocs_051_2024',164,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_provenance('c051_2024_et_00164','et_ocs_051_2024',paragraphs([164])).
et_provenance_page('c051_2024_et_00164','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00164','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00165','ET 5.11','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
clause_of('c051_2024_et_00165','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',165,'5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_source_item('et_ocs_051_2024',165,'5.11').
et_source_location('et_ocs_051_2024',165,pages([36])).
et_specification('et_ocs_051_2024',165,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos:').
et_provenance('c051_2024_et_00165','et_ocs_051_2024',paragraphs([165])).
et_provenance_page('c051_2024_et_00165','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00165','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00166','ET 5.11.1','5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
clause_of('c051_2024_et_00166','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',166,'5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_source_item('et_ocs_051_2024',166,'5.11.1').
et_source_location('et_ocs_051_2024',166,pages([36])).
et_specification('et_ocs_051_2024',166,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital;').
et_provenance('c051_2024_et_00166','et_ocs_051_2024',paragraphs([166])).
et_provenance_page('c051_2024_et_00166','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00166','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00167','ET 5.11.2','5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital').
clause_of('c051_2024_et_00167','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',167,'5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital').
et_source_item('et_ocs_051_2024',167,'5.11.2').
et_source_location('et_ocs_051_2024',167,pages([36])).
et_specification('et_ocs_051_2024',167,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas, conforme modelo definido no Edital').
et_provenance('c051_2024_et_00167','et_ocs_051_2024',paragraphs([167])).
et_provenance_page('c051_2024_et_00167','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00167','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00168','ET 5.12','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c051_2024_et_00168','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',168,'5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_051_2024',168,'5.12').
et_source_location('et_ocs_051_2024',168,pages([36])).
et_specification('et_ocs_051_2024',168,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c051_2024_et_00168','et_ocs_051_2024',paragraphs([168])).
et_provenance_page('c051_2024_et_00168','et_ocs_051_2024',pages([36])).
et_clause_scope('c051_2024_et_00168','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00169','ET 5.13','5.13. Comprovação que está credenciada como Autoridade Certificadora no Instituto Nacional de Tecnologia da Informação – disponível em https://www.gov.br/iti/pt-br/assuntos/icp- brasil/autoridades-certificadoras.').
clause_of('c051_2024_et_00169','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',169,'5.13. Comprovação que está credenciada como Autoridade Certificadora no Instituto Nacional de Tecnologia da Informação – disponível em https://www.gov.br/iti/pt-br/assuntos/icp- brasil/autoridades-certificadoras.').
et_source_item('et_ocs_051_2024',169,'5.13').
et_source_location('et_ocs_051_2024',169,pages([37])).
et_specification('et_ocs_051_2024',169,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','5.13. Comprovação que está credenciada como Autoridade Certificadora no Instituto Nacional de Tecnologia da Informação – disponível em https://www.gov.br/iti/pt-br/assuntos/icp- brasil/autoridades-certificadoras.').
et_provenance('c051_2024_et_00169','et_ocs_051_2024',paragraphs([169])).
et_provenance_page('c051_2024_et_00169','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00169','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00170','ET 6','6. AJUSTES DE PAGAMENTO').
clause_of('c051_2024_et_00170','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',170,'6. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_051_2024',170,'6').
et_source_location('et_ocs_051_2024',170,pages([37])).
et_specification('et_ocs_051_2024',170,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','6. AJUSTES DE PAGAMENTO').
et_provenance('c051_2024_et_00170','et_ocs_051_2024',paragraphs([170])).
et_provenance_page('c051_2024_et_00170','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00170','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00171','ET 6.1','6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
clause_of('c051_2024_et_00171','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',171,'6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
et_source_item('et_ocs_051_2024',171,'6.1').
et_source_location('et_ocs_051_2024',171,pages([37])).
et_specification('et_ocs_051_2024',171,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
et_provenance('c051_2024_et_00171','et_ocs_051_2024',paragraphs([171])).
et_provenance_page('c051_2024_et_00171','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00171','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00172','ET 4.14','4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de pagamento, à aplicação das penalidades previstas no item 7.').
clause_of('c051_2024_et_00172','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',172,'4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de pagamento, à aplicação das penalidades previstas no item 7.').
et_source_item('et_ocs_051_2024',172,'4.14').
et_source_location('et_ocs_051_2024',172,pages([37])).
et_specification('et_ocs_051_2024',172,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de pagamento, à aplicação das penalidades previstas no item 7.').
et_provenance('c051_2024_et_00172','et_ocs_051_2024',paragraphs([172])).
et_provenance_page('c051_2024_et_00172','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00172','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00173','ET 6.2','6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
clause_of('c051_2024_et_00173','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',173,'6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_051_2024',173,'6.2').
et_source_location('et_ocs_051_2024',173,pages([37])).
et_specification('et_ocs_051_2024',173,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_provenance('c051_2024_et_00173','et_ocs_051_2024',paragraphs([173])).
et_provenance_page('c051_2024_et_00173','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00173','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00174','ET 6.3','6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c051_2024_et_00174','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',174,'6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_051_2024',174,'6.3').
et_source_location('et_ocs_051_2024',174,pages([37])).
et_specification('et_ocs_051_2024',174,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c051_2024_et_00174','et_ocs_051_2024',paragraphs([174])).
et_provenance_page('c051_2024_et_00174','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00174','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00175','ET 6.4','6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c051_2024_et_00175','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',175,'6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_051_2024',175,'6.4').
et_source_location('et_ocs_051_2024',175,pages([37])).
et_specification('et_ocs_051_2024',175,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c051_2024_et_00175','et_ocs_051_2024',paragraphs([175])).
et_provenance_page('c051_2024_et_00175','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00175','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00176','ET 6.5','6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c051_2024_et_00176','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',176,'6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_051_2024',176,'6.5').
et_source_location('et_ocs_051_2024',176,pages([37])).
et_specification('et_ocs_051_2024',176,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c051_2024_et_00176','et_ocs_051_2024',paragraphs([176])).
et_provenance_page('c051_2024_et_00176','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00176','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00177','ET 7','7. PENALIDADES').
clause_of('c051_2024_et_00177','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',177,'7. PENALIDADES').
et_source_item('et_ocs_051_2024',177,'7').
et_source_location('et_ocs_051_2024',177,pages([37])).
et_specification('et_ocs_051_2024',177,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7. PENALIDADES').
et_provenance('c051_2024_et_00177','et_ocs_051_2024',paragraphs([177])).
et_provenance_page('c051_2024_et_00177','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00177','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00178','ET 7.1','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c051_2024_et_00178','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',178,'7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_051_2024',178,'7.1').
et_source_location('et_ocs_051_2024',178,pages([37])).
et_specification('et_ocs_051_2024',178,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_provenance('c051_2024_et_00178','et_ocs_051_2024',paragraphs([178])).
et_provenance_page('c051_2024_et_00178','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00178','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00179','ET 7.1.1','7.1.1. Advertência;').
clause_of('c051_2024_et_00179','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',179,'7.1.1. Advertência;').
et_source_item('et_ocs_051_2024',179,'7.1.1').
et_source_location('et_ocs_051_2024',179,pages([37])).
et_specification('et_ocs_051_2024',179,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.1.1. Advertência;').
et_provenance('c051_2024_et_00179','et_ocs_051_2024',paragraphs([179])).
et_provenance_page('c051_2024_et_00179','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00179','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00180','ET 7.1.2','7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das obrigações contratuais; e').
clause_of('c051_2024_et_00180','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',180,'7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das obrigações contratuais; e').
et_source_item('et_ocs_051_2024',180,'7.1.2').
et_source_location('et_ocs_051_2024',180,pages([37])).
et_specification('et_ocs_051_2024',180,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das obrigações contratuais; e').
et_provenance('c051_2024_et_00180','et_ocs_051_2024',paragraphs([180])).
et_provenance_page('c051_2024_et_00180','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00180','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00181','ET 7.1.3','7.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c051_2024_et_00181','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',181,'7.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_051_2024',181,'7.1.3').
et_source_location('et_ocs_051_2024',181,pages([37])).
et_specification('et_ocs_051_2024',181,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_provenance('c051_2024_et_00181','et_ocs_051_2024',paragraphs([181])).
et_provenance_page('c051_2024_et_00181','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00181','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00182','ET 7.2','7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c051_2024_et_00182','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',182,'7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_051_2024',182,'7.2').
et_source_location('et_ocs_051_2024',182,pages([37])).
et_specification('et_ocs_051_2024',182,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_provenance('c051_2024_et_00182','et_ocs_051_2024',paragraphs([182])).
et_provenance_page('c051_2024_et_00182','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00182','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00183','ET 7.3','7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c051_2024_et_00183','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',183,'7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_051_2024',183,'7.3').
et_source_location('et_ocs_051_2024',183,pages([37])).
et_specification('et_ocs_051_2024',183,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c051_2024_et_00183','et_ocs_051_2024',paragraphs([183])).
et_provenance_page('c051_2024_et_00183','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00183','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00184','ET 7.4','7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c051_2024_et_00184','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',184,'7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_051_2024',184,'7.4').
et_source_location('et_ocs_051_2024',184,pages([37])).
et_specification('et_ocs_051_2024',184,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_provenance('c051_2024_et_00184','et_ocs_051_2024',paragraphs([184])).
et_provenance_page('c051_2024_et_00184','et_ocs_051_2024',pages([37])).
et_clause_scope('c051_2024_et_00184','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00185','ET 7.5','7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c051_2024_et_00185','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',185,'7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_051_2024',185,'7.5').
et_source_location('et_ocs_051_2024',185,pages([38])).
et_specification('et_ocs_051_2024',185,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_provenance('c051_2024_et_00185','et_ocs_051_2024',paragraphs([185])).
et_provenance_page('c051_2024_et_00185','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00185','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00186','ET 8','8. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c051_2024_et_00186','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',186,'8. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_051_2024',186,'8').
et_source_location('et_ocs_051_2024',186,pages([38])).
et_specification('et_ocs_051_2024',186,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','8. PRAZO DE VIGÊNCIA DO CONTRATO').
et_provenance('c051_2024_et_00186','et_ocs_051_2024',paragraphs([186])).
et_provenance_page('c051_2024_et_00186','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00186','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00187','ET 8.1','8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 ou da data de assinatura do contrato, o que ocorrer por último.').
clause_of('c051_2024_et_00187','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',187,'8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 ou da data de assinatura do contrato, o que ocorrer por último.').
et_source_item('et_ocs_051_2024',187,'8.1').
et_source_location('et_ocs_051_2024',187,pages([38])).
et_specification('et_ocs_051_2024',187,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 ou da data de assinatura do contrato, o que ocorrer por último.').
et_provenance('c051_2024_et_00187','et_ocs_051_2024',paragraphs([187])).
et_provenance_page('c051_2024_et_00187','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00187','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00188','ET 9','9. CONDIÇÕES DE PAGAMENTO').
clause_of('c051_2024_et_00188','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',188,'9. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_051_2024',188,'9').
et_source_location('et_ocs_051_2024',188,pages([38])).
et_specification('et_ocs_051_2024',188,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9. CONDIÇÕES DE PAGAMENTO').
et_provenance('c051_2024_et_00188','et_ocs_051_2024',paragraphs([188])).
et_provenance_page('c051_2024_et_00188','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00188','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00189','ET 9.1','9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
clause_of('c051_2024_et_00189','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',189,'9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
et_source_item('et_ocs_051_2024',189,'9.1').
et_source_location('et_ocs_051_2024',189,pages([38])).
et_specification('et_ocs_051_2024',189,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
et_provenance('c051_2024_et_00189','et_ocs_051_2024',paragraphs([189])).
et_provenance_page('c051_2024_et_00189','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00189','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00190','ET 9.1.1','9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
clause_of('c051_2024_et_00190','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',190,'9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
et_source_item('et_ocs_051_2024',190,'9.1.1').
et_source_location('et_ocs_051_2024',190,pages([38])).
et_specification('et_ocs_051_2024',190,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
et_provenance('c051_2024_et_00190','et_ocs_051_2024',paragraphs([190])).
et_provenance_page('c051_2024_et_00190','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00190','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00191','ET 9.1.2','9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
clause_of('c051_2024_et_00191','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',191,'9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
et_source_item('et_ocs_051_2024',191,'9.1.2').
et_source_location('et_ocs_051_2024',191,pages([38])).
et_specification('et_ocs_051_2024',191,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
et_provenance('c051_2024_et_00191','et_ocs_051_2024',paragraphs([191])).
et_provenance_page('c051_2024_et_00191','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00191','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00192','ET 9.1.3','9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
clause_of('c051_2024_et_00192','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',192,'9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
et_source_item('et_ocs_051_2024',192,'9.1.3').
et_source_location('et_ocs_051_2024',192,pages([38])).
et_specification('et_ocs_051_2024',192,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
et_provenance('c051_2024_et_00192','et_ocs_051_2024',paragraphs([192])).
et_provenance_page('c051_2024_et_00192','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00192','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00193','ET 9.2','9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
clause_of('c051_2024_et_00193','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',193,'9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
et_source_item('et_ocs_051_2024',193,'9.2').
et_source_location('et_ocs_051_2024',193,pages([38])).
et_specification('et_ocs_051_2024',193,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
et_provenance('c051_2024_et_00193','et_ocs_051_2024',paragraphs([193])).
et_provenance_page('c051_2024_et_00193','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00193','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00194','ET 9.2.1','9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
clause_of('c051_2024_et_00194','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',194,'9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
et_source_item('et_ocs_051_2024',194,'9.2.1').
et_source_location('et_ocs_051_2024',194,pages([38])).
et_specification('et_ocs_051_2024',194,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
et_provenance('c051_2024_et_00194','et_ocs_051_2024',paragraphs([194])).
et_provenance_page('c051_2024_et_00194','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00194','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00195','ET 9.2.2','9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados.').
clause_of('c051_2024_et_00195','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',195,'9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados.').
et_source_item('et_ocs_051_2024',195,'9.2.2').
et_source_location('et_ocs_051_2024',195,pages([38])).
et_specification('et_ocs_051_2024',195,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados.').
et_provenance('c051_2024_et_00195','et_ocs_051_2024',paragraphs([195])).
et_provenance_page('c051_2024_et_00195','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00195','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00196','ET 9.3','9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a Nota Fiscal/Fatura correspondente ao objeto recebido.').
clause_of('c051_2024_et_00196','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',196,'9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a Nota Fiscal/Fatura correspondente ao objeto recebido.').
et_source_item('et_ocs_051_2024',196,'9.3').
et_source_location('et_ocs_051_2024',196,pages([38])).
et_specification('et_ocs_051_2024',196,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a Nota Fiscal/Fatura correspondente ao objeto recebido.').
et_provenance('c051_2024_et_00196','et_ocs_051_2024',paragraphs([196])).
et_provenance_page('c051_2024_et_00196','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00196','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00197','ET 9.4','9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados digitais e as visitas destinadas à emissão dos certificados digitais.').
clause_of('c051_2024_et_00197','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',197,'9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados digitais e as visitas destinadas à emissão dos certificados digitais.').
et_source_item('et_ocs_051_2024',197,'9.4').
et_source_location('et_ocs_051_2024',197,pages([38])).
et_specification('et_ocs_051_2024',197,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados digitais e as visitas destinadas à emissão dos certificados digitais.').
et_provenance('c051_2024_et_00197','et_ocs_051_2024',paragraphs([197])).
et_provenance_page('c051_2024_et_00197','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00197','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00198','ET 9.5','9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às visitas realizadas.').
clause_of('c051_2024_et_00198','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',198,'9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às visitas realizadas.').
et_source_item('et_ocs_051_2024',198,'9.5').
et_source_location('et_ocs_051_2024',198,pages([38])).
et_specification('et_ocs_051_2024',198,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às visitas realizadas.').
et_provenance('c051_2024_et_00198','et_ocs_051_2024',paragraphs([198])).
et_provenance_page('c051_2024_et_00198','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00198','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00199','ET 9.6','9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
clause_of('c051_2024_et_00199','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',199,'9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_source_item('et_ocs_051_2024',199,'9.6').
et_source_location('et_ocs_051_2024',199,pages([38])).
et_specification('et_ocs_051_2024',199,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_provenance('c051_2024_et_00199','et_ocs_051_2024',paragraphs([199])).
et_provenance_page('c051_2024_et_00199','et_ocs_051_2024',pages([38])).
et_clause_scope('c051_2024_et_00199','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00200','ET 10','10. REAJUSTE').
clause_of('c051_2024_et_00200','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',200,'10. REAJUSTE').
et_source_item('et_ocs_051_2024',200,'10').
et_source_location('et_ocs_051_2024',200,pages([39])).
et_specification('et_ocs_051_2024',200,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','10. REAJUSTE').
et_provenance('c051_2024_et_00200','et_ocs_051_2024',paragraphs([200])).
et_provenance_page('c051_2024_et_00200','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00200','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00201','ET 10.1','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
clause_of('c051_2024_et_00201','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',201,'10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
et_source_item('et_ocs_051_2024',201,'10.1').
et_source_location('et_ocs_051_2024',201,pages([39])).
et_specification('et_ocs_051_2024',201,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
et_provenance('c051_2024_et_00201','et_ocs_051_2024',paragraphs([201])).
et_provenance_page('c051_2024_et_00201','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00201','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00202','ET 11','11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S)').
clause_of('c051_2024_et_00202','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',202,'11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S)').
et_source_item('et_ocs_051_2024',202,'11').
et_source_location('et_ocs_051_2024',202,pages([39])).
et_specification('et_ocs_051_2024',202,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S)').
et_provenance('c051_2024_et_00202','et_ocs_051_2024',paragraphs([202])).
et_provenance_page('c051_2024_et_00202','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00202','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00203','ET 11.1','11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
clause_of('c051_2024_et_00203','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',203,'11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_source_item('et_ocs_051_2024',203,'11.1').
et_source_location('et_ocs_051_2024',203,pages([39])).
et_specification('et_ocs_051_2024',203,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_provenance('c051_2024_et_00203','et_ocs_051_2024',paragraphs([203])).
et_provenance_page('c051_2024_et_00203','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00203','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00204','ET 11.1.1','11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of('c051_2024_et_00204','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',204,'11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_source_item('et_ocs_051_2024',204,'11.1.1').
et_source_location('et_ocs_051_2024',204,pages([39])).
et_specification('et_ocs_051_2024',204,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_provenance('c051_2024_et_00204','et_ocs_051_2024',paragraphs([204])).
et_provenance_page('c051_2024_et_00204','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00204','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00205','ET 11.1.2','11.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c051_2024_et_00205','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',205,'11.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_051_2024',205,'11.1.2').
et_source_location('et_ocs_051_2024',205,pages([39])).
et_specification('et_ocs_051_2024',205,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2. Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c051_2024_et_00205','et_ocs_051_2024',paragraphs([205])).
et_provenance_page('c051_2024_et_00205','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00205','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00206','ET 11.1.2.1','11.1.2.1. É responsabilidade do preposto:').
clause_of('c051_2024_et_00206','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',206,'11.1.2.1. É responsabilidade do preposto:').
et_source_item('et_ocs_051_2024',206,'11.1.2.1').
et_source_location('et_ocs_051_2024',206,pages([39])).
et_specification('et_ocs_051_2024',206,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1. É responsabilidade do preposto:').
et_provenance('c051_2024_et_00206','et_ocs_051_2024',paragraphs([206])).
et_provenance_page('c051_2024_et_00206','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00206','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00207','ET 11.1.2.1.1','11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados;').
clause_of('c051_2024_et_00207','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',207,'11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados;').
et_source_item('et_ocs_051_2024',207,'11.1.2.1.1').
et_source_location('et_ocs_051_2024',207,pages([39])).
et_specification('et_ocs_051_2024',207,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados;').
et_provenance('c051_2024_et_00207','et_ocs_051_2024',paragraphs([207])).
et_provenance_page('c051_2024_et_00207','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00207','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00208','ET 11.1.2.1.2','11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
clause_of('c051_2024_et_00208','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',208,'11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
et_source_item('et_ocs_051_2024',208,'11.1.2.1.2').
et_source_location('et_ocs_051_2024',208,pages([39])).
et_specification('et_ocs_051_2024',208,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
et_provenance('c051_2024_et_00208','et_ocs_051_2024',paragraphs([208])).
et_provenance_page('c051_2024_et_00208','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00208','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00209','ET 11.1.2.1.3','11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
clause_of('c051_2024_et_00209','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',209,'11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
et_source_item('et_ocs_051_2024',209,'11.1.2.1.3').
et_source_location('et_ocs_051_2024',209,pages([39])).
et_specification('et_ocs_051_2024',209,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
et_provenance('c051_2024_et_00209','et_ocs_051_2024',paragraphs([209])).
et_provenance_page('c051_2024_et_00209','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00209','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00210','ET 11.1.2.1.4','11.1.2.1.4. Informar a documentação necessária para a validação do certificado;').
clause_of('c051_2024_et_00210','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',210,'11.1.2.1.4. Informar a documentação necessária para a validação do certificado;').
et_source_item('et_ocs_051_2024',210,'11.1.2.1.4').
et_source_location('et_ocs_051_2024',210,pages([39])).
et_specification('et_ocs_051_2024',210,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.4. Informar a documentação necessária para a validação do certificado;').
et_provenance('c051_2024_et_00210','et_ocs_051_2024',paragraphs([210])).
et_provenance_page('c051_2024_et_00210','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00210','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00211','ET 11.1.2.1.5','11.1.2.1.5. Orientar na resolução de pendências da validação da documentação;').
clause_of('c051_2024_et_00211','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',211,'11.1.2.1.5. Orientar na resolução de pendências da validação da documentação;').
et_source_item('et_ocs_051_2024',211,'11.1.2.1.5').
et_source_location('et_ocs_051_2024',211,pages([39])).
et_specification('et_ocs_051_2024',211,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.5. Orientar na resolução de pendências da validação da documentação;').
et_provenance('c051_2024_et_00211','et_ocs_051_2024',paragraphs([211])).
et_provenance_page('c051_2024_et_00211','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00211','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00212','ET 11.1.2.1.6','11.1.2.1.6. Prover o agendamento solicitado pelo BNDES;').
clause_of('c051_2024_et_00212','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',212,'11.1.2.1.6. Prover o agendamento solicitado pelo BNDES;').
et_source_item('et_ocs_051_2024',212,'11.1.2.1.6').
et_source_location('et_ocs_051_2024',212,pages([39])).
et_specification('et_ocs_051_2024',212,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.6. Prover o agendamento solicitado pelo BNDES;').
et_provenance('c051_2024_et_00212','et_ocs_051_2024',paragraphs([212])).
et_provenance_page('c051_2024_et_00212','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00212','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00213','ET 11.1.2.1.7','11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas;').
clause_of('c051_2024_et_00213','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',213,'11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas;').
et_source_item('et_ocs_051_2024',213,'11.1.2.1.7').
et_source_location('et_ocs_051_2024',213,pages([39])).
et_specification('et_ocs_051_2024',213,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas;').
et_provenance('c051_2024_et_00213','et_ocs_051_2024',paragraphs([213])).
et_provenance_page('c051_2024_et_00213','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00213','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00214','ET 11.1.2.1.8','11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados;').
clause_of('c051_2024_et_00214','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',214,'11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados;').
et_source_item('et_ocs_051_2024',214,'11.1.2.1.8').
et_source_location('et_ocs_051_2024',214,pages([39])).
et_specification('et_ocs_051_2024',214,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados;').
et_provenance('c051_2024_et_00214','et_ocs_051_2024',paragraphs([214])).
et_provenance_page('c051_2024_et_00214','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00214','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00215','ET 11.1.2.1.9','11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e;').
clause_of('c051_2024_et_00215','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',215,'11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e;').
et_source_item('et_ocs_051_2024',215,'11.1.2.1.9').
et_source_location('et_ocs_051_2024',215,pages([39])).
et_specification('et_ocs_051_2024',215,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e;').
et_provenance('c051_2024_et_00215','et_ocs_051_2024',paragraphs([215])).
et_provenance_page('c051_2024_et_00215','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00215','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00216','ET 11.1.2.1.10','11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos.').
clause_of('c051_2024_et_00216','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',216,'11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos.').
et_source_item('et_ocs_051_2024',216,'11.1.2.1.10').
et_source_location('et_ocs_051_2024',216,pages([39])).
et_specification('et_ocs_051_2024',216,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos.').
et_provenance('c051_2024_et_00216','et_ocs_051_2024',paragraphs([216])).
et_provenance_page('c051_2024_et_00216','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00216','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00217','ET 11.1.3','11.1.3. A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
clause_of('c051_2024_et_00217','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',217,'11.1.3. A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
et_source_item('et_ocs_051_2024',217,'11.1.3').
et_source_location('et_ocs_051_2024',217,pages([39])).
et_specification('et_ocs_051_2024',217,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.3. A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
et_provenance('c051_2024_et_00217','et_ocs_051_2024',paragraphs([217])).
et_provenance_page('c051_2024_et_00217','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_et_00217','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00218','ET 11.1.4','11.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c051_2024_et_00218','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',218,'11.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_051_2024',218,'11.1.4').
et_source_location('et_ocs_051_2024',218,pages([40])).
et_specification('et_ocs_051_2024',218,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c051_2024_et_00218','et_ocs_051_2024',paragraphs([218])).
et_provenance_page('c051_2024_et_00218','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00218','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00219','ET 11.1.5','11.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
clause_of('c051_2024_et_00219','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',219,'11.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_051_2024',219,'11.1.5').
et_source_location('et_ocs_051_2024',219,pages([40])).
et_specification('et_ocs_051_2024',219,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.5. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus representantes legais;').
et_provenance('c051_2024_et_00219','et_ocs_051_2024',paragraphs([219])).
et_provenance_page('c051_2024_et_00219','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00219','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00220','ET 11.1.6','11.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c051_2024_et_00220','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',220,'11.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_051_2024',220,'11.1.6').
et_source_location('et_ocs_051_2024',220,pages([40])).
et_specification('et_ocs_051_2024',220,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.6. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c051_2024_et_00220','et_ocs_051_2024',paragraphs([220])).
et_provenance_page('c051_2024_et_00220','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00220','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00221','ET 11.1.7','11.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c051_2024_et_00221','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',221,'11.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_051_2024',221,'11.1.7').
et_source_location('et_ocs_051_2024',221,pages([40])).
et_specification('et_ocs_051_2024',221,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_provenance('c051_2024_et_00221','et_ocs_051_2024',paragraphs([221])).
et_provenance_page('c051_2024_et_00221','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00221','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00222','ET 11.1.8','11.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c051_2024_et_00222','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',222,'11.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_051_2024',222,'11.1.8').
et_source_location('et_ocs_051_2024',222,pages([40])).
et_specification('et_ocs_051_2024',222,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c051_2024_et_00222','et_ocs_051_2024',paragraphs([222])).
et_provenance_page('c051_2024_et_00222','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00222','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00223','ET 11.1.9','11.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
clause_of('c051_2024_et_00223','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',223,'11.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_source_item('et_ocs_051_2024',223,'11.1.9').
et_source_location('et_ocs_051_2024',223,pages([40])).
et_specification('et_ocs_051_2024',223,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','11.1.9. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_provenance('c051_2024_et_00223','et_ocs_051_2024',paragraphs([223])).
et_provenance_page('c051_2024_et_00223','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00223','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00224','ET 12','12. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c051_2024_et_00224','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',224,'12. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_051_2024',224,'12').
et_source_location('et_ocs_051_2024',224,pages([40])).
et_specification('et_ocs_051_2024',224,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12. VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c051_2024_et_00224','et_ocs_051_2024',paragraphs([224])).
et_provenance_page('c051_2024_et_00224','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00224','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00225','ET 12.1','12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais).').
clause_of('c051_2024_et_00225','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',225,'12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais).').
et_source_item('et_ocs_051_2024',225,'12.1').
et_source_location('et_ocs_051_2024',225,pages([40])).
et_specification('et_ocs_051_2024',225,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais).').
et_provenance('c051_2024_et_00225','et_ocs_051_2024',paragraphs([225])).
et_provenance_page('c051_2024_et_00225','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00225','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00226','ET 12.2','12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame:').
clause_of('c051_2024_et_00226','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',226,'12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame:').
et_source_item('et_ocs_051_2024',226,'12.2').
et_source_location('et_ocs_051_2024',226,pages([40])).
et_specification('et_ocs_051_2024',226,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame:').
et_provenance('c051_2024_et_00226','et_ocs_051_2024',paragraphs([226])).
et_provenance_page('c051_2024_et_00226','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_et_00226','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00227','ET 12.3','12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 10- Estimativa lote I Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00 Valor total global ==> R$ 55.972,40').
clause_of('c051_2024_et_00227','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',227,'12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 10- Estimativa lote I Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00 Valor total global ==> R$ 55.972,40').
et_source_item('et_ocs_051_2024',227,'12.3').
et_source_location('et_ocs_051_2024',227,pages([41])).
et_specification('et_ocs_051_2024',227,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços Tabela 10- Estimativa lote I Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00 Valor total global ==> R$ 55.972,40').
et_provenance('c051_2024_et_00227','et_ocs_051_2024',paragraphs([227])).
et_provenance_page('c051_2024_et_00227','et_ocs_051_2024',pages([41])).
et_clause_scope('c051_2024_et_00227','noncontracted_lot_i').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00228','ET 12.4','12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==>').
clause_of('c051_2024_et_00228','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',228,'12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==>').
et_source_item('et_ocs_051_2024',228,'12.4').
et_source_location('et_ocs_051_2024',228,pages([41])).
et_specification('et_ocs_051_2024',228,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==>').
et_provenance('c051_2024_et_00228','et_ocs_051_2024',paragraphs([228])).
et_provenance_page('c051_2024_et_00228','et_ocs_051_2024',pages([41])).
et_clause_scope('c051_2024_et_00228','contracted_lot_ii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00229','ET 229.782','229.782,00').
clause_of('c051_2024_et_00229','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',229,'229.782,00').
et_source_item('et_ocs_051_2024',229,'229.782').
et_source_location('et_ocs_051_2024',229,pages([41])).
et_specification('et_ocs_051_2024',229,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','229.782,00').
et_provenance('c051_2024_et_00229','et_ocs_051_2024',paragraphs([229])).
et_provenance_page('c051_2024_et_00229','et_ocs_051_2024',pages([41])).
et_clause_scope('c051_2024_et_00229','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00230','ET 12.5','12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) R$ 1 Certificado digital e-CPF (A3) Até 1.500 R$ 381.000,00 254,00 Certificado digital e-CPF em nuvem R$ 2 Até 2.500 R$ 512.375,00 (A3) 204,95 Renovação certificado digital e-CPF R$ 3 Até 750 R$ 195.472,50 (A3) 260,63 R$ 4 Visitas solicitadas Até 60 R$ 23.400,00 390,00 R$ Valor total global ==>').
clause_of('c051_2024_et_00230','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',230,'12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) R$ 1 Certificado digital e-CPF (A3) Até 1.500 R$ 381.000,00 254,00 Certificado digital e-CPF em nuvem R$ 2 Até 2.500 R$ 512.375,00 (A3) 204,95 Renovação certificado digital e-CPF R$ 3 Até 750 R$ 195.472,50 (A3) 260,63 R$ 4 Visitas solicitadas Até 60 R$ 23.400,00 390,00 R$ Valor total global ==>').
et_source_item('et_ocs_051_2024',230,'12.5').
et_source_location('et_ocs_051_2024',230,pages([41])).
et_specification('et_ocs_051_2024',230,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) R$ 1 Certificado digital e-CPF (A3) Até 1.500 R$ 381.000,00 254,00 Certificado digital e-CPF em nuvem R$ 2 Até 2.500 R$ 512.375,00 (A3) 204,95 Renovação certificado digital e-CPF R$ 3 Até 750 R$ 195.472,50 (A3) 260,63 R$ 4 Visitas solicitadas Até 60 R$ 23.400,00 390,00 R$ Valor total global ==>').
et_provenance('c051_2024_et_00230','et_ocs_051_2024',paragraphs([230])).
et_provenance_page('c051_2024_et_00230','et_ocs_051_2024',pages([41])).
et_clause_scope('c051_2024_et_00230','noncontracted_lot_iii').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00231','ET 1.112.247','1.112.247,50').
clause_of('c051_2024_et_00231','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',231,'1.112.247,50').
et_source_item('et_ocs_051_2024',231,'1.112.247').
et_source_location('et_ocs_051_2024',231,pages([41])).
et_specification('et_ocs_051_2024',231,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','1.112.247,50').
et_provenance('c051_2024_et_00231','et_ocs_051_2024',paragraphs([231])).
et_provenance_page('c051_2024_et_00231','et_ocs_051_2024',pages([41])).
et_clause_scope('c051_2024_et_00231','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00232','ET 12.6','12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) Tabela 13- Estimativa lote IV Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1) Certificado digital para 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) Certificado digital SPB – 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 R$ Valor total global ==>').
clause_of('c051_2024_et_00232','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',232,'12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) Tabela 13- Estimativa lote IV Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1) Certificado digital para 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) Certificado digital SPB – 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 R$ Valor total global ==>').
et_source_item('et_ocs_051_2024',232,'12.6').
et_source_location('et_ocs_051_2024',232,pages([42])).
et_specification('et_ocs_051_2024',232,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) Tabela 13- Estimativa lote IV Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1) Certificado digital para 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) Certificado digital SPB – 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 R$ Valor total global ==>').
et_provenance('c051_2024_et_00232','et_ocs_051_2024',paragraphs([232])).
et_provenance_page('c051_2024_et_00232','et_ocs_051_2024',pages([42])).
et_clause_scope('c051_2024_et_00232','noncontracted_lot_iv').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00233','ET 107.179','107.179,00').
clause_of('c051_2024_et_00233','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',233,'107.179,00').
et_source_item('et_ocs_051_2024',233,'107.179').
et_source_location('et_ocs_051_2024',233,pages([42])).
et_specification('et_ocs_051_2024',233,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','107.179,00').
et_provenance('c051_2024_et_00233','et_ocs_051_2024',paragraphs([233])).
et_provenance_page('c051_2024_et_00233','et_ocs_051_2024',pages([42])).
et_clause_scope('c051_2024_et_00233','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00234','ET 12.7','12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento Até 20 R$ 1.890,00 R$ 37.800,00 - CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00').
clause_of('c051_2024_et_00234','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',234,'12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento Até 20 R$ 1.890,00 R$ 37.800,00 - CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00').
et_source_item('et_ocs_051_2024',234,'12.7').
et_source_location('et_ocs_051_2024',234,pages([42])).
et_specification('et_ocs_051_2024',234,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento Até 20 R$ 1.890,00 R$ 37.800,00 - CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00').
et_provenance('c051_2024_et_00234','et_ocs_051_2024',paragraphs([234])).
et_provenance_page('c051_2024_et_00234','et_ocs_051_2024',pages([42])).
et_clause_scope('c051_2024_et_00234','noncontracted_lot_v').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00235','ET 12.8','12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 2 Até 20 R$ 1.883,00 R$ 37.660,00 (A1)').
clause_of('c051_2024_et_00235','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',235,'12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 2 Até 20 R$ 1.883,00 R$ 37.660,00 (A1)').
et_source_item('et_ocs_051_2024',235,'12.8').
et_source_location('et_ocs_051_2024',235,pages([42])).
et_specification('et_ocs_051_2024',235,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 2 Até 20 R$ 1.883,00 R$ 37.660,00 (A1)').
et_provenance('c051_2024_et_00235','et_ocs_051_2024',paragraphs([235])).
et_provenance_page('c051_2024_et_00235','et_ocs_051_2024',pages([42])).
et_clause_scope('c051_2024_et_00235','noncontracted_lot_vi').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00236','ET 12.8','3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00').
clause_of('c051_2024_et_00236','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',236,'3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00').
et_source_item('et_ocs_051_2024',236,'pagina_43').
et_source_location('et_ocs_051_2024',236,pages([43])).
et_specification('et_ocs_051_2024',236,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00').
et_provenance('c051_2024_et_00236','et_ocs_051_2024',paragraphs([236])).
et_provenance_page('c051_2024_et_00236','et_ocs_051_2024',pages([43])).
et_clause_scope('c051_2024_et_00236','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00237','ET 12.8','4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00').
clause_of('c051_2024_et_00237','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',237,'4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00').
et_source_item('et_ocs_051_2024',237,'pagina_43').
et_source_location('et_ocs_051_2024',237,pages([43])).
et_specification('et_ocs_051_2024',237,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00').
et_provenance('c051_2024_et_00237','et_ocs_051_2024',paragraphs([237])).
et_provenance_page('c051_2024_et_00237','et_ocs_051_2024',pages([43])).
et_clause_scope('c051_2024_et_00237','general').
contract_clause('contrato_ocs_051_2024','c051_2024_et_00238','ET 12.8','Valor total global ==> R$ 114.370,00').
clause_of('c051_2024_et_00238','contrato_ocs_051_2024').
et_source_paragraph('et_ocs_051_2024',238,'Valor total global ==> R$ 114.370,00').
et_source_item('et_ocs_051_2024',238,'pagina_43').
et_source_location('et_ocs_051_2024',238,pages([43])).
et_specification('et_ocs_051_2024',238,'international_ssl_certificates_for_web_servers_lot_ii','documented_item','Valor total global ==> R$ 114.370,00').
et_provenance('c051_2024_et_00238','et_ocs_051_2024',paragraphs([238])).
et_provenance_page('c051_2024_et_00238','et_ocs_051_2024',pages([43])).
et_clause_scope('c051_2024_et_00238','general').
et_document('et_ocs_051_2024','Contrato_OCS_051_2024.pdf','e8a9fd1094f2070cdb7fba2794d1f34aa6da954639939bc7d261c246a2d9605d').
et_document_for_contract('et_ocs_051_2024','contrato_ocs_051_2024').
et_document_pdf_pages('et_ocs_051_2024',[24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43]).
et_document_link('et_ocs_051_2024','contrato_ocs_051_2024','c051_2024_main_00004').
annex_document_status('contrato_ocs_051_2024',2,'contract_annex_document').
annex_source_unit('doc_ocs_051_2024',2,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 44').
annex_source_unit('doc_ocs_051_2024',2,'page_45',[45],'CertiSign Pregao Eletrénico n° 013/2023 Banco Nacional de Desenvolvimento Econémico e Social - BNDES Abertura: 02.01.2024 as 15h00min ANEXO II PROPOSTA COMERCIAL O Licitante Certisign Certificadora Digital S/A, declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregdo em referéncia, bem como todas as condigées de execug&o do objeto, propondo sua execug&o pelo valor global de R$ 77.000,00 (Setenta e sete mil reais), observado(s) 0(s) valor(es) unitario(s) cotado(s) nas(s) planilha(s) acima Declara ainda, conforme disposto no Anexo | da Instrugaéo Normativa SGD/ME n° 01/2019, baseada no Acérdao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhista, contribuigdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Certisign Certificadora Digital S/A informa que a validade da presente proposta é de 60 (sessenta) dias, a contar da data da abertura da sessdo publica. Lote 02 Item Descri¢cao Qtde. | Unid. Valor Unitario Valor Total Certificado digital internacional SSL OV | 30 Unid. | R$ 1.012,00 R$ 30.360,00 01 (Organization Validation) Wildcard (mil e doze reais) (trinta mil trezentos e sessenta reais) Certificado digital internacional SSL OV | 100 Unid. | R$ 306,00 R$ 30.600,00 02 (Organization Validation) de proposito especifico (trezentos e seis reais) | (trinta mil e seiscentos reais) SAN (subject alternative name) para Certificado 140 Unid. | R$ 46,00 R$ 6.440,00 03 digital internacional SSL OV (quarenta e seis reais) | (seis mil quatrocentos e quarenta reais) Certificado digital internacional SSL EV (Extended | 20 Unid. | R$ 480,00 R$ 9.600,00 04 Validation) de proposito especifico (quatrocentos e oitenta | (nove mil e seiscentos reais) reais) Valor Total: R$ 77.000,00 (Setenta e sete mil reais). Declaramos que nos pregos cotados estao inclusas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis. Declaramos que a proposta comercial atende a todos os prazos, requisitos e especificagdes técnicas Dados da empresa: Razao Social: Certisign Certificadora Digital S/A Este documento foi assinado digitalmente por Marcelo Cardoso Barbara Junior _ Para verificar as assinaturas va ao site https://certisign portaldeassinaturas.com.br/VerificadorAssinaturas/VerficaMwwecenmsion com br FAES-D049-D181-7DBD. a ao a ~ & 9 ® $ 3 & Ww < ra ° 2 3 ° ® N 5 ® S 3 8 2 Gy > 3 £ 2 ro £ Q 8 < S $ % Ss = G 2 5 E 8 8 Pa £ S = 3 g S — G a ° 2 5 = & ° 2 G = 5 a 2 = 3 3 & 3S 2 g S a > 2 t 5 g Fr a £ = £ ao Este documento foi assinado di Para verificar as assit').
annex_source_unit('doc_ocs_051_2024',2,'page_46',[46],'Endereço: Avenida Brigadeiro Faria Lima, 1485 - 6 º andar | torre norte ± CEP 01452-002 ± Pinheiros - São Paulo SP e-mail: editais@certisign.com.br CNPJ (MF): 01.554.285/0001-75 Inscrição Estadual: 149.714.249.119 Inscrição Municipal: 3.641.489-1 Banco Itaú Unibanco S.A. - Agência: 8738 Conta Corrente: 01641-2 Dados dos responsáveis para assinatura do contrato: Nome: Marco Americo Deneszczuk Antonio Para verificar as assinaturas vá ao site https://certisign.portaldeassinaturas.com.br/VerificadorAssinaturas/Verificador/ e utilize o código FAE5-D049-D181-7DBD. Nacionalidade: Estado Civil: RG nº: ; CPF nº: ; Domicílio: ; Cargo/Função ocupada: Diretor; Nome: John Christer Salén Nacionalidade: Estado Civil: RG nº: ; CPF nº: ; Domicílio: ; Cargo/Função ocupada: Diretor; Outras Considerações A Certisign emite somente a Nota Fiscal na versão eletrônica (NF-e), documento este que substitui as tradicionais notas fiscais impressas, conforme portaria SF nº 72/2006 da prefeitura de São Paulo e ajuste SINIEF (Sistema Nacional de Informações Econômicas e Fiscais) 07/05. O link para acesso a Nota Fiscal eletrônica de serviços (certificados digitais) é enviada pela Prefeitura de São Paulo (o email remetente é nfe-auto@prefeitura.sp.gov.br) para o endereço de e-mail cadastrado para recebimento de notas fiscais eletrônicas junto à Prefeitura. Caso não haja nenhum endereço de e-mail cadastrado, a nota fiscal de serviços eletrônica será encaminhada para o e-mail indicado no aceite de faturamento. Obs.: Caso necessite consulte, após 5 dias, sua NFe no link https://nfe.prefeitura.sp.gov.br . O link para acesso a Nota Fiscal Eletrônica de venda de mercadoria (token, smart card e leitoras) será enviado pela SEFAZ SP - Secretaria da Fazenda do Estado de São Paulo (o e-mail remetente é microsigafin@certisign.com.br) para o e-mail de cobrança cadastrado no momento do pedido (endereço de entrega da Nota Fiscal eletrônica). Este documento foi assinado digitalmente por Marcelo Cardoso Barbara Junior. Importante: Desabilite o filtro anti-spam para os endereços de e-mail acima, caso contrário a Nota Fiscal Eletrônica não será recebida. São Paulo, 02 de janeiro de 2024. ___________________________________ Certisign Certificadora Digital S/A CNPJ: 01.554.285/0001-75 Marcelo Cardoso Barbara Junior Procurador CPF: RG nº: Este documento foi assinado digitalmente por Marcelo Cardoso Barbara Junior. wwwecertisign Para verificar as assinaturas vá ao site https://certisign.portaldeassinaturas.com.br/VerificadorAssinaturas/Verificador/ com br utilize o código FAE5-D049-D181-7DBD.').
annex_document_status('contrato_ocs_051_2024',3,'contract_annex_document').
annex_source_unit('doc_ocs_051_2024',3,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Período sem Diligência da Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução penalidades. contratual. Fatos retardadores ou impeditivos Período sem da execução do Contrato próprios certificado digital e Planejamento Contratada do risco ordinário da atividade aplicação de empresarial. empresarial ou da execução. penalidades. Cumprimento pelo Risco Atinente BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade Planejamento diminuição do lucro Contratada empresarial, bem como por erro da tributário. da Contratada. Contratada na avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção serviço. cambial (hedge). Risco da Elevação dos custos operacionais Atividade para o desenvolvimento da Empresarial atividade empresarial em geral e Aumento do custo Reajuste anual de para a execução do objeto em do produto e/ou do BNDES preço. particular, tais como aumento de serviço. preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando Planejamento superior ao índice de reajuste Aumento do custo Contratada empresarial. previsto na Cláusula de Equilíbrio do produto e/ou do Econômico- Financeiro do Contrato. serviço. Ressarcimento, Geração de custos pela Contratada, trabalhistas e/ou ou retenção de Responsabilização do BNDES por previdenciários para pagamento e Riscos verbas trabalhistas e o BNDES, além de compensação Trabalhista e previdenciárias dos profissionais da eventuais Contratada com valores a Previdenciário Contratada alocados na execução honorários esta devidos, da do objeto contratual. advocatícios, multas quantia e verbas despendida pelo sucumbenciais. BNDES. 47').
annex_source_unit('doc_ocs_051_2024',3,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de Risco recolhimento indevido em valor Débito ou pagamento e Tributário menor ou maior que o necessário, crédito tributário compensação Contratada e Fiscal (não ou ainda de ausência de ou fiscal (não com valores a tributário). recolhimento, quando devido, sem tributário). esta devidos, da que haja culpa do BNDES. quantia despendida pelo BNDES. 48').
annex_document_status('contrato_ocs_051_2024',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_051_2024',4,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL CERTISIGN CERTIFICADORA DIGITAL S/A, com sede na em Avenida Brigadeiro Faria Lima nº 1.485, 6º andar da Torre Norte do Condomínio Centro Empresarial Mario Garnero, Pinheiros, CEP 01451-001 – São Paulo, SP, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 01.554.285/0001-75, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. – BNDESPAR e Agência Especial de Financiamento Industrial S.A. – FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 051/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; 49').
annex_source_unit('doc_ocs_051_2024',4,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 051/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 051/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 051/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 50').
annex_source_unit('doc_ocs_051_2024',4,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 051/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 51').
annex_source_unit('doc_ocs_051_2024',4,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 051/2024. DE ACORDO, DIEGO FERREIRA Assinado de forma digital por MARTINS:046259 DIEGO FERREIRA MARTINS:04625910692 10692 Dados: 2024.02.27 17:18:44 -03''00'' RESPONSÁVEL 52').
annex_document_status('contrato_ocs_051_2024',5,'template_only').
annex_source_unit('doc_ocs_051_2024',5,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS TERCEIRIZADOS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 051/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 53').
annex_source_unit('doc_ocs_051_2024',5,'page_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 051/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 051/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 051/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 54').
annex_source_unit('doc_ocs_051_2024',5,'page_55',[55],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 051/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 55').
annex_source_unit('doc_ocs_051_2024',5,'page_56',[56],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 051/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 56').
document_unit_parent('c051_2024_norm_0001','c051_2024_main_00004').
contract_provenance('c051_2024_norm_0001','doc_ocs_051_2024',paragraphs([4])).
contract_provenance_page('c051_2024_norm_0001','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores referente ao lote II - Certificados internacionais SSL para uso em servidores Web -, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c051_2024_norm_0001','contrato_ocs_051_2024').
contract_legal_relation('c051_2024_norm_0001','duty_to_act','c051_2024_provider','perform_contracted_service','none','general').
contract_action_target('c051_2024_norm_0001','perform_contracted_service','international_ssl_certificates_for_web_servers_lot_ii').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c051_2024_lm_0001','duty_to_act').
instance_of('c051_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0001','c051_2024_norm_0001').
legal_moment_bearer('c051_2024_lm_0001','c051_2024_provider').
legal_moment_action('c051_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c051_2024_lm_0001','none').
legal_moment_part_of_agreement('c051_2024_lm_0001','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0001','duty_to_act','c051_2024_provider','perform_contracted_service').
document_unit_parent('c051_2024_norm_0002','c051_2024_main_00117').
contract_provenance('c051_2024_norm_0002','doc_ocs_051_2024',paragraphs([117])).
contract_provenance_page('c051_2024_norm_0002','doc_ocs_051_2024',pages([17])).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, EDUARDO CARNEIRO DA CUNHA, que atualmente exerce a função de Coordenador de Serviço da ATI /DESET/GINF, ou seu substituto, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c051_2024_norm_0002','contrato_ocs_051_2024').
contract_legal_relation('c051_2024_norm_0002','right_to_action','c051_2024_customer','audit_contract_execution','none','general').
contract_action_target('c051_2024_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c051_2024_lm_0002','right_to_action').
instance_of('c051_2024_lm_0002','sc_entitlement').
legal_moment_source('c051_2024_lm_0002','c051_2024_norm_0002').
legal_moment_bearer('c051_2024_lm_0002','c051_2024_customer').
legal_moment_action('c051_2024_lm_0002','audit_contract_execution').
legal_moment_condition('c051_2024_lm_0002','none').
legal_moment_part_of_agreement('c051_2024_lm_0002','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0002','right_to_action','c051_2024_customer','audit_contract_execution').
document_unit_parent('c051_2024_norm_0003','c051_2024_main_00104').
contract_provenance('c051_2024_norm_0003','doc_ocs_051_2024',paragraphs([104])).
contract_provenance_page('c051_2024_norm_0003','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c051_2024_norm_0003','contrato_ocs_051_2024').
contract_legal_relation('c051_2024_norm_0003','duty_to_act','c051_2024_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c051_2024_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c051_2024_lm_0003','duty_to_act').
instance_of('c051_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0003','c051_2024_norm_0003').
legal_moment_bearer('c051_2024_lm_0003','c051_2024_provider').
legal_moment_action('c051_2024_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c051_2024_lm_0003','none').
legal_moment_part_of_agreement('c051_2024_lm_0003','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0003','duty_to_act','c051_2024_provider','comply_with_signed_confidentiality_term').
annex_source_unit('doc_ocs_051_2024',4,'clausula_primeira',[49],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 051/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_051_2024',4,'clausula_primeira','c051_2024_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c051_2024_norm_0004','doc_ocs_051_2024',4,'clausula_primeira',[49]).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0004','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 051/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c051_2024_norm_0004','contrato_ocs_051_2024').
annex_legal_relation('c051_2024_norm_0004','duty_to_act','c051_2024_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c051_2024_norm_0004','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c051_2024_lm_0004','duty_to_act').
instance_of('c051_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0004','c051_2024_norm_0004').
legal_moment_bearer('c051_2024_lm_0004','c051_2024_provider').
legal_moment_action('c051_2024_lm_0004','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c051_2024_lm_0004','none').
legal_moment_part_of_agreement('c051_2024_lm_0004','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0004','duty_to_act','c051_2024_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c051_2024_norm_0005','c051_2024_main_00004').
contract_provenance('c051_2024_norm_0005','doc_ocs_051_2024',paragraphs([4])).
contract_provenance_page('c051_2024_norm_0005','doc_ocs_051_2024',pages([2])).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0005','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores referente ao lote II - Certificados internacionais SSL para uso em servidores Web -, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c051_2024_norm_0005','contrato_ocs_051_2024').
contract_legal_relation('c051_2024_norm_0005','duty_to_act','c051_2024_provider','issue_international_ssl_server_certificates','none','general').
contract_action_target('c051_2024_norm_0005','issue_international_ssl_server_certificates','customer_web_server_certificates').
action_type('issue_international_ssl_server_certificates').
action_label('issue_international_ssl_server_certificates','issue international ssl server certificates').
instance_of('c051_2024_lm_0005','duty_to_act').
instance_of('c051_2024_lm_0005','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0005','c051_2024_norm_0005').
legal_moment_bearer('c051_2024_lm_0005','c051_2024_provider').
legal_moment_action('c051_2024_lm_0005','issue_international_ssl_server_certificates').
legal_moment_condition('c051_2024_lm_0005','none').
legal_moment_part_of_agreement('c051_2024_lm_0005','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0005','duty_to_act','c051_2024_provider','issue_international_ssl_server_certificates').
document_unit_parent('c051_2024_norm_0006','c051_2024_et_00029').
et_provenance('c051_2024_norm_0006','et_ocs_051_2024',paragraphs([29])).
et_provenance_page('c051_2024_norm_0006','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_norm_0006','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0006','ET 3.4.2','3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis.').
clause_of('c051_2024_norm_0006','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0006','duty_to_act','c051_2024_provider','issue_certificates_through_certification_authority','none','general').
et_action_target('c051_2024_norm_0006','issue_certificates_through_certification_authority','customer_web_server_certificates').
action_type('issue_certificates_through_certification_authority').
action_label('issue_certificates_through_certification_authority','issue certificates through certification authority').
instance_of('c051_2024_lm_0006','duty_to_act').
instance_of('c051_2024_lm_0006','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0006','c051_2024_norm_0006').
legal_moment_bearer('c051_2024_lm_0006','c051_2024_provider').
legal_moment_action('c051_2024_lm_0006','issue_certificates_through_certification_authority').
legal_moment_condition('c051_2024_lm_0006','none').
legal_moment_part_of_agreement('c051_2024_lm_0006','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0006','duty_to_act','c051_2024_provider','issue_certificates_through_certification_authority').
document_unit_parent('c051_2024_norm_0007','c051_2024_et_00037').
et_provenance('c051_2024_norm_0007','et_ocs_051_2024',paragraphs([37])).
et_provenance_page('c051_2024_norm_0007','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_norm_0007','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0007','ET 3.4.5.1','3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4').
clause_of('c051_2024_norm_0007','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0007','duty_to_act','c051_2024_provider','offer_additional_subject_alternative_names','none','general').
et_action_target('c051_2024_norm_0007','offer_additional_subject_alternative_names','customer_web_server_certificates').
action_type('offer_additional_subject_alternative_names').
action_label('offer_additional_subject_alternative_names','offer additional subject alternative names').
instance_of('c051_2024_lm_0007','duty_to_act').
instance_of('c051_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0007','c051_2024_norm_0007').
legal_moment_bearer('c051_2024_lm_0007','c051_2024_provider').
legal_moment_action('c051_2024_lm_0007','offer_additional_subject_alternative_names').
legal_moment_condition('c051_2024_lm_0007','none').
legal_moment_part_of_agreement('c051_2024_lm_0007','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0007','duty_to_act','c051_2024_provider','offer_additional_subject_alternative_names').
document_unit_parent('c051_2024_norm_0008','c051_2024_et_00040').
et_provenance('c051_2024_norm_0008','et_ocs_051_2024',paragraphs([40])).
et_provenance_page('c051_2024_norm_0008','et_ocs_051_2024',pages([27])).
et_clause_scope('c051_2024_norm_0008','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0008','ET 3.4.6.1','3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo;').
clause_of('c051_2024_norm_0008','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0008','duty_to_act','c051_2024_provider','supply_extended_validation_certificate_for_open_finance_frontend','none','general').
et_action_target('c051_2024_norm_0008','supply_extended_validation_certificate_for_open_finance_frontend','customer_open_finance_web_server').
action_type('supply_extended_validation_certificate_for_open_finance_frontend').
action_label('supply_extended_validation_certificate_for_open_finance_frontend','supply extended validation certificate for open finance frontend').
instance_of('c051_2024_lm_0008','duty_to_act').
instance_of('c051_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0008','c051_2024_norm_0008').
legal_moment_bearer('c051_2024_lm_0008','c051_2024_provider').
legal_moment_action('c051_2024_lm_0008','supply_extended_validation_certificate_for_open_finance_frontend').
legal_moment_condition('c051_2024_lm_0008','none').
legal_moment_part_of_agreement('c051_2024_lm_0008','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0008','duty_to_act','c051_2024_provider','supply_extended_validation_certificate_for_open_finance_frontend').
document_unit_parent('c051_2024_norm_0009','c051_2024_et_00144').
et_provenance('c051_2024_norm_0009','et_ocs_051_2024',paragraphs([144])).
et_provenance_page('c051_2024_norm_0009','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_norm_0009','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0009','ET 4.13','4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES.').
clause_of('c051_2024_norm_0009','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0009','duty_to_act','c051_2024_provider','issue_international_ssl_server_certificates','upon_customer_request','general').
et_action_target('c051_2024_norm_0009','issue_international_ssl_server_certificates','customer_web_server_certificates').
instance_of('c051_2024_lm_0009','duty_to_act').
instance_of('c051_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0009','c051_2024_norm_0009').
legal_moment_bearer('c051_2024_lm_0009','c051_2024_provider').
legal_moment_action('c051_2024_lm_0009','issue_international_ssl_server_certificates').
legal_moment_condition('c051_2024_lm_0009','upon_customer_request').
legal_moment_part_of_agreement('c051_2024_lm_0009','contrato_ocs_051_2024').
document_unit_parent('c051_2024_norm_0010','c051_2024_et_00137').
et_provenance('c051_2024_norm_0010','et_ocs_051_2024',paragraphs([137])).
et_provenance_page('c051_2024_norm_0010','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_norm_0010','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0010','ET 4.6.1','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
clause_of('c051_2024_norm_0010','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0010','duty_to_act','c051_2024_provider','validate_certificate_request_documents','before_certificate_issuance','general').
et_action_target('c051_2024_norm_0010','validate_certificate_request_documents','customer_certificate_request_documents').
action_type('validate_certificate_request_documents').
action_label('validate_certificate_request_documents','validate certificate request documents').
instance_of('c051_2024_lm_0010','duty_to_act').
instance_of('c051_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0010','c051_2024_norm_0010').
legal_moment_bearer('c051_2024_lm_0010','c051_2024_provider').
legal_moment_action('c051_2024_lm_0010','validate_certificate_request_documents').
legal_moment_condition('c051_2024_lm_0010','before_certificate_issuance').
legal_moment_part_of_agreement('c051_2024_lm_0010','contrato_ocs_051_2024').
document_unit_parent('c051_2024_norm_0011','c051_2024_et_00136').
et_provenance('c051_2024_norm_0011','et_ocs_051_2024',paragraphs([136])).
et_provenance_page('c051_2024_norm_0011','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_norm_0011','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0011','ET 4.6','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
clause_of('c051_2024_norm_0011','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0011','duty_to_act','c051_2024_customer','send_certificate_request_documents_to_provider','before_certificate_issuance','general').
et_action_target('c051_2024_norm_0011','send_certificate_request_documents_to_provider','customer_certificate_request_documents').
action_type('send_certificate_request_documents_to_provider').
action_label('send_certificate_request_documents_to_provider','send certificate request documents to provider').
instance_of('c051_2024_lm_0011','duty_to_act').
instance_of('c051_2024_lm_0011','sc_burden_or_lack').
legal_moment_source('c051_2024_lm_0011','c051_2024_norm_0011').
legal_moment_bearer('c051_2024_lm_0011','c051_2024_customer').
legal_moment_action('c051_2024_lm_0011','send_certificate_request_documents_to_provider').
legal_moment_condition('c051_2024_lm_0011','before_certificate_issuance').
legal_moment_part_of_agreement('c051_2024_lm_0011','contrato_ocs_051_2024').
document_unit_parent('c051_2024_norm_0012','c051_2024_et_00138').
et_provenance('c051_2024_norm_0012','et_ocs_051_2024',paragraphs([138])).
et_provenance_page('c051_2024_norm_0012','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_norm_0012','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0012','ET 4.7','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato.').
clause_of('c051_2024_norm_0012','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0012','duty_to_act','c051_2024_provider','deliver_certificate_request_and_issuance_instructions','none','general').
et_action_target('c051_2024_norm_0012','deliver_certificate_request_and_issuance_instructions','customer_certificate_request_procedures').
action_type('deliver_certificate_request_and_issuance_instructions').
action_label('deliver_certificate_request_and_issuance_instructions','deliver certificate request and issuance instructions').
instance_of('c051_2024_lm_0012','duty_to_act').
instance_of('c051_2024_lm_0012','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0012','c051_2024_norm_0012').
legal_moment_bearer('c051_2024_lm_0012','c051_2024_provider').
legal_moment_action('c051_2024_lm_0012','deliver_certificate_request_and_issuance_instructions').
legal_moment_condition('c051_2024_lm_0012','none').
legal_moment_part_of_agreement('c051_2024_lm_0012','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0012','duty_to_act','c051_2024_provider','deliver_certificate_request_and_issuance_instructions').
document_unit_parent('c051_2024_norm_0013','c051_2024_et_00131').
et_provenance('c051_2024_norm_0013','et_ocs_051_2024',paragraphs([131])).
et_provenance_page('c051_2024_norm_0013','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_norm_0013','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0013','ET 4.2','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES.').
clause_of('c051_2024_norm_0013','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0013','duty_to_act','c051_2024_provider','notify_and_reissue_or_replace_revoked_certificates','if_planned_revocation_not_caused_by_customer','general').
et_action_target('c051_2024_norm_0013','notify_and_reissue_or_replace_revoked_certificates','customer_web_server_certificates').
action_type('notify_and_reissue_or_replace_revoked_certificates').
action_label('notify_and_reissue_or_replace_revoked_certificates','notify and reissue or replace revoked certificates').
instance_of('c051_2024_lm_0013','duty_to_act').
instance_of('c051_2024_lm_0013','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0013','c051_2024_norm_0013').
legal_moment_bearer('c051_2024_lm_0013','c051_2024_provider').
legal_moment_action('c051_2024_lm_0013','notify_and_reissue_or_replace_revoked_certificates').
legal_moment_condition('c051_2024_lm_0013','if_planned_revocation_not_caused_by_customer').
legal_moment_part_of_agreement('c051_2024_lm_0013','contrato_ocs_051_2024').
document_unit_parent('c051_2024_norm_0014','c051_2024_et_00132').
et_provenance('c051_2024_norm_0014','et_ocs_051_2024',paragraphs([132])).
et_provenance_page('c051_2024_norm_0014','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_norm_0014','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0014','ET 4.3','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
clause_of('c051_2024_norm_0014','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0014','duty_to_act','c051_2024_provider','reissue_or_replace_revoked_certificates','if_unexpected_revocation_not_caused_by_customer','general').
et_action_target('c051_2024_norm_0014','reissue_or_replace_revoked_certificates','customer_web_server_certificates').
action_type('reissue_or_replace_revoked_certificates').
action_label('reissue_or_replace_revoked_certificates','reissue or replace revoked certificates').
instance_of('c051_2024_lm_0014','duty_to_act').
instance_of('c051_2024_lm_0014','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0014','c051_2024_norm_0014').
legal_moment_bearer('c051_2024_lm_0014','c051_2024_provider').
legal_moment_action('c051_2024_lm_0014','reissue_or_replace_revoked_certificates').
legal_moment_condition('c051_2024_lm_0014','if_unexpected_revocation_not_caused_by_customer').
legal_moment_part_of_agreement('c051_2024_lm_0014','contrato_ocs_051_2024').
document_unit_parent('c051_2024_norm_0015','c051_2024_et_00141').
et_provenance('c051_2024_norm_0015','et_ocs_051_2024',paragraphs([141])).
et_provenance_page('c051_2024_norm_0015','et_ocs_051_2024',pages([34])).
et_clause_scope('c051_2024_norm_0015','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0015','ET 4.10','4.10. Não será permitida a subcontratação para os serviços objeto desta contratação.').
clause_of('c051_2024_norm_0015','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0015','duty_to_omit','c051_2024_provider','subcontract_contracted_services','none','general').
et_action_target('c051_2024_norm_0015','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c051_2024_lm_0015','duty_to_omit').
instance_of('c051_2024_lm_0015','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0015','c051_2024_norm_0015').
legal_moment_bearer('c051_2024_lm_0015','c051_2024_provider').
legal_moment_action('c051_2024_lm_0015','subcontract_contracted_services').
legal_moment_condition('c051_2024_lm_0015','none').
legal_moment_part_of_agreement('c051_2024_lm_0015','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0015','duty_to_omit','c051_2024_provider','subcontract_contracted_services').
document_unit_parent('c051_2024_norm_0016','c051_2024_et_00143').
et_provenance('c051_2024_norm_0016','et_ocs_051_2024',paragraphs([143])).
et_provenance_page('c051_2024_norm_0016','et_ocs_051_2024',pages([35])).
et_clause_scope('c051_2024_norm_0016','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0016','ET 4.12','4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão de certificados de validade internacional.').
clause_of('c051_2024_norm_0016','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0016','permission_to_act','c051_2024_provider','use_international_certification_authority','none','general').
et_action_target('c051_2024_norm_0016','use_international_certification_authority','customer_web_server_certificates').
action_type('use_international_certification_authority').
action_label('use_international_certification_authority','use international certification authority').
instance_of('c051_2024_lm_0016','permission_to_act').
instance_of('c051_2024_lm_0016','hsp_entitlement').
legal_moment_source('c051_2024_lm_0016','c051_2024_norm_0016').
legal_moment_bearer('c051_2024_lm_0016','c051_2024_provider').
legal_moment_action('c051_2024_lm_0016','use_international_certification_authority').
legal_moment_condition('c051_2024_lm_0016','none').
legal_moment_part_of_agreement('c051_2024_lm_0016','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0016','permission_to_act','c051_2024_provider','use_international_certification_authority').
document_unit_parent('c051_2024_norm_0017','c051_2024_et_00215').
et_provenance('c051_2024_norm_0017','et_ocs_051_2024',paragraphs([215])).
et_provenance_page('c051_2024_norm_0017','et_ocs_051_2024',pages([39])).
et_clause_scope('c051_2024_norm_0017','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0017','ET 11.1.2.1.9','11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e;').
clause_of('c051_2024_norm_0017','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0017','duty_to_act','c051_2024_provider','liaise_with_international_certificate_authorities','none','general').
et_action_target('c051_2024_norm_0017','liaise_with_international_certificate_authorities','customer_web_server_certificates').
action_type('liaise_with_international_certificate_authorities').
action_label('liaise_with_international_certificate_authorities','liaise with international certificate authorities').
instance_of('c051_2024_lm_0017','duty_to_act').
instance_of('c051_2024_lm_0017','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0017','c051_2024_norm_0017').
legal_moment_bearer('c051_2024_lm_0017','c051_2024_provider').
legal_moment_action('c051_2024_lm_0017','liaise_with_international_certificate_authorities').
legal_moment_condition('c051_2024_lm_0017','none').
legal_moment_part_of_agreement('c051_2024_lm_0017','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0017','duty_to_act','c051_2024_provider','liaise_with_international_certificate_authorities').
document_unit_parent('c051_2024_norm_0018','c051_2024_et_00218').
et_provenance('c051_2024_norm_0018','et_ocs_051_2024',paragraphs([218])).
et_provenance_page('c051_2024_norm_0018','et_ocs_051_2024',pages([40])).
et_clause_scope('c051_2024_norm_0018','general').
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0018','ET 11.1.4','11.1.4. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c051_2024_norm_0018','contrato_ocs_051_2024').
et_legal_relation('c051_2024_norm_0018','duty_to_act','c051_2024_provider','maintain_confidentiality_of_nonpublic_information','if_information_known_due_to_contract','general').
et_action_target('c051_2024_norm_0018','maintain_confidentiality_of_nonpublic_information','customer_information').
action_type('maintain_confidentiality_of_nonpublic_information').
action_label('maintain_confidentiality_of_nonpublic_information','maintain confidentiality of nonpublic information').
instance_of('c051_2024_lm_0018','duty_to_act').
instance_of('c051_2024_lm_0018','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0018','c051_2024_norm_0018').
legal_moment_bearer('c051_2024_lm_0018','c051_2024_provider').
legal_moment_action('c051_2024_lm_0018','maintain_confidentiality_of_nonpublic_information').
legal_moment_condition('c051_2024_lm_0018','if_information_known_due_to_contract').
legal_moment_part_of_agreement('c051_2024_lm_0018','contrato_ocs_051_2024').
document_unit_parent('c051_2024_norm_0019','c051_2024_main_00134').
contract_provenance('c051_2024_norm_0019','doc_ocs_051_2024',paragraphs([134])).
contract_provenance_page('c051_2024_norm_0019','doc_ocs_051_2024',pages([19])).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0019','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c051_2024_norm_0019','contrato_ocs_051_2024').
contract_legal_relation('c051_2024_norm_0019','duty_to_omit','c051_2024_provider','subcontract_contracted_services','none','general').
contract_action_target('c051_2024_norm_0019','subcontract_contracted_services','contracted_services').
instance_of('c051_2024_lm_0019','duty_to_omit').
instance_of('c051_2024_lm_0019','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0019','c051_2024_norm_0019').
legal_moment_bearer('c051_2024_lm_0019','c051_2024_provider').
legal_moment_action('c051_2024_lm_0019','subcontract_contracted_services').
legal_moment_condition('c051_2024_lm_0019','none').
legal_moment_part_of_agreement('c051_2024_lm_0019','contrato_ocs_051_2024').
legal_relation_instance('c051_2024_norm_0019','duty_to_omit','c051_2024_provider','subcontract_contracted_services').
document_unit_parent('c051_2024_norm_0020','c051_2024_main_00102').
contract_provenance('c051_2024_norm_0020','doc_ocs_051_2024',paragraphs([102])).
contract_provenance_page('c051_2024_norm_0020','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0020','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c051_2024_norm_0020','contrato_ocs_051_2024').
contract_legal_relation('c051_2024_norm_0020','duty_to_act','c051_2024_provider','return_customer_documents_and_materials','at_contract_end','general').
contract_action_target('c051_2024_norm_0020','return_customer_documents_and_materials','customer_documents').
action_type('return_customer_documents_and_materials').
action_label('return_customer_documents_and_materials','return customer documents and materials').
instance_of('c051_2024_lm_0020','duty_to_act').
instance_of('c051_2024_lm_0020','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0020','c051_2024_norm_0020').
legal_moment_bearer('c051_2024_lm_0020','c051_2024_provider').
legal_moment_action('c051_2024_lm_0020','return_customer_documents_and_materials').
legal_moment_condition('c051_2024_lm_0020','at_contract_end').
legal_moment_part_of_agreement('c051_2024_lm_0020','contrato_ocs_051_2024').
document_unit_parent('c051_2024_norm_0021','c051_2024_main_00105').
contract_provenance('c051_2024_norm_0021','doc_ocs_051_2024',paragraphs([105])).
contract_provenance_page('c051_2024_norm_0021','doc_ocs_051_2024',pages([13])).
contract_clause('contrato_ocs_051_2024','c051_2024_norm_0021','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c051_2024_norm_0021','contrato_ocs_051_2024').
contract_legal_relation('c051_2024_norm_0021','duty_to_act','c051_2024_provider','process_personal_data_in_accordance_with_legal_parameters','if_personal_data_processing_occurs','general').
contract_action_target('c051_2024_norm_0021','process_personal_data_in_accordance_with_legal_parameters','customer_personal_data').
action_type('process_personal_data_in_accordance_with_legal_parameters').
action_label('process_personal_data_in_accordance_with_legal_parameters','process personal data in accordance with legal parameters').
instance_of('c051_2024_lm_0021','duty_to_act').
instance_of('c051_2024_lm_0021','hsp_burden_or_lack').
legal_moment_source('c051_2024_lm_0021','c051_2024_norm_0021').
legal_moment_bearer('c051_2024_lm_0021','c051_2024_provider').
legal_moment_action('c051_2024_lm_0021','process_personal_data_in_accordance_with_legal_parameters').
legal_moment_condition('c051_2024_lm_0021','if_personal_data_processing_occurs').
legal_moment_part_of_agreement('c051_2024_lm_0021','contrato_ocs_051_2024').
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem certificado digital e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_051_2024_001','doc_ocs_051_2024',47,107).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem certificado digital e aplicação de penalidades.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_051_2024_002','doc_ocs_051_2024',47,108).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem certificado digital.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_051_2024_003','doc_ocs_051_2024',47,109).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_051_2024_004','doc_ocs_051_2024',47,114).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_051_2024_005','doc_ocs_051_2024',47,115).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_006','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_051_2024_006','doc_ocs_051_2024',47,116).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_007','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('risk_051_2024_007','doc_ocs_051_2024',47,117).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_008','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_051_2024_008','doc_ocs_051_2024',47,122).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_009','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_051_2024_009','doc_ocs_051_2024',47,123).
contract_risk_allocation('contrato_ocs_051_2024','risk_051_2024_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_051_2024_010','doc_ocs_051_2024',48,101).
