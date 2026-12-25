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

% === ABox: OCS 023/2024 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_023_2024','Contrato_OCS_023_2024.pdf','f046d1ebddec8687040b76936272abc4c348e3197fd3d4e88fbe104a4dd6a17e',56).
fkm_document_for_contract('doc_ocs_023_2024','contrato_ocs_023_2024').
source_page('doc_ocs_023_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 0023/2024 CONTRATO SAP Nº 4400005767 CONTRATO DE PRESTAÇÃO DE DE A SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SOLUTI – I SOLUÇÕES EM NEGÓCIOS S INTELIGENTES S/A, NA FORMA BN P ABAIXO: CÓ O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores (lote III - certificados digitais padrão ICP- Brasil pessoa física), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta R 4 apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. :0 I ED 11 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua 4 G assinatura. 02 1 /2 /0 22 1').
source_page('doc_ocs_023_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. DE A CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de I qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os S níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. BN P Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da CÓ aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 339.350,00 (trezentos e trinta e nove mil, trezentos e cinquenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo R 4 da aplicação das penalidades cabíveis. :0 I ED Parágrafo Terceiro 11 Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. 4 G 02 Parágrafo Quarto /2 O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso 1 /0 22 2').
source_page('doc_ocs_023_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO DE A O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, I recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor S do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o BN P disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de CÓ sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como R 4 referência o período compreendido entre o primeiro e o último dia de cada mês. O último :0 documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período I ED compreendido entre o primeiro dia do último mês da prestação dos serviços e o último 11 dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, 4 G respeitado o disposto no Parágrafo anterior. 02 /2 Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento 1 fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em /0 22 3').
source_page('doc_ocs_023_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. DE A Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; I II. número SAP do Contrato; S III. número do pedido SAP, a ser informado pelo Gestor do Contrato; BN P IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; CÓ VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício R 4 fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO :0 fornecerá todos os documentos comprobatórios. I ED 11 Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por 4 G Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do 02 serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria /2 Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei 1 Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item /0 22 4').
source_page('doc_ocs_023_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. DE A Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as I normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, S especialmente no que tange à retenção de tributos, sob pena de devolução do BN P documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: CÓ I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão R 4 acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados :0 I desde o dia do vencimento até a data da efetiva liquidação. ED 11 Parágrafo Décimo Quarto 4 Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao G 02 CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. 1 /2 /0 22 5').
source_page('doc_ocs_023_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. DE A Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 02/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os I seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de S Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa BN P Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo CÓ A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e R 4 nas especificações indicadas na proposta, em virtude da redução dos preços de :0 I mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as ED 11 informações solicitadas pelo BNDES. 4 Parágrafo Quarto G 02 O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de /2 modo retroativo a partir do fato gerador, observando-se, ainda, que: 1 /0 22 6').
source_page('doc_ocs_023_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; DE A II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 I (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos S comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BN P BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CÓ CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a R 4 ausência de impedimentos exigidas quando da contratação, comprovando-as sempre :0 I que solicitado pelo BNDES; ED 11 II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; 4 G 02 III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções /2 decorrentes da execução ou de materiais empregados; 1 /0 22 7').
source_page('doc_ocs_023_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou DE A indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a I legislação aplicável; S VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, BN P sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei CÓ Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. R 4 XIII. A Contratada deverá informar o telefone direto e e-mail para comunicação com :0 o preposto em até 10 (dez) dias úteis após a assinatura do contrato. I ED 11 XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus 4 representantes legais; G 02 XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado. 1 /2 /0 22 8').
source_page('doc_ocs_023_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, DE A em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, I inclusive, a: S BN P I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou CÓ subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção R 4 (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, :0 I diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo ED 11 subcontratados, referentes a este Contrato. Parágrafo Segundo 4 G 02 O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e /2 remediação da ocorrência de fraudes e atos de corrupção. 1 /0 22 9').
source_page('doc_ocs_023_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua DE A responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, I bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser S consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao BN P Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da CÓ legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas R 4 informações; e :0 I c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora ED 11 estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as 4 orientações do BNDES para remediar a violação; G 02 IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material /2 de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 1 /0 22 10').
source_page('doc_ocs_023_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para DE A Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante I Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) S deste Contrato. BN P CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade CÓ e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, R 4 o CONTRATADO; :0 I ED 11 V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, 4 sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros G 02 fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; 1 /2 VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em /0 razão do presente contrato, devendo adotar as medidas técnicas e administrativas 22 11').
source_page('doc_ocs_023_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que DE A utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. I VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores S de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo BN P das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. CÓ IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências R 4 adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO :0 disponibilizar as informações e documentos solicitados e colaborar com qualquer I ED investigação ou auditoria que venha a ser realizada. 11 XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de 4 G informações todo e qualquer dado pessoal que tenha tido acesso em razão da 02 execução do objeto contratado, salvo quando tenha que manter a informação para o /2 cumprimento de obrigação legal. 1 /0 22 12').
source_page('doc_ocs_023_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas DE A situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. I S Parágrafo Segundo BN P Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de CÓ tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados R 4 pessoais expressamente contidos nos documentos decorrentes do procedimento de :0 licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das I ED contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 11 12.527/ 2011 (Lei de Acesso à Informação). 4 G Parágrafo Sexto 02 As partes comprometem-se a coletar o consentimento, quando necessário, conforme /2 previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, 1 para as finalidades descritas no parágrafo acima. /0 22 13').
source_page('doc_ocs_023_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: DE A I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, BRUNO AVILA GALVAO, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GEAT, ou seu substituto, a I quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos S serviços, bem como a liquidação da despesa e o atestado de cumprimento das BN P obrigações assumidas; III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; CÓ IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, R administradores ou sócios majoritários, que importem em discriminação de raça ou 4 :0 gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática I ED relacionada ao trabalho em condições análogas à escravidão, e de sentença 11 condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime 4 G 02 contra o meio ambiente. 1 /2 /0 22 14').
source_page('doc_ocs_023_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou DE A da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de I declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – S Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de BN P sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CÓ CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. R 4 :0 I CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES ED 11 Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer 4 obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO G 02 ficará sujeito às seguintes penalidades: /2 I. advertência; 1 II. multa, de acordo com o Anexo I (Termo de Referência); e /0 22 15').
source_page('doc_ocs_023_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro DE A As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo I Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a S reconsideração para a decisão de advertência, ou interpor o recurso cabível para as BN P demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro CÓ A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: R 4 :0 I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal I ED no recolhimento de quaisquer tributos; 11 II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; 4 III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos G 02 ilícitos praticados. 1 /2 /0 22 16').
source_page('doc_ocs_023_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: DE A I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). I Parágrafo Primeiro S Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que BN P for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. CÓ Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável R 4 para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste :0 I instrumento ou em seus anexos; ED 11 III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; 4 G 02 IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que /2 totalizem o mesmo prazo; 1 V. quando for decretada a falência do CONTRATADO; /0 22 17').
source_page('doc_ocs_023_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; DE A VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; I S X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da BN P Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, CÓ impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 013/2023 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais R 4 :0 I Parágrafo Segundo ED 11 A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá 4 renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer G 02 tempo. 1 /2 /0 22 18').
source_page('doc_ocs_023_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a DE A data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. I S BN P _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES CÓ _____________________________________________________________________ SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A Testemunhas: _________________________________ ________________________________ R 4 :0 I ED 11 4 G 02 1 /2 /0 22 19').
source_page('doc_ocs_023_2024',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I ± ESPECIFICAÇÕES TÉCNICAS DE A 1. OBJETO 1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses). I 1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços S Tabela 1- Lote I BN P Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30 CÓ 1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propósito específico 3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico 1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60 R 4 1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) :0 I Tabela 4- Lote IV ED 11 Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 4 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 G 02 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB ¥ Sistema de Pagamentos Brasileiro (A1) Até 20 /2 5 Visitas solicitadas Até 20 1 /0 22 20').
source_page('doc_ocs_023_2024',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento ± CMP Tabela 5- Lote V Id Descrição do certificado Quantidade DE A 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10 I 1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços S Tabela 6 - Lote VI BN P Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 CÓ 4 Visitas solicitadas Até 10 2. UNIDADES FUNCIONAIS DO BNDES 2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro ± RJ B. São Paulo DESUL ± Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 ± São Paulo - SP C. Brasília DEREG ± Departamento de Relações com o Governo R 4 Centro Empresarial Parque Cidade, Torre C, 12° andar :0 Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 ± I ED Brasília - DF 11 4 D. Recife G 02 DENOR ± Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem /2 Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 ± Recife - PE 1 /0 22 21').
source_page('doc_ocs_023_2024',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA. 3. DESCRIÇÃO DO OBJETO DE A 3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem. I S 3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão. 3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços CÓ 3.3.1. Certificado digital e-Social (A1) 3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil; 3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação do e-Social´1. 3.3.2. Certificado digital e-CNPJ (A3) 3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil; 3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). 3.3.2.3. Gestão dos tokens no BNDES 3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9. R 4 :0 I ED 11 3.3.3. Visitas solicitadas 3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, 4 G a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas 02 visitas solicitadas devem ser realizadas conforme o item 3.10. /2 1 /0 1 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf 22 22').
source_page('doc_ocs_023_2024',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.4. Lote II: Certificados internacionais SSL para uso em servidores Web 3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores; 3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que DE A seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis. 3.4.3. Certificado digital internacional SSL OV Wildcard I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado. 3.4.4. Certificado digital internacional SSL OV de propósito específico CÓ 3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br. 3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional. 3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado; 3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV 3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4 3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado; 3.4.6. Certificado digital internacional SSL EV de propósito específico R 4 3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :0 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser I ED internacional EV (extended validation), de acordo com as especificações contidas no 11 portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo; 4 3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados G 02 em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 1 2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0 5.2.-Certificados-ICP-Brasil 22 23').
source_page('doc_ocs_023_2024',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF) 3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3); DE A 3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES; I 3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits S BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados). 3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI. CÓ 3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas. 3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital; 3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais; 3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação; 3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS); 3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares; 3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens. 3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou R por videoconferência. 4 :0 I 3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a ED 11 Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em 4 G qualquer uma das unidades funcionais do BNDES listadas no item 2. 02 3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. 1 /0 22 24').
source_page('doc_ocs_023_2024',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso. 3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a DE A prestação do serviço no prazo contratado e sem custos adicionais para o BNDES. 3.5.10.Renovação de certificado digital e-CPF (A3) I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na S BN P emissão do certificado. 3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada. CÓ 3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário. 3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original. 3.5.11.Gestão dos tokens no BNDES 3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9. 3.5.12. Visitas solicitadas 3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB 3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil R 4 3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :0 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open I ED Finance Brasil3 ou documentação que vier a sucedê-lo. 11 3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil 4 G 02 /2 1 3 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0 5.2.-Certificados-ICP-Brasil 22 25').
source_page('doc_ocs_023_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo. 3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil DE A 3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo. 3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil; 3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil; 3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo. 3.6.5. Visitas solicitadas 3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. 3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP 3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil; 3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação R de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara 4 :0 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. I ED 11 4 G 4 Item 5.2.2 do endereço 02 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 5.2.-Certificados-ICP-Brasil /2 5 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# 1 5.2.-Certificados-ICP-Brasil 6 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf /0 7 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual_de_Redes_do_SFN_Ver_9.2.pdf 22 26').
source_page('doc_ocs_023_2024',27,'mu Classificagdo: Documento Ostensivo (Lei n® 13.303/2016) 3.7.3. Visitas solicitadas 3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10. 3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos 3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1) 3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil); 3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigées” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los: EGC-Censo® FGC-Contribuigées? FGC-BB"° 3.8.2. Certificado digital Cadastro Positivo (A1) 3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil; 3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”; 3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é€ parte integrante da Nuclea. 3.8.3. Certificado digital Infoconv (A1) 3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servicgo Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informagdes para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil; ® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf 9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf 10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf 27').
source_page('doc_ocs_023_2024',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. DE A 3.8.4. Visitas solicitadas 3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P 3.9. Funcionamento e garantia dos tokens para certificados A3 3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato CÓ 3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais. 3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens. 3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada. 3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES. 3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido. 3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada. 3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los. 3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas R 4 de uso de PIN sem bloquear o respectivo PIN. :0 I ED 11 3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK. 4 3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução G 02 de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2 3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização 1 do mesmo modelo de token e software homologados. /0 22 28').
source_page('doc_ocs_023_2024',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES. 3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para DE A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento. 3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P 3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. CÓ 3.10. Visitas solicitadas pelo BNDES 3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil. 3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia. 3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local). 3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar. 3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido: R 4 :0 3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. I ED 11 3.10.5.2. Segundo, por validação por videoconferência. 4 3.10.5.3. Por último, a opção da validação por visita presencial solicitada. G 02 /2 1 4. CONDIÇÕES GERAIS /0 22 29').
source_page('doc_ocs_023_2024',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação. 4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade DE A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. I S 4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC. 4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de CÓ agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo. 4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil. 4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES. 4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados; 4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados. 4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. R 4 4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :0 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do I responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do ED 11 Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. 4 G 02 4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2 4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais 1 e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0 22 30').
source_page('doc_ocs_023_2024',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 execução dos serviços, tais como a validação presencial de certificados digitais nas localidades onde não dispuser dos meios necessários, sendo vedada a subcontratação total do objeto. 4.11. A Contratada poderá se utilizar de Autoridades de Registro e/ou Autoridade DE A Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI ± Instituto Nacional de Tecnologia da Informação. 4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão I de certificados de validade internacional. S BN P 4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES. 4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: CÓ Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalação de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalação de 3.9.12 Até 10 dias software Substituir token Até 10 dias 3.9.14 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3 4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo R 4 à Contratada qualquer substituição que se faça necessária devido a substituição, atualização :0 ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES. I ED 11 4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. 4 Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que G 02 compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital. /2 1 5. REQUISITOS DA PROPOSTA /0 22 31').
source_page('doc_ocs_023_2024',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos. 5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo DE A relacionados: 5.2.1. Descrição clara do Lote do OBJETO a que se refere. 5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. I 5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P 5.2.4. Data e assinatura do responsável. 5.2.5. Prazo de validade da proposta. CÓ 5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital. 5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE. 5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos. 5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas. 5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de R Preços disponibilizada em arquivo digital no formato Excel. 4 :0 I 5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços ED 11 sem anuência do BNDES. 5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: 4 G 02 5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2 1 5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital 22 32').
source_page('doc_ocs_023_2024',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas. 5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível DE A em https://estrutura.iti.gov.br/. I S 6. AJUSTES DE PAGAMENTO BN P 6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item 4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de CÓ pagamento, à aplicação das penalidades previstas no item 7. 6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura. 6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato. 6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 7. PENALIDADES 7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades: 7.1.1. Advertência; 7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento R das obrigações contratuais; e 4 :0 I 7.1.3. Suspensão temporária de participação em licitação e impedimento de ED 11 contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 4 G 7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES 02 em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2 1 7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa. 22 33').
source_page('doc_ocs_023_2024',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. DE A 8. PRAZO DE VIGÊNCIA DO CONTRATO 8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P 9. CONDIÇÕES DE PAGAMENTO 9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado: 9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade; 9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e 9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade. 9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto: 9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e 9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados. R 4 :0 9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a I Nota Fiscal/Fatura correspondente ao objeto recebido. ED 11 9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados 4 digitais e as visitas destinadas à emissão dos certificados digitais. G 02 9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. 1 /0 22 34').
source_page('doc_ocs_023_2024',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão. 10. REAJUSTE DE A 10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P 11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) CÓ 11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada: 11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. 11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 11.1.2.1. É responsabilidade do preposto: 11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados; 11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados; 11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada; 11.1.2.1.4. Informar a documentação necessária para a validação do certificado; 11.1.2.1.5. Orientar na resolução de pendências da validação da documentação; 11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; R 4 :0 11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; I ED 11 11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados; 4 11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas G 02 no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2 11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. 1 /0 22 35').
source_page('doc_ocs_023_2024',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato. 11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas DE A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P 11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula; 11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; CÓ 11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; 12. VALOR ESTIMADO DA LICITAÇÃO 12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e R 4 :0 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). I ED 11 12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos 4 admitidos no certame: G 02 12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 1 /0 22 36').
source_page('doc_ocs_023_2024',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Tabela 10- Estimativa lote I Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) DE A 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00 I S Valor total global ==> R$ 55.972,40 BN P 12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II CÓ Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==> 229.782,00 12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) 1 Certificado digital e-CPF (A3) Até 1.500 R$ 254,00 R$ 381.000,00 R 4 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 R$ 204,95 R$ 512.375,00 :0 I 3 Renovação certificado digital e-CPF (A3) Até 750 R$ 260,63 R$ 195.472,50 ED 11 4 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00 Valor total global ==> R$ 1.112.247,50 4 G 02 12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) /2 1 /0 22 37').
source_page('doc_ocs_023_2024',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Tabela 13- Estimativa lote IV Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) DE A Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1) I Certificado digital para S 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) BN P Certificado digital SPB ¥ 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 CÓ Valor total global ==> R$ 107.179,00 12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento - Até 20 R$ 1.890,00 R$ 37.800,00 CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00 12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id R 4 Id Descrição do certificado Quantidade Valor unitário (Quantidade x :0 Valor unitário) I ED 11 Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 4 2 Até 20 R$ 1.883,00 R$ 37.660,00 G (A1) 02 3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 /2 1 4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00 /0 22 38').
source_page('doc_ocs_023_2024',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Valor total global ==> R$ 114.370,00 I DE A S BN P CÓ R 4 :0 I ED 11 4 G 02 /2 1 /0 22 39').
source_page('doc_ocs_023_2024',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 13. MATRIZ DE RISCO Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco Período sem Diligência da DE A Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução contratual. penalidades. Fatos retardadores ou impeditivos da Período sem execução do Contrato próprios do certificado digital e Planejamento Contratada I risco ordinário da atividade empresarial ou da execução. aplicação de penalidades. empresarial. S BN P Risco Atinente Cumprimento pelo BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. necessárias a regular execução contratual. CÓ Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade empresarial, Planejamento diminuição do lucro Contratada bem como por erro da Contratada na tributário. da Contratada. avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção cambial serviço. (hedge). Elevaomo dos custos operacionais Risco da para o desenvolvimento da atividade Atividade empresarial em geral e para a Aumento do custo Empresarial Reajuste anual de execuomo do objeto em particular, do produto e/ou do BNDES preço. tais como aumento de preoo de serviço. insumos, prestadores de servioo e mmo de obra. Elevaomo dos custos operacionais definidos na linha anterior, quando Planejamento superior ao tndice de reajuste Aumento do custo Contratada empresarial. previsto na Cliusula de Equiltbrio do produto e/ou do Econ{mico- Financeiro do Contrato. servioo. R 4 :0 Ressarcimento, pela I Geração de custos Contratada, ou ED trabalhistas e/ou 11 Responsabilização do BNDES por retenção de previdenciários para Riscos verbas trabalhistas e previdenciárias pagamento e o BNDES, além de Trabalhista e dos profissionais da Contratada compensação com Contratada eventuais honorários 4 Previdenciário alocados na execução do objeto valores a esta G advocatícios, multas 02 contratual. devidos, da quantia e verbas despendida pelo sucumbenciais. BNDES. /2 1 /0 22 40').
source_page('doc_ocs_023_2024',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de recolhimento indevido em valor Débito ou pagamento e Risco Tributário menor ou maior que o necessário, ou crédito tributário compensação e Fiscal (não Contratada ainda de ausência de recolhimento, ou fiscal (não com valores a tributário). DE A quando devido, sem que haja culpa tributário). esta devidos, da do BNDES. quantia despendida pelo BNDES. I 14. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS S BN P DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) CÓ Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail R 4 :0 I ED 11 4 G 02 /2 1 /0 22 41').
source_page('doc_ocs_023_2024',42,'@) BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTAS COMERCIAIS 42').
source_page('doc_ocs_023_2024',43,'so l U t I LIBERDADE DIGITAL G 50 BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES REFERENTE: Pregao Eletrénico N.°: 13-2023 Processo: Modalidade: MENOR PRECO GLOBAL Data da negociacao: 02/01/2024 as 15h Negociacao: 30165 Licitante: SOLUTI —- SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Inscrigao Estadual: 10.427.182-5 _Inserig¢éo Municipal: 247.8234 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 Fone: (62) 4000-1807 E-mail: licitacoes@soluti.com.br Banco: 001-Banco do Brasil S/A. Agéncia n° 3.311-1 Conta Corrente n° 22.500-2 Banco: Caixa Econ6mica Federal Agéncia n° 4520 OP: 003 Conta Corrente: 410-6 Banco: Bradesco Agéncia n°: 3351-0 Conta Corrente n°: 8651-7 Representante Legal: Isabella Cristina Borges de Siqueira, brasileira, casada, Assistente Administrativo, procuradora, CPF: 702.618.291-90 e RG 619256. ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZ/FILIAL): Matriz: SOLUTI— SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461 .647/0001-95 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 PROPOSTA COMERCIAL DO OBJETO: Contratacéo de servigos continuados para emissao de certificados digitais de clientes e servidores, por menor preco global e modo de disputa aberto e fechado, conforme as especificagées do Edital e anexos. LOTE 03 ane, Valor Item Descricao Quant. Unitario Valor Total 01 Certificado digital e-CPF, modelo A3, com token. 1500 R$ 110,00 R$165.000,00 02 Certificado digital e-CPF em nuvem modelo A3. 2500 R$50,00 R$125.000,00 UBIO 441 BBE Aoriristra FW ee ulice ig lu BD soutrrez soluti.com.br 43').
source_page('doc_ocs_023_2024',44,'Renovagao do certificado digital e-CPF A3. 750 R$65,00 R$48.750,00 04 Visitas 60 R$10,00 R$600,00 Valor total: Trezentos e trinta e nove mil trezentos e cinquenta reais. RS 339.350,00 > Marca da Certificado: AC SOLUTI — ICP-Brasil; > Marca/Modelo Token: Feitian, e-PASS 2003; O Licitante Soluti Solugdes em Negocios Inteligentes S.A declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condigdes de execugao do objeto, propondo sua execugao pelo valor global de R$ 339.350,00 (trezentos e trinta e nove mil trezentos e cinquenta reais), observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrugéo Normativa SGD/ME n° 01/2019, baseada no Acordao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. Declara, outrossim, que 0 valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuicdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Soluti Solugdes em Negocios Inteligentes S.A informa que a validade da presente proposta é de 60 (sessenta) dias. Dados da Autoridade competente que assinara 0 Contrato: Nome: Isabella Cristina Borges de Siqueira Cargo: Procuradora Documento de Identidade: n° 619256 CPF n° 702.618.291-90 Residente e domiciliado em: Goiania~-GO ASINSTURADOCONTRATON Preencher link com as informacoes do fiscal do contrato/financeiro e informagdes de faturamento: > https://soluti.movidesk.com/form/7655/. Link para solicitagao de entrega e envio do anexo do empenho, ordem de fornecimento ou autorizagao de compra: > https://soluti.movidesk.com/form/7653/. UBIO 441 BBE Matriz Aorinistrativa: &y. (20,17 Fy ulice i ta $2108 163.0 “YGS5 2. New Yar''s, © souti-ez Goigns GOCER vos ean soluti.com.br 44').
source_page('doc_ocs_023_2024',45,'TIBERDADE DIGITAL Goiania, 02 de janeiro de 2.024 Atenciosamente, T9.461.647/0001-95 1 SOLUTI SOLUCGES EM NEGOCIOS } INTELIGENTES LTDA Urals, 6 6 : 136 0° 797 QAFA4 L36E Sh 10D3A-@ Unatalic, Cwatixe) Biguda dquo. ek SS CER 4D) -GO Isabella Cristina Borges de Siqueira I GOIANIA-G Procuradora 09.464.647/0001-95 Fl ey ulice: dig tu Dsoutices soluti.com.br 45').
source_page('doc_ocs_023_2024',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III ± MATRIZ DE RISCOS Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco DE A Período sem Diligência da Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução contratual. penalidades. I Fatos retardadores ou impeditivos da Período sem S execução do Contrato próprios do certificado digital e Planejamento Contratada BN P risco ordinário da atividade empresarial ou da execução. aplicação de penalidades. empresarial. Cumprimento pelo Risco Atinente BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. CÓ necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade empresarial, Planejamento diminuição do lucro Contratada bem como por erro da Contratada na tributário. da Contratada. avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção cambial serviço. (hedge). Elevaomo dos custos operacionais Risco da para o desenvolvimento da atividade Atividade empresarial em geral e para a Aumento do custo Empresarial Reajuste anual de execuomo do objeto em particular, do produto e/ou do BNDES preço. tais como aumento de preoo de serviço. insumos, prestadores de servioo e mmo de obra. Elevaomo dos custos operacionais definidos na linha anterior, quando Planejamento superior ao tndice de reajuste R Aumento do custo Contratada 4 empresarial. previsto na Cliusula de Equiltbrio do produto e/ou do :0 Econ{mico- Financeiro do Contrato. servioo. I ED 11 Ressarcimento, pela Geração de custos Contratada, ou trabalhistas e/ou Responsabilização do BNDES por retenção de 4 previdenciários para G Riscos verbas trabalhistas e previdenciárias pagamento e 02 o BNDES, além de Trabalhista e dos profissionais da Contratada compensação com Contratada eventuais honorários Previdenciário alocados na execução do objeto valores a esta advocatícios, multas /2 contratual. devidos, da quantia e verbas despendida pelo sucumbenciais. 1 BNDES. /0 22 46').
source_page('doc_ocs_023_2024',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de recolhimento indevido em valor Débito ou pagamento e Risco Tributário menor ou maior que o necessário, ou crédito tributário compensação e Fiscal (não Contratada ainda de ausência de recolhimento, ou fiscal (não com valores a tributário). DE A quando devido, sem que haja culpa tributário). esta devidos, da do BNDES. quantia despendida pelo BNDES. I S BN P CÓ R 4 :0 I ED 11 4 G 02 1 /2 /0 22 47').
source_page('doc_ocs_023_2024',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DE A SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, por I S intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, BN P se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de CÓ Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 023/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA R 4 :0 I As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito ED 11 das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 4 G 02 I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter /2 acesso; 1 /0 22').
source_page('doc_ocs_023_2024',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; DE A III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; I IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e S BN P jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 023/2024. CÓ CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 023/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 023/2024, para imediata R 4 devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade :0 I ED 11 deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 4 G seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de 02 fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 1 /2 /0 22').
source_page('doc_ocs_023_2024',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único DE A O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do I Contrato OCS nº 023/2024, a observância do presente Termo, adotando todas as precauções e S BN P medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CÓ CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o R 4 consentimento específico do titular de dados pessoais, quando necessário ao :0 I cumprimento de obrigação legal ou regulatória, à execução de política pública, ao ED 11 exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. 4 G 02 a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo /2 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, 1 /0 22').
source_page('doc_ocs_023_2024',51,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas DE A na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. I S BN P CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou CÓ violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 023/2024. DE ACORDO, R 4 :0 I ED 11 Rio de Janeiro, de de 20 . 4 G 02 1 /2 RESPONSÁVEL /0 22').
source_page('doc_ocs_023_2024',52,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado DE A simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de I propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas S BN P Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CÓ CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 023/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: R VI. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter 4 :0 acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO I ED 11 SISTEMA BNDES; 4 VII. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de G 02 captações de recursos, de marketing, de clientes e respectivas informações, armazenadas /2 sob qualquer forma, inclusive informatizadas; 1 /0 22').
source_page('doc_ocs_023_2024',53,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VIII. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; DE A IX. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; X. Documentos e informações utilizados na execução dos serviços do contrato OCS nº I 023/2024. S BN P CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste CÓ Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 023/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 023/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob R 4 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa :0 I ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO ED 11 SISTEMA BNDES. 4 G Parágrafo Único 02 O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas 1 /2 do presente instrumento sejam efetivamente observadas. /0 22').
source_page('doc_ocs_023_2024',54,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua DE A ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA I O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do S BN P Contrato OCS nº 023/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados CÓ Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: c) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e d) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, R 4 :0 inclusive sobre o vazamento de dados pessoais. I ED 11 4 G 02 1 /2 /0 22').
source_page('doc_ocs_023_2024',55,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou DE A violação. CLÁUSULA OITAVA I As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação S BN P de serviços objeto do Contrato OCS nº 023/2024, e abrangem as informações presentes e futuras. CÓ DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL R 4 :0 I ED 11 4 G 02 1 /2 /0 22').
source_page('doc_ocs_023_2024',56,'Lista de Assinaturas DE A I S BN P CÓ R 4 :0 I ED 11 24 G 20 1/ /0 22 Sistema SMD / Trâmite: 125143').
source_page_extraction_method('doc_ocs_023_2024',27,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_023_2024',42,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_023_2024',43,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_023_2024',44,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_023_2024',45,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_023_2024','legal_service_agreement').
instance_of('c023_2024_provider','agent').
instance_of('c023_2024_customer','agent').
contract('contrato_ocs_023_2024').
plays_role('c023_2024_provider','hired_service_provider_role','contrato_ocs_023_2024').
plays_role('c023_2024_customer','service_customer_role','contrato_ocs_023_2024').
contract_metadata('contrato_ocs_023_2024','numero_ocs','023/2024').
contract_metadata_source('contrato_ocs_023_2024','numero_ocs','doc_ocs_023_2024',1).
contract_metadata('contrato_ocs_023_2024','numero_sap','4400005767').
contract_metadata_source('contrato_ocs_023_2024','numero_sap','doc_ocs_023_2024',1).
contract_metadata('contrato_ocs_023_2024','contratado','SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A').
contract_metadata_source('contrato_ocs_023_2024','contratado','doc_ocs_023_2024',1).
contract_metadata('contrato_ocs_023_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_023_2024','contratante','doc_ocs_023_2024',1).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00001','Preambulo','CONTRATO SAP Nº 4400005767').
clause_of('c023_2024_main_00001','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',1,'Preambulo','CONTRATO SAP Nº 4400005767').
contract_source_location('doc_ocs_023_2024',1,pages([1])).
contract_provenance('c023_2024_main_00001','doc_ocs_023_2024',paragraphs([1])).
contract_provenance_page('c023_2024_main_00001','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE').
clause_of('c023_2024_main_00002','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE').
contract_source_location('doc_ocs_023_2024',2,pages([1])).
contract_provenance('c023_2024_main_00002','doc_ocs_023_2024',paragraphs([2])).
contract_provenance_page('c023_2024_main_00002','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00003','Preambulo','DE A SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SOLUTI –').
clause_of('c023_2024_main_00003','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',3,'Preambulo','DE A SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E SOLUTI –').
contract_source_location('doc_ocs_023_2024',3,pages([1])).
contract_provenance('c023_2024_main_00003','doc_ocs_023_2024',paragraphs([3])).
contract_provenance_page('c023_2024_main_00003','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00004','Preambulo','I SOLUÇÕES EM NEGÓCIOS').
clause_of('c023_2024_main_00004','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',4,'Preambulo','I SOLUÇÕES EM NEGÓCIOS').
contract_source_location('doc_ocs_023_2024',4,pages([1])).
contract_provenance('c023_2024_main_00004','doc_ocs_023_2024',paragraphs([4])).
contract_provenance_page('c023_2024_main_00004','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00005','Preambulo','S INTELIGENTES S/A, NA FORMA BN P ABAIXO: CÓ O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c023_2024_main_00005','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',5,'Preambulo','S INTELIGENTES S/A, NA FORMA BN P ABAIXO: CÓ O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 013/2023 - BNDES, autorizado em 17/11/2023, por intermédio da IP ATI/DESET nº 012/2023, de 07/11/2023, conforme previsão orçamentária sob as rubrica n° 3101700030 e 3101700040, centro de custo nº BN00004000 - CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_023_2024',5,pages([1])).
contract_provenance('c023_2024_main_00005','doc_ocs_023_2024',paragraphs([5])).
contract_provenance_page('c023_2024_main_00005','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00006','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores (lote III - certificados digitais padrão ICP- Brasil pessoa física), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta R').
clause_of('c023_2024_main_00006','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',6,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores (lote III - certificados digitais padrão ICP- Brasil pessoa física), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta R').
contract_source_location('doc_ocs_023_2024',6,pages([1])).
contract_provenance('c023_2024_main_00006','doc_ocs_023_2024',paragraphs([6])).
contract_provenance_page('c023_2024_main_00006','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00007','CLÁUSULA PRIMEIRA – OBJETO','apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. :0 I ED').
clause_of('c023_2024_main_00007','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',7,'CLÁUSULA PRIMEIRA – OBJETO','apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. :0 I ED').
contract_source_location('doc_ocs_023_2024',7,pages([1])).
contract_provenance('c023_2024_main_00007','doc_ocs_023_2024',paragraphs([7])).
contract_provenance_page('c023_2024_main_00007','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00008','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua G').
clause_of('c023_2024_main_00008','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',8,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar da data de sua G').
contract_source_location('doc_ocs_023_2024',8,pages([1])).
contract_provenance('c023_2024_main_00008','doc_ocs_023_2024',paragraphs([8])).
contract_provenance_page('c023_2024_main_00008','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00009','CLÁUSULA SEGUNDA – VIGÊNCIA','assinatura. 1 /2 /0').
clause_of('c023_2024_main_00009','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',9,'CLÁUSULA SEGUNDA – VIGÊNCIA','assinatura. 1 /2 /0').
contract_source_location('doc_ocs_023_2024',9,pages([1])).
contract_provenance('c023_2024_main_00009','doc_ocs_023_2024',paragraphs([9])).
contract_provenance_page('c023_2024_main_00009','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c023_2024_main_00010','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_023_2024',10,pages([2])).
contract_provenance('c023_2024_main_00010','doc_ocs_023_2024',paragraphs([10])).
contract_provenance_page('c023_2024_main_00010','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00011','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','DE A').
clause_of('c023_2024_main_00011','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',11,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','DE A').
contract_source_location('doc_ocs_023_2024',11,pages([2])).
contract_provenance('c023_2024_main_00011','doc_ocs_023_2024',paragraphs([11])).
contract_provenance_page('c023_2024_main_00011','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de').
clause_of('c023_2024_main_00012','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de').
contract_source_location('doc_ocs_023_2024',12,pages([2])).
contract_provenance('c023_2024_main_00012','doc_ocs_023_2024',paragraphs([12])).
contract_provenance_page('c023_2024_main_00012','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00013','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','I qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os').
clause_of('c023_2024_main_00013','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',13,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','I qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os').
contract_source_location('doc_ocs_023_2024',13,pages([2])).
contract_provenance('c023_2024_main_00013','doc_ocs_023_2024',paragraphs([13])).
contract_provenance_page('c023_2024_main_00013','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00014','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','S níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. BN P').
clause_of('c023_2024_main_00014','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',14,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','S níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. BN P').
contract_source_location('doc_ocs_023_2024',14,pages([2])).
contract_provenance('c023_2024_main_00014','doc_ocs_023_2024',paragraphs([14])).
contract_provenance_page('c023_2024_main_00014','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00015','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da CÓ aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c023_2024_main_00015','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',15,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da CÓ aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_023_2024',15,pages([2])).
contract_provenance('c023_2024_main_00015','doc_ocs_023_2024',paragraphs([15])).
contract_provenance_page('c023_2024_main_00015','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00016','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c023_2024_main_00016','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',16,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio de membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_023_2024',16,pages([2])).
contract_provenance('c023_2024_main_00016','doc_ocs_023_2024',paragraphs([16])).
contract_provenance_page('c023_2024_main_00016','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00017','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 339.350,00 (trezentos e trinta e nove mil, trezentos e cinquenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c023_2024_main_00017','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',17,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 339.350,00 (trezentos e trinta e nove mil, trezentos e cinquenta reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_023_2024',17,pages([2])).
contract_provenance('c023_2024_main_00017','doc_ocs_023_2024',paragraphs([17])).
contract_provenance_page('c023_2024_main_00017','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00018','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c023_2024_main_00018','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',18,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_023_2024',18,pages([2])).
contract_provenance('c023_2024_main_00018','doc_ocs_023_2024',paragraphs([18])).
contract_provenance_page('c023_2024_main_00018','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00019','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo R').
clause_of('c023_2024_main_00019','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',19,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo R').
contract_source_location('doc_ocs_023_2024',19,pages([2])).
contract_provenance('c023_2024_main_00019','doc_ocs_023_2024',paragraphs([19])).
contract_provenance_page('c023_2024_main_00019','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00020','CLÁUSULA SEXTA – PREÇO','da aplicação das penalidades cabíveis. :0 I ED').
clause_of('c023_2024_main_00020','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',20,'CLÁUSULA SEXTA – PREÇO','da aplicação das penalidades cabíveis. :0 I ED').
contract_source_location('doc_ocs_023_2024',20,pages([2])).
contract_provenance('c023_2024_main_00020','doc_ocs_023_2024',paragraphs([20])).
contract_provenance_page('c023_2024_main_00020','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00021','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro').
clause_of('c023_2024_main_00021','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',21,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro').
contract_source_location('doc_ocs_023_2024',21,pages([2])).
contract_provenance('c023_2024_main_00021','doc_ocs_023_2024',paragraphs([21])).
contract_provenance_page('c023_2024_main_00021','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00022','CLÁUSULA SEXTA – PREÇO','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. G').
clause_of('c023_2024_main_00022','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',22,'CLÁUSULA SEXTA – PREÇO','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. G').
contract_source_location('doc_ocs_023_2024',22,pages([2])).
contract_provenance('c023_2024_main_00022','doc_ocs_023_2024',paragraphs([22])).
contract_provenance_page('c023_2024_main_00022','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00023','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto /2').
clause_of('c023_2024_main_00023','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',23,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto /2').
contract_source_location('doc_ocs_023_2024',23,pages([2])).
contract_provenance('c023_2024_main_00023','doc_ocs_023_2024',paragraphs([23])).
contract_provenance_page('c023_2024_main_00023','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00024','CLÁUSULA SEXTA – PREÇO','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso /0').
clause_of('c023_2024_main_00024','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',24,'CLÁUSULA SEXTA – PREÇO','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso /0').
contract_source_location('doc_ocs_023_2024',24,pages([2])).
contract_provenance('c023_2024_main_00024','doc_ocs_023_2024',paragraphs([24])).
contract_provenance_page('c023_2024_main_00024','doc_ocs_023_2024',pages([2])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00025','CLÁUSULA SEXTA – PREÇO','os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c023_2024_main_00025','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',25,'CLÁUSULA SEXTA – PREÇO','os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_023_2024',25,pages([3])).
contract_provenance('c023_2024_main_00025','doc_ocs_023_2024',paragraphs([25])).
contract_provenance_page('c023_2024_main_00025','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','DE A O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras,').
clause_of('c023_2024_main_00026','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',26,'CLÁUSULA SÉTIMA – PAGAMENTO','DE A O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras,').
contract_source_location('doc_ocs_023_2024',26,pages([3])).
contract_provenance('c023_2024_main_00026','doc_ocs_023_2024',paragraphs([26])).
contract_provenance_page('c023_2024_main_00026','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','I recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor').
clause_of('c023_2024_main_00027','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',27,'CLÁUSULA SÉTIMA – PAGAMENTO','I recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor').
contract_source_location('doc_ocs_023_2024',27,pages([3])).
contract_provenance('c023_2024_main_00027','doc_ocs_023_2024',paragraphs([27])).
contract_provenance_page('c023_2024_main_00027','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','S do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o BN P disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c023_2024_main_00028','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',28,'CLÁUSULA SÉTIMA – PAGAMENTO','S do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o BN P disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_023_2024',28,pages([3])).
contract_provenance('c023_2024_main_00028','doc_ocs_023_2024',paragraphs([28])).
contract_provenance_page('c023_2024_main_00028','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de CÓ sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c023_2024_main_00029','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',29,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de CÓ sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_023_2024',29,pages([3])).
contract_provenance('c023_2024_main_00029','doc_ocs_023_2024',paragraphs([29])).
contract_provenance_page('c023_2024_main_00029','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c023_2024_main_00030','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',30,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_023_2024',30,pages([3])).
contract_provenance('c023_2024_main_00030','doc_ocs_023_2024',paragraphs([30])).
contract_provenance_page('c023_2024_main_00030','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c023_2024_main_00031','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',31,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_023_2024',31,pages([3])).
contract_provenance('c023_2024_main_00031','doc_ocs_023_2024',paragraphs([31])).
contract_provenance_page('c023_2024_main_00031','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como R').
clause_of('c023_2024_main_00032','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',32,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como R').
contract_source_location('doc_ocs_023_2024',32,pages([3])).
contract_provenance('c023_2024_main_00032','doc_ocs_023_2024',paragraphs([32])).
contract_provenance_page('c023_2024_main_00032','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','referência o período compreendido entre o primeiro e o último dia de cada mês. O último :0').
clause_of('c023_2024_main_00033','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',33,'CLÁUSULA SÉTIMA – PAGAMENTO','referência o período compreendido entre o primeiro e o último dia de cada mês. O último :0').
contract_source_location('doc_ocs_023_2024',33,pages([3])).
contract_provenance('c023_2024_main_00033','doc_ocs_023_2024',paragraphs([33])).
contract_provenance_page('c023_2024_main_00033','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período I ED').
clause_of('c023_2024_main_00034','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',34,'CLÁUSULA SÉTIMA – PAGAMENTO','documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período I ED').
contract_source_location('doc_ocs_023_2024',34,pages([3])).
contract_provenance('c023_2024_main_00034','doc_ocs_023_2024',paragraphs([34])).
contract_provenance_page('c023_2024_main_00034','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','compreendido entre o primeiro dia do último mês da prestação dos serviços e o último').
clause_of('c023_2024_main_00035','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',35,'CLÁUSULA SÉTIMA – PAGAMENTO','compreendido entre o primeiro dia do último mês da prestação dos serviços e o último').
contract_source_location('doc_ocs_023_2024',35,pages([3])).
contract_provenance('c023_2024_main_00035','doc_ocs_023_2024',paragraphs([35])).
contract_provenance_page('c023_2024_main_00035','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, G').
clause_of('c023_2024_main_00036','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',36,'CLÁUSULA SÉTIMA – PAGAMENTO','dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, G').
contract_source_location('doc_ocs_023_2024',36,pages([3])).
contract_provenance('c023_2024_main_00036','doc_ocs_023_2024',paragraphs([36])).
contract_provenance_page('c023_2024_main_00036','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','respeitado o disposto no Parágrafo anterior. /2').
clause_of('c023_2024_main_00037','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',37,'CLÁUSULA SÉTIMA – PAGAMENTO','respeitado o disposto no Parágrafo anterior. /2').
contract_source_location('doc_ocs_023_2024',37,pages([3])).
contract_provenance('c023_2024_main_00037','doc_ocs_023_2024',paragraphs([37])).
contract_provenance_page('c023_2024_main_00037','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento').
clause_of('c023_2024_main_00038','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',38,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento').
contract_source_location('doc_ocs_023_2024',38,pages([3])).
contract_provenance('c023_2024_main_00038','doc_ocs_023_2024',paragraphs([38])).
contract_provenance_page('c023_2024_main_00038','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em /0').
clause_of('c023_2024_main_00039','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',39,'CLÁUSULA SÉTIMA – PAGAMENTO','fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em /0').
contract_source_location('doc_ocs_023_2024',39,pages([3])).
contract_provenance('c023_2024_main_00039','doc_ocs_023_2024',paragraphs([39])).
contract_provenance_page('c023_2024_main_00039','doc_ocs_023_2024',pages([3])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c023_2024_main_00040','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',40,'CLÁUSULA SÉTIMA – PAGAMENTO','sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_023_2024',40,pages([4])).
contract_provenance('c023_2024_main_00040','doc_ocs_023_2024',paragraphs([40])).
contract_provenance_page('c023_2024_main_00040','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','DE A').
clause_of('c023_2024_main_00041','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',41,'CLÁUSULA SÉTIMA – PAGAMENTO','DE A').
contract_source_location('doc_ocs_023_2024',41,pages([4])).
contract_provenance('c023_2024_main_00041','doc_ocs_023_2024',paragraphs([41])).
contract_provenance_page('c023_2024_main_00041','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c023_2024_main_00042','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_023_2024',42,pages([4])).
contract_provenance('c023_2024_main_00042','doc_ocs_023_2024',paragraphs([42])).
contract_provenance_page('c023_2024_main_00042','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c023_2024_main_00043','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',43,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_023_2024',43,pages([4])).
contract_provenance('c023_2024_main_00043','doc_ocs_023_2024',paragraphs([43])).
contract_provenance_page('c023_2024_main_00043','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','I').
clause_of('c023_2024_main_00044','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',44,'CLÁUSULA SÉTIMA – PAGAMENTO','I').
contract_source_location('doc_ocs_023_2024',44,pages([4])).
contract_provenance('c023_2024_main_00044','doc_ocs_023_2024',paragraphs([44])).
contract_provenance_page('c023_2024_main_00044','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c023_2024_main_00045','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',45,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_023_2024',45,pages([4])).
contract_provenance('c023_2024_main_00045','doc_ocs_023_2024',paragraphs([45])).
contract_provenance_page('c023_2024_main_00045','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','S').
clause_of('c023_2024_main_00046','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',46,'CLÁUSULA SÉTIMA – PAGAMENTO','S').
contract_source_location('doc_ocs_023_2024',46,pages([4])).
contract_provenance('c023_2024_main_00046','doc_ocs_023_2024',paragraphs([46])).
contract_provenance_page('c023_2024_main_00046','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato; BN P').
clause_of('c023_2024_main_00047','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',47,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato; BN P').
contract_source_location('doc_ocs_023_2024',47,pages([4])).
contract_provenance('c023_2024_main_00047','doc_ocs_023_2024',paragraphs([47])).
contract_provenance_page('c023_2024_main_00047','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c023_2024_main_00048','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',48,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_023_2024',48,pages([4])).
contract_provenance('c023_2024_main_00048','doc_ocs_023_2024',paragraphs([48])).
contract_provenance_page('c023_2024_main_00048','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c023_2024_main_00049','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',49,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_023_2024',49,pages([4])).
contract_provenance('c023_2024_main_00049','doc_ocs_023_2024',paragraphs([49])).
contract_provenance_page('c023_2024_main_00049','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto; CÓ').
clause_of('c023_2024_main_00050','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',50,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto; CÓ').
contract_source_location('doc_ocs_023_2024',50,pages([4])).
contract_provenance('c023_2024_main_00050','doc_ocs_023_2024',paragraphs([50])).
contract_provenance_page('c023_2024_main_00050','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c023_2024_main_00051','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',51,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_023_2024',51,pages([4])).
contract_provenance('c023_2024_main_00051','doc_ocs_023_2024',paragraphs([51])).
contract_provenance_page('c023_2024_main_00051','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00052','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c023_2024_main_00052','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',52,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_023_2024',52,pages([4])).
contract_provenance('c023_2024_main_00052','doc_ocs_023_2024',paragraphs([52])).
contract_provenance_page('c023_2024_main_00052','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00053','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c023_2024_main_00053','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',53,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_023_2024',53,pages([4])).
contract_provenance('c023_2024_main_00053','doc_ocs_023_2024',paragraphs([53])).
contract_provenance_page('c023_2024_main_00053','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00054','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c023_2024_main_00054','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',54,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_023_2024',54,pages([4])).
contract_provenance('c023_2024_main_00054','doc_ocs_023_2024',paragraphs([54])).
contract_provenance_page('c023_2024_main_00054','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00055','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c023_2024_main_00055','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',55,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_023_2024',55,pages([4])).
contract_provenance('c023_2024_main_00055','doc_ocs_023_2024',paragraphs([55])).
contract_provenance_page('c023_2024_main_00055','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00056','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c023_2024_main_00056','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',56,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_023_2024',56,pages([4])).
contract_provenance('c023_2024_main_00056','doc_ocs_023_2024',paragraphs([56])).
contract_provenance_page('c023_2024_main_00056','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00057','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c023_2024_main_00057','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',57,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_023_2024',57,pages([4])).
contract_provenance('c023_2024_main_00057','doc_ocs_023_2024',paragraphs([57])).
contract_provenance_page('c023_2024_main_00057','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00058','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c023_2024_main_00058','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',58,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_023_2024',58,pages([4])).
contract_provenance('c023_2024_main_00058','doc_ocs_023_2024',paragraphs([58])).
contract_provenance_page('c023_2024_main_00058','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00059','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c023_2024_main_00059','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',59,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_023_2024',59,pages([4])).
contract_provenance('c023_2024_main_00059','doc_ocs_023_2024',paragraphs([59])).
contract_provenance_page('c023_2024_main_00059','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00060','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício R').
clause_of('c023_2024_main_00060','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',60,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício R').
contract_source_location('doc_ocs_023_2024',60,pages([4])).
contract_provenance('c023_2024_main_00060','doc_ocs_023_2024',paragraphs([60])).
contract_provenance_page('c023_2024_main_00060','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00061','CLÁUSULA SÉTIMA – PAGAMENTO','fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO :0').
clause_of('c023_2024_main_00061','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',61,'CLÁUSULA SÉTIMA – PAGAMENTO','fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO :0').
contract_source_location('doc_ocs_023_2024',61,pages([4])).
contract_provenance('c023_2024_main_00061','doc_ocs_023_2024',paragraphs([61])).
contract_provenance_page('c023_2024_main_00061','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00062','CLÁUSULA SÉTIMA – PAGAMENTO','fornecerá todos os documentos comprobatórios. I ED').
clause_of('c023_2024_main_00062','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',62,'CLÁUSULA SÉTIMA – PAGAMENTO','fornecerá todos os documentos comprobatórios. I ED').
contract_source_location('doc_ocs_023_2024',62,pages([4])).
contract_provenance('c023_2024_main_00062','doc_ocs_023_2024',paragraphs([62])).
contract_provenance_page('c023_2024_main_00062','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00063','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por G').
clause_of('c023_2024_main_00063','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',63,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por G').
contract_source_location('doc_ocs_023_2024',63,pages([4])).
contract_provenance('c023_2024_main_00063','doc_ocs_023_2024',paragraphs([63])).
contract_provenance_page('c023_2024_main_00063','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00064','CLÁUSULA SÉTIMA – PAGAMENTO','Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do').
clause_of('c023_2024_main_00064','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',64,'CLÁUSULA SÉTIMA – PAGAMENTO','Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do').
contract_source_location('doc_ocs_023_2024',64,pages([4])).
contract_provenance('c023_2024_main_00064','doc_ocs_023_2024',paragraphs([64])).
contract_provenance_page('c023_2024_main_00064','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00065','CLÁUSULA SÉTIMA – PAGAMENTO','serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria /2').
clause_of('c023_2024_main_00065','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',65,'CLÁUSULA SÉTIMA – PAGAMENTO','serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria /2').
contract_source_location('doc_ocs_023_2024',65,pages([4])).
contract_provenance('c023_2024_main_00065','doc_ocs_023_2024',paragraphs([65])).
contract_provenance_page('c023_2024_main_00065','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00066','CLÁUSULA SÉTIMA – PAGAMENTO','Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei').
clause_of('c023_2024_main_00066','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',66,'CLÁUSULA SÉTIMA – PAGAMENTO','Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei').
contract_source_location('doc_ocs_023_2024',66,pages([4])).
contract_provenance('c023_2024_main_00066','doc_ocs_023_2024',paragraphs([66])).
contract_provenance_page('c023_2024_main_00066','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00067','CLÁUSULA SÉTIMA – PAGAMENTO','Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item /0').
clause_of('c023_2024_main_00067','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',67,'CLÁUSULA SÉTIMA – PAGAMENTO','Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item /0').
contract_source_location('doc_ocs_023_2024',67,pages([4])).
contract_provenance('c023_2024_main_00067','doc_ocs_023_2024',paragraphs([67])).
contract_provenance_page('c023_2024_main_00067','doc_ocs_023_2024',pages([4])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00068','CLÁUSULA SÉTIMA – PAGAMENTO','diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c023_2024_main_00068','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',68,'CLÁUSULA SÉTIMA – PAGAMENTO','diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_023_2024',68,pages([5])).
contract_provenance('c023_2024_main_00068','doc_ocs_023_2024',paragraphs([68])).
contract_provenance_page('c023_2024_main_00068','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00069','CLÁUSULA SÉTIMA – PAGAMENTO','DE A').
clause_of('c023_2024_main_00069','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',69,'CLÁUSULA SÉTIMA – PAGAMENTO','DE A').
contract_source_location('doc_ocs_023_2024',69,pages([5])).
contract_provenance('c023_2024_main_00069','doc_ocs_023_2024',paragraphs([69])).
contract_provenance_page('c023_2024_main_00069','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00070','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as').
clause_of('c023_2024_main_00070','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',70,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as').
contract_source_location('doc_ocs_023_2024',70,pages([5])).
contract_provenance('c023_2024_main_00070','doc_ocs_023_2024',paragraphs([70])).
contract_provenance_page('c023_2024_main_00070','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00071','CLÁUSULA SÉTIMA – PAGAMENTO','I normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil,').
clause_of('c023_2024_main_00071','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',71,'CLÁUSULA SÉTIMA – PAGAMENTO','I normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil,').
contract_source_location('doc_ocs_023_2024',71,pages([5])).
contract_provenance('c023_2024_main_00071','doc_ocs_023_2024',paragraphs([71])).
contract_provenance_page('c023_2024_main_00071','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00072','CLÁUSULA SÉTIMA – PAGAMENTO','S especialmente no que tange à retenção de tributos, sob pena de devolução do BN P documento e interrupção do prazo para pagamento.').
clause_of('c023_2024_main_00072','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',72,'CLÁUSULA SÉTIMA – PAGAMENTO','S especialmente no que tange à retenção de tributos, sob pena de devolução do BN P documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_023_2024',72,pages([5])).
contract_provenance('c023_2024_main_00072','doc_ocs_023_2024',paragraphs([72])).
contract_provenance_page('c023_2024_main_00072','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00073','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: CÓ').
clause_of('c023_2024_main_00073','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',73,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: CÓ').
contract_source_location('doc_ocs_023_2024',73,pages([5])).
contract_provenance('c023_2024_main_00073','doc_ocs_023_2024',paragraphs([73])).
contract_provenance_page('c023_2024_main_00073','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00074','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c023_2024_main_00074','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',74,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_023_2024',74,pages([5])).
contract_provenance('c023_2024_main_00074','doc_ocs_023_2024',paragraphs([74])).
contract_provenance_page('c023_2024_main_00074','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00075','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c023_2024_main_00075','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',75,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_023_2024',75,pages([5])).
contract_provenance('c023_2024_main_00075','doc_ocs_023_2024',paragraphs([75])).
contract_provenance_page('c023_2024_main_00075','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00076','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c023_2024_main_00076','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',76,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_023_2024',76,pages([5])).
contract_provenance('c023_2024_main_00076','doc_ocs_023_2024',paragraphs([76])).
contract_provenance_page('c023_2024_main_00076','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00077','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c023_2024_main_00077','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',77,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_023_2024',77,pages([5])).
contract_provenance('c023_2024_main_00077','doc_ocs_023_2024',paragraphs([77])).
contract_provenance_page('c023_2024_main_00077','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00078','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c023_2024_main_00078','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',78,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_023_2024',78,pages([5])).
contract_provenance('c023_2024_main_00078','doc_ocs_023_2024',paragraphs([78])).
contract_provenance_page('c023_2024_main_00078','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00079','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c023_2024_main_00079','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',79,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_023_2024',79,pages([5])).
contract_provenance('c023_2024_main_00079','doc_ocs_023_2024',paragraphs([79])).
contract_provenance_page('c023_2024_main_00079','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00080','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão R').
clause_of('c023_2024_main_00080','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',80,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão R').
contract_source_location('doc_ocs_023_2024',80,pages([5])).
contract_provenance('c023_2024_main_00080','doc_ocs_023_2024',paragraphs([80])).
contract_provenance_page('c023_2024_main_00080','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00081','CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados :0 I').
clause_of('c023_2024_main_00081','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',81,'CLÁUSULA SÉTIMA – PAGAMENTO','acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados :0 I').
contract_source_location('doc_ocs_023_2024',81,pages([5])).
contract_provenance('c023_2024_main_00081','doc_ocs_023_2024',paragraphs([81])).
contract_provenance_page('c023_2024_main_00081','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00082','CLÁUSULA SÉTIMA – PAGAMENTO','desde o dia do vencimento até a data da efetiva liquidação. ED').
clause_of('c023_2024_main_00082','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',82,'CLÁUSULA SÉTIMA – PAGAMENTO','desde o dia do vencimento até a data da efetiva liquidação. ED').
contract_source_location('doc_ocs_023_2024',82,pages([5])).
contract_provenance('c023_2024_main_00082','doc_ocs_023_2024',paragraphs([82])).
contract_provenance_page('c023_2024_main_00082','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00083','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto').
clause_of('c023_2024_main_00083','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',83,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Quarto').
contract_source_location('doc_ocs_023_2024',83,pages([5])).
contract_provenance('c023_2024_main_00083','doc_ocs_023_2024',paragraphs([83])).
contract_provenance_page('c023_2024_main_00083','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00084','CLÁUSULA SÉTIMA – PAGAMENTO','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao G').
clause_of('c023_2024_main_00084','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',84,'CLÁUSULA SÉTIMA – PAGAMENTO','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao G').
contract_source_location('doc_ocs_023_2024',84,pages([5])).
contract_provenance('c023_2024_main_00084','doc_ocs_023_2024',paragraphs([84])).
contract_provenance_page('c023_2024_main_00084','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00085','CLÁUSULA SÉTIMA – PAGAMENTO','CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. 1 /2 /0').
clause_of('c023_2024_main_00085','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',85,'CLÁUSULA SÉTIMA – PAGAMENTO','CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. 1 /2 /0').
contract_source_location('doc_ocs_023_2024',85,pages([5])).
contract_provenance('c023_2024_main_00085','doc_ocs_023_2024',paragraphs([85])).
contract_provenance_page('c023_2024_main_00085','doc_ocs_023_2024',pages([5])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00086','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c023_2024_main_00086','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',86,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_023_2024',86,pages([6])).
contract_provenance('c023_2024_main_00086','doc_ocs_023_2024',paragraphs([86])).
contract_provenance_page('c023_2024_main_00086','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00087','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','DE A').
clause_of('c023_2024_main_00087','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',87,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','DE A').
contract_source_location('doc_ocs_023_2024',87,pages([6])).
contract_provenance('c023_2024_main_00087','doc_ocs_023_2024',paragraphs([87])).
contract_provenance_page('c023_2024_main_00087','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00088','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 02/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os').
clause_of('c023_2024_main_00088','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',88,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 02/01/2024, data de apresentação da proposta (Anexo II deste Contrato), e os').
contract_source_location('doc_ocs_023_2024',88,pages([6])).
contract_provenance('c023_2024_main_00088','doc_ocs_023_2024',paragraphs([88])).
contract_provenance_page('c023_2024_main_00088','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00089','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de').
clause_of('c023_2024_main_00089','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',89,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de').
contract_source_location('doc_ocs_023_2024',89,pages([6])).
contract_provenance('c023_2024_main_00089','doc_ocs_023_2024',paragraphs([89])).
contract_provenance_page('c023_2024_main_00089','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00090','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','S Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa BN P Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c023_2024_main_00090','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',90,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','S Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa BN P Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_023_2024',90,pages([6])).
contract_provenance('c023_2024_main_00090','doc_ocs_023_2024',paragraphs([90])).
contract_provenance_page('c023_2024_main_00090','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00091','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo CÓ A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c023_2024_main_00091','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',91,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo CÓ A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_023_2024',91,pages([6])).
contract_provenance('c023_2024_main_00091','doc_ocs_023_2024',paragraphs([91])).
contract_provenance_page('c023_2024_main_00091','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00092','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c023_2024_main_00092','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',92,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_023_2024',92,pages([6])).
contract_provenance('c023_2024_main_00092','doc_ocs_023_2024',paragraphs([92])).
contract_provenance_page('c023_2024_main_00092','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00093','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c023_2024_main_00093','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',93,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_023_2024',93,pages([6])).
contract_provenance('c023_2024_main_00093','doc_ocs_023_2024',paragraphs([93])).
contract_provenance_page('c023_2024_main_00093','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00094','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c023_2024_main_00094','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',94,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_023_2024',94,pages([6])).
contract_provenance('c023_2024_main_00094','doc_ocs_023_2024',paragraphs([94])).
contract_provenance_page('c023_2024_main_00094','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00095','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e R').
clause_of('c023_2024_main_00095','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',95,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e R').
contract_source_location('doc_ocs_023_2024',95,pages([6])).
contract_provenance('c023_2024_main_00095','doc_ocs_023_2024',paragraphs([95])).
contract_provenance_page('c023_2024_main_00095','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00096','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','nas especificações indicadas na proposta, em virtude da redução dos preços de :0 I').
clause_of('c023_2024_main_00096','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',96,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','nas especificações indicadas na proposta, em virtude da redução dos preços de :0 I').
contract_source_location('doc_ocs_023_2024',96,pages([6])).
contract_provenance('c023_2024_main_00096','doc_ocs_023_2024',paragraphs([96])).
contract_provenance_page('c023_2024_main_00096','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00097','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as ED').
clause_of('c023_2024_main_00097','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',97,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as ED').
contract_source_location('doc_ocs_023_2024',97,pages([6])).
contract_provenance('c023_2024_main_00097','doc_ocs_023_2024',paragraphs([97])).
contract_provenance_page('c023_2024_main_00097','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00098','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','informações solicitadas pelo BNDES.').
clause_of('c023_2024_main_00098','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',98,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_023_2024',98,pages([6])).
contract_provenance('c023_2024_main_00098','doc_ocs_023_2024',paragraphs([98])).
contract_provenance_page('c023_2024_main_00098','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00099','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto G').
clause_of('c023_2024_main_00099','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',99,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto G').
contract_source_location('doc_ocs_023_2024',99,pages([6])).
contract_provenance('c023_2024_main_00099','doc_ocs_023_2024',paragraphs([99])).
contract_provenance_page('c023_2024_main_00099','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00100','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de /2').
clause_of('c023_2024_main_00100','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',100,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de /2').
contract_source_location('doc_ocs_023_2024',100,pages([6])).
contract_provenance('c023_2024_main_00100','doc_ocs_023_2024',paragraphs([100])).
contract_provenance_page('c023_2024_main_00100','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00101','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','modo retroativo a partir do fato gerador, observando-se, ainda, que: /0').
clause_of('c023_2024_main_00101','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',101,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','modo retroativo a partir do fato gerador, observando-se, ainda, que: /0').
contract_source_location('doc_ocs_023_2024',101,pages([6])).
contract_provenance('c023_2024_main_00101','doc_ocs_023_2024',paragraphs([101])).
contract_provenance_page('c023_2024_main_00101','doc_ocs_023_2024',pages([6])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00102','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c023_2024_main_00102','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',102,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_023_2024',102,pages([7])).
contract_provenance('c023_2024_main_00102','doc_ocs_023_2024',paragraphs([102])).
contract_provenance_page('c023_2024_main_00102','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00103','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','DE A').
clause_of('c023_2024_main_00103','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',103,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','DE A').
contract_source_location('doc_ocs_023_2024',103,pages([7])).
contract_provenance('c023_2024_main_00103','doc_ocs_023_2024',paragraphs([103])).
contract_provenance_page('c023_2024_main_00103','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00104','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c023_2024_main_00104','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',104,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_023_2024',104,pages([7])).
contract_provenance('c023_2024_main_00104','doc_ocs_023_2024',paragraphs([104])).
contract_provenance_page('c023_2024_main_00104','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00105','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60').
clause_of('c023_2024_main_00105','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',105,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60').
contract_source_location('doc_ocs_023_2024',105,pages([7])).
contract_provenance('c023_2024_main_00105','doc_ocs_023_2024',paragraphs([105])).
contract_provenance_page('c023_2024_main_00105','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00106','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos').
clause_of('c023_2024_main_00106','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',106,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos').
contract_source_location('doc_ocs_023_2024',106,pages([7])).
contract_provenance('c023_2024_main_00106','doc_ocs_023_2024',paragraphs([106])).
contract_provenance_page('c023_2024_main_00106','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00107','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','S comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BN P BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c023_2024_main_00107','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',107,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','S comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BN P BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_023_2024',107,pages([7])).
contract_provenance('c023_2024_main_00107','doc_ocs_023_2024',paragraphs([107])).
contract_provenance_page('c023_2024_main_00107','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00108','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CÓ').
clause_of('c023_2024_main_00108','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',108,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CÓ').
contract_source_location('doc_ocs_023_2024',108,pages([7])).
contract_provenance('c023_2024_main_00108','doc_ocs_023_2024',paragraphs([108])).
contract_provenance_page('c023_2024_main_00108','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00109','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c023_2024_main_00109','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',109,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_023_2024',109,pages([7])).
contract_provenance('c023_2024_main_00109','doc_ocs_023_2024',paragraphs([109])).
contract_provenance_page('c023_2024_main_00109','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00110','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c023_2024_main_00110','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',110,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_023_2024',110,pages([7])).
contract_provenance('c023_2024_main_00110','doc_ocs_023_2024',paragraphs([110])).
contract_provenance_page('c023_2024_main_00110','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00111','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c023_2024_main_00111','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',111,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_023_2024',111,pages([7])).
contract_provenance('c023_2024_main_00111','doc_ocs_023_2024',paragraphs([111])).
contract_provenance_page('c023_2024_main_00111','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00112','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c023_2024_main_00112','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',112,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_023_2024',112,pages([7])).
contract_provenance('c023_2024_main_00112','doc_ocs_023_2024',paragraphs([112])).
contract_provenance_page('c023_2024_main_00112','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00113','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a R').
clause_of('c023_2024_main_00113','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',113,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a R').
contract_source_location('doc_ocs_023_2024',113,pages([7])).
contract_provenance('c023_2024_main_00113','doc_ocs_023_2024',paragraphs([113])).
contract_provenance_page('c023_2024_main_00113','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00114','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','ausência de impedimentos exigidas quando da contratação, comprovando-as sempre :0 I').
clause_of('c023_2024_main_00114','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',114,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','ausência de impedimentos exigidas quando da contratação, comprovando-as sempre :0 I').
contract_source_location('doc_ocs_023_2024',114,pages([7])).
contract_provenance('c023_2024_main_00114','doc_ocs_023_2024',paragraphs([114])).
contract_provenance_page('c023_2024_main_00114','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00115','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','que solicitado pelo BNDES; ED').
clause_of('c023_2024_main_00115','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',115,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','que solicitado pelo BNDES; ED').
contract_source_location('doc_ocs_023_2024',115,pages([7])).
contract_provenance('c023_2024_main_00115','doc_ocs_023_2024',paragraphs([115])).
contract_provenance_page('c023_2024_main_00115','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00116','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; G').
clause_of('c023_2024_main_00116','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',116,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; G').
contract_source_location('doc_ocs_023_2024',116,pages([7])).
contract_provenance('c023_2024_main_00116','doc_ocs_023_2024',paragraphs([116])).
contract_provenance_page('c023_2024_main_00116','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00117','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções /2').
clause_of('c023_2024_main_00117','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',117,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções /2').
contract_source_location('doc_ocs_023_2024',117,pages([7])).
contract_provenance('c023_2024_main_00117','doc_ocs_023_2024',paragraphs([117])).
contract_provenance_page('c023_2024_main_00117','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00118','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','decorrentes da execução ou de materiais empregados; /0').
clause_of('c023_2024_main_00118','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',118,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','decorrentes da execução ou de materiais empregados; /0').
contract_source_location('doc_ocs_023_2024',118,pages([7])).
contract_provenance('c023_2024_main_00118','doc_ocs_023_2024',paragraphs([118])).
contract_provenance_page('c023_2024_main_00118','doc_ocs_023_2024',pages([7])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00119','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c023_2024_main_00119','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',119,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_023_2024',119,pages([8])).
contract_provenance('c023_2024_main_00119','doc_ocs_023_2024',paragraphs([119])).
contract_provenance_page('c023_2024_main_00119','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00120','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou').
clause_of('c023_2024_main_00120','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',120,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou').
contract_source_location('doc_ocs_023_2024',120,pages([8])).
contract_provenance('c023_2024_main_00120','doc_ocs_023_2024',paragraphs([120])).
contract_provenance_page('c023_2024_main_00120','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00121','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','DE A indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c023_2024_main_00121','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',121,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','DE A indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_023_2024',121,pages([8])).
contract_provenance('c023_2024_main_00121','doc_ocs_023_2024',paragraphs([121])).
contract_provenance_page('c023_2024_main_00121','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00122','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a').
clause_of('c023_2024_main_00122','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',122,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a').
contract_source_location('doc_ocs_023_2024',122,pages([8])).
contract_provenance('c023_2024_main_00122','doc_ocs_023_2024',paragraphs([122])).
contract_provenance_page('c023_2024_main_00122','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00123','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I legislação aplicável;').
clause_of('c023_2024_main_00123','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',123,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','I legislação aplicável;').
contract_source_location('doc_ocs_023_2024',123,pages([8])).
contract_provenance('c023_2024_main_00123','doc_ocs_023_2024',paragraphs([123])).
contract_provenance_page('c023_2024_main_00123','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00124','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','S').
clause_of('c023_2024_main_00124','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',124,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','S').
contract_source_location('doc_ocs_023_2024',124,pages([8])).
contract_provenance('c023_2024_main_00124','doc_ocs_023_2024',paragraphs([124])).
contract_provenance_page('c023_2024_main_00124','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00125','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, BN P sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei CÓ Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c023_2024_main_00125','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',125,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, BN P sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei CÓ Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_023_2024',125,pages([8])).
contract_provenance('c023_2024_main_00125','doc_ocs_023_2024',paragraphs([125])).
contract_provenance_page('c023_2024_main_00125','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00126','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c023_2024_main_00126','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',126,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_023_2024',126,pages([8])).
contract_provenance('c023_2024_main_00126','doc_ocs_023_2024',paragraphs([126])).
contract_provenance_page('c023_2024_main_00126','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00127','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c023_2024_main_00127','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',127,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_023_2024',127,pages([8])).
contract_provenance('c023_2024_main_00127','doc_ocs_023_2024',paragraphs([127])).
contract_provenance_page('c023_2024_main_00127','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00128','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas;').
clause_of('c023_2024_main_00128','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',128,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento e nas Especificações Técnicas;').
contract_source_location('doc_ocs_023_2024',128,pages([8])).
contract_provenance('c023_2024_main_00128','doc_ocs_023_2024',paragraphs([128])).
contract_provenance_page('c023_2024_main_00128','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00129','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c023_2024_main_00129','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',129,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_023_2024',129,pages([8])).
contract_provenance('c023_2024_main_00129','doc_ocs_023_2024',paragraphs([129])).
contract_provenance_page('c023_2024_main_00129','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00130','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. R').
clause_of('c023_2024_main_00130','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',130,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XII. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço. R').
contract_source_location('doc_ocs_023_2024',130,pages([8])).
contract_provenance('c023_2024_main_00130','doc_ocs_023_2024',paragraphs([130])).
contract_provenance_page('c023_2024_main_00130','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00131','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. A Contratada deverá informar o telefone direto e e-mail para comunicação com :0').
clause_of('c023_2024_main_00131','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',131,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIII. A Contratada deverá informar o telefone direto e e-mail para comunicação com :0').
contract_source_location('doc_ocs_023_2024',131,pages([8])).
contract_provenance('c023_2024_main_00131','doc_ocs_023_2024',paragraphs([131])).
contract_provenance_page('c023_2024_main_00131','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00132','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','o preposto em até 10 (dez) dias úteis após a assinatura do contrato. I ED').
clause_of('c023_2024_main_00132','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',132,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','o preposto em até 10 (dez) dias úteis após a assinatura do contrato. I ED').
contract_source_location('doc_ocs_023_2024',132,pages([8])).
contract_provenance('c023_2024_main_00132','doc_ocs_023_2024',paragraphs([132])).
contract_provenance_page('c023_2024_main_00132','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00133','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus').
clause_of('c023_2024_main_00133','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',133,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XIV. Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade – Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus').
contract_source_location('doc_ocs_023_2024',133,pages([8])).
contract_provenance('c023_2024_main_00133','doc_ocs_023_2024',paragraphs([133])).
contract_provenance_page('c023_2024_main_00133','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00134','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','representantes legais; G').
clause_of('c023_2024_main_00134','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',134,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','representantes legais; G').
contract_source_location('doc_ocs_023_2024',134,pages([8])).
contract_provenance('c023_2024_main_00134','doc_ocs_023_2024',paragraphs([134])).
contract_provenance_page('c023_2024_main_00134','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00135','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado. 1 /2 /0').
clause_of('c023_2024_main_00135','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',135,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','XV. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado. 1 /2 /0').
contract_source_location('doc_ocs_023_2024',135,pages([8])).
contract_provenance('c023_2024_main_00135','doc_ocs_023_2024',paragraphs([135])).
contract_provenance_page('c023_2024_main_00135','doc_ocs_023_2024',pages([8])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00136','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e,').
clause_of('c023_2024_main_00136','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',136,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e,').
contract_source_location('doc_ocs_023_2024',136,pages([9])).
contract_provenance('c023_2024_main_00136','doc_ocs_023_2024',paragraphs([136])).
contract_provenance_page('c023_2024_main_00136','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00137','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE A em especial, por sua responsabilidade socioambiental.').
clause_of('c023_2024_main_00137','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',137,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE A em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_023_2024',137,pages([9])).
contract_provenance('c023_2024_main_00137','doc_ocs_023_2024',paragraphs([137])).
contract_provenance_page('c023_2024_main_00137','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00138','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se,').
clause_of('c023_2024_main_00138','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',138,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se,').
contract_source_location('doc_ocs_023_2024',138,pages([9])).
contract_provenance('c023_2024_main_00138','doc_ocs_023_2024',paragraphs([138])).
contract_provenance_page('c023_2024_main_00138','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00139','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I inclusive, a:').
clause_of('c023_2024_main_00139','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',139,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I inclusive, a:').
contract_source_location('doc_ocs_023_2024',139,pages([9])).
contract_provenance('c023_2024_main_00139','doc_ocs_023_2024',paragraphs([139])).
contract_provenance_page('c023_2024_main_00139','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00140','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S BN P').
clause_of('c023_2024_main_00140','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',140,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S BN P').
contract_source_location('doc_ocs_023_2024',140,pages([9])).
contract_provenance('c023_2024_main_00140','doc_ocs_023_2024',paragraphs([140])).
contract_provenance_page('c023_2024_main_00140','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00141','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou CÓ subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c023_2024_main_00141','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',141,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou CÓ subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_023_2024',141,pages([9])).
contract_provenance('c023_2024_main_00141','doc_ocs_023_2024',paragraphs([141])).
contract_provenance_page('c023_2024_main_00141','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00142','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c023_2024_main_00142','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',142,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_023_2024',142,pages([9])).
contract_provenance('c023_2024_main_00142','doc_ocs_023_2024',paragraphs([142])).
contract_provenance_page('c023_2024_main_00142','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00143','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c023_2024_main_00143','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',143,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_023_2024',143,pages([9])).
contract_provenance('c023_2024_main_00143','doc_ocs_023_2024',paragraphs([143])).
contract_provenance_page('c023_2024_main_00143','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00144','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c023_2024_main_00144','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',144,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_023_2024',144,pages([9])).
contract_provenance('c023_2024_main_00144','doc_ocs_023_2024',paragraphs([144])).
contract_provenance_page('c023_2024_main_00144','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00145','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c023_2024_main_00145','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',145,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_023_2024',145,pages([9])).
contract_provenance('c023_2024_main_00145','doc_ocs_023_2024',paragraphs([145])).
contract_provenance_page('c023_2024_main_00145','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00146','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c023_2024_main_00146','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',146,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_023_2024',146,pages([9])).
contract_provenance('c023_2024_main_00146','doc_ocs_023_2024',paragraphs([146])).
contract_provenance_page('c023_2024_main_00146','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00147','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção R').
clause_of('c023_2024_main_00147','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',147,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção R').
contract_source_location('doc_ocs_023_2024',147,pages([9])).
contract_provenance('c023_2024_main_00147','doc_ocs_023_2024',paragraphs([147])).
contract_provenance_page('c023_2024_main_00147','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00148','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','(nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, :0 I').
clause_of('c023_2024_main_00148','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',148,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','(nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, :0 I').
contract_source_location('doc_ocs_023_2024',148,pages([9])).
contract_provenance('c023_2024_main_00148','doc_ocs_023_2024',paragraphs([148])).
contract_provenance_page('c023_2024_main_00148','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00149','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo ED').
clause_of('c023_2024_main_00149','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',149,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo ED').
contract_source_location('doc_ocs_023_2024',149,pages([9])).
contract_provenance('c023_2024_main_00149','doc_ocs_023_2024',paragraphs([149])).
contract_provenance_page('c023_2024_main_00149','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00150','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','subcontratados, referentes a este Contrato.').
clause_of('c023_2024_main_00150','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',150,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_023_2024',150,pages([9])).
contract_provenance('c023_2024_main_00150','doc_ocs_023_2024',paragraphs([150])).
contract_provenance_page('c023_2024_main_00150','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00151','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo G').
clause_of('c023_2024_main_00151','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',151,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo G').
contract_source_location('doc_ocs_023_2024',151,pages([9])).
contract_provenance('c023_2024_main_00151','doc_ocs_023_2024',paragraphs([151])).
contract_provenance_page('c023_2024_main_00151','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00152','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e /2').
clause_of('c023_2024_main_00152','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',152,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e /2').
contract_source_location('doc_ocs_023_2024',152,pages([9])).
contract_provenance('c023_2024_main_00152','doc_ocs_023_2024',paragraphs([152])).
contract_provenance_page('c023_2024_main_00152','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00153','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','remediação da ocorrência de fraudes e atos de corrupção. /0').
clause_of('c023_2024_main_00153','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',153,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','remediação da ocorrência de fraudes e atos de corrupção. /0').
contract_source_location('doc_ocs_023_2024',153,pages([9])).
contract_provenance('c023_2024_main_00153','doc_ocs_023_2024',paragraphs([153])).
contract_provenance_page('c023_2024_main_00153','doc_ocs_023_2024',pages([9])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00154','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua').
clause_of('c023_2024_main_00154','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',154,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua').
contract_source_location('doc_ocs_023_2024',154,pages([10])).
contract_provenance('c023_2024_main_00154','doc_ocs_023_2024',paragraphs([154])).
contract_provenance_page('c023_2024_main_00154','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00155','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE A responsabilidade, caso tenha agido de má-fé.').
clause_of('c023_2024_main_00155','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',155,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','DE A responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_023_2024',155,pages([10])).
contract_provenance('c023_2024_main_00155','doc_ocs_023_2024',paragraphs([155])).
contract_provenance_page('c023_2024_main_00155','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00156','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES,').
clause_of('c023_2024_main_00156','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',156,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES,').
contract_source_location('doc_ocs_023_2024',156,pages([10])).
contract_provenance('c023_2024_main_00156','doc_ocs_023_2024',paragraphs([156])).
contract_provenance_page('c023_2024_main_00156','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00157','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser').
clause_of('c023_2024_main_00157','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',157,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','I bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser').
contract_source_location('doc_ocs_023_2024',157,pages([10])).
contract_provenance('c023_2024_main_00157','doc_ocs_023_2024',paragraphs([157])).
contract_provenance_page('c023_2024_main_00157','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00158','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao BN P Gestor do Contrato.').
clause_of('c023_2024_main_00158','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',158,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','S consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao BN P Gestor do Contrato.').
contract_source_location('doc_ocs_023_2024',158,pages([10])).
contract_provenance('c023_2024_main_00158','doc_ocs_023_2024',paragraphs([158])).
contract_provenance_page('c023_2024_main_00158','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00159','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da CÓ legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c023_2024_main_00159','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',159,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da CÓ legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_023_2024',159,pages([10])).
contract_provenance('c023_2024_main_00159','doc_ocs_023_2024',paragraphs([159])).
contract_provenance_page('c023_2024_main_00159','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00160','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c023_2024_main_00160','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',160,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_023_2024',160,pages([10])).
contract_provenance('c023_2024_main_00160','doc_ocs_023_2024',paragraphs([160])).
contract_provenance_page('c023_2024_main_00160','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00161','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c023_2024_main_00161','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',161,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_023_2024',161,pages([10])).
contract_provenance('c023_2024_main_00161','doc_ocs_023_2024',paragraphs([161])).
contract_provenance_page('c023_2024_main_00161','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00162','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c023_2024_main_00162','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',162,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_023_2024',162,pages([10])).
contract_provenance('c023_2024_main_00162','doc_ocs_023_2024',paragraphs([162])).
contract_provenance_page('c023_2024_main_00162','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00163','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas R').
clause_of('c023_2024_main_00163','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',163,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas R').
contract_source_location('doc_ocs_023_2024',163,pages([10])).
contract_provenance('c023_2024_main_00163','doc_ocs_023_2024',paragraphs([163])).
contract_provenance_page('c023_2024_main_00163','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00164','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','informações; e :0 I').
clause_of('c023_2024_main_00164','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',164,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','informações; e :0 I').
contract_source_location('doc_ocs_023_2024',164,pages([10])).
contract_provenance('c023_2024_main_00164','doc_ocs_023_2024',paragraphs([164])).
contract_provenance_page('c023_2024_main_00164','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00165','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora ED').
clause_of('c023_2024_main_00165','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',165,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora ED').
contract_source_location('doc_ocs_023_2024',165,pages([10])).
contract_provenance('c023_2024_main_00165','doc_ocs_023_2024',paragraphs([165])).
contract_provenance_page('c023_2024_main_00165','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00166','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as').
clause_of('c023_2024_main_00166','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',166,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as').
contract_source_location('doc_ocs_023_2024',166,pages([10])).
contract_provenance('c023_2024_main_00166','doc_ocs_023_2024',paragraphs([166])).
contract_provenance_page('c023_2024_main_00166','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00167','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','orientações do BNDES para remediar a violação; G').
clause_of('c023_2024_main_00167','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',167,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','orientações do BNDES para remediar a violação; G').
contract_source_location('doc_ocs_023_2024',167,pages([10])).
contract_provenance('c023_2024_main_00167','doc_ocs_023_2024',paragraphs([167])).
contract_provenance_page('c023_2024_main_00167','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00168','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material /2').
clause_of('c023_2024_main_00168','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',168,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material /2').
contract_source_location('doc_ocs_023_2024',168,pages([10])).
contract_provenance('c023_2024_main_00168','doc_ocs_023_2024',paragraphs([168])).
contract_provenance_page('c023_2024_main_00168','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00169','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob /0').
clause_of('c023_2024_main_00169','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',169,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob /0').
contract_source_location('doc_ocs_023_2024',169,pages([10])).
contract_provenance('c023_2024_main_00169','doc_ocs_023_2024',paragraphs([169])).
contract_provenance_page('c023_2024_main_00169','doc_ocs_023_2024',pages([10])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00170','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c023_2024_main_00170','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',170,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_023_2024',170,pages([11])).
contract_provenance('c023_2024_main_00170','doc_ocs_023_2024',paragraphs([170])).
contract_provenance_page('c023_2024_main_00170','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00171','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para').
clause_of('c023_2024_main_00171','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',171,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para').
contract_source_location('doc_ocs_023_2024',171,pages([11])).
contract_provenance('c023_2024_main_00171','doc_ocs_023_2024',paragraphs([171])).
contract_provenance_page('c023_2024_main_00171','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00172','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','DE A Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c023_2024_main_00172','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',172,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','DE A Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_023_2024',172,pages([11])).
contract_provenance('c023_2024_main_00172','doc_ocs_023_2024',paragraphs([172])).
contract_provenance_page('c023_2024_main_00172','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00173','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante').
clause_of('c023_2024_main_00173','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',173,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante').
contract_source_location('doc_ocs_023_2024',173,pages([11])).
contract_provenance('c023_2024_main_00173','doc_ocs_023_2024',paragraphs([173])).
contract_provenance_page('c023_2024_main_00173','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00174','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal)').
clause_of('c023_2024_main_00174','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',174,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','I Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal)').
contract_source_location('doc_ocs_023_2024',174,pages([11])).
contract_provenance('c023_2024_main_00174','doc_ocs_023_2024',paragraphs([174])).
contract_provenance_page('c023_2024_main_00174','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00175','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','S deste Contrato. BN P').
clause_of('c023_2024_main_00175','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',175,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','S deste Contrato. BN P').
contract_source_location('doc_ocs_023_2024',175,pages([11])).
contract_provenance('c023_2024_main_00175','doc_ocs_023_2024',paragraphs([175])).
contract_provenance_page('c023_2024_main_00175','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00176','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade CÓ e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c023_2024_main_00176','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',176,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade CÓ e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_023_2024',176,pages([11])).
contract_provenance('c023_2024_main_00176','doc_ocs_023_2024',paragraphs([176])).
contract_provenance_page('c023_2024_main_00176','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00177','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c023_2024_main_00177','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',177,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_023_2024',177,pages([11])).
contract_provenance('c023_2024_main_00177','doc_ocs_023_2024',paragraphs([177])).
contract_provenance_page('c023_2024_main_00177','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00178','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c023_2024_main_00178','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',178,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_023_2024',178,pages([11])).
contract_provenance('c023_2024_main_00178','doc_ocs_023_2024',paragraphs([178])).
contract_provenance_page('c023_2024_main_00178','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00179','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c023_2024_main_00179','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',179,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_023_2024',179,pages([11])).
contract_provenance('c023_2024_main_00179','doc_ocs_023_2024',paragraphs([179])).
contract_provenance_page('c023_2024_main_00179','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00180','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, R').
clause_of('c023_2024_main_00180','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',180,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, R').
contract_source_location('doc_ocs_023_2024',180,pages([11])).
contract_provenance('c023_2024_main_00180','doc_ocs_023_2024',paragraphs([180])).
contract_provenance_page('c023_2024_main_00180','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00181','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','o CONTRATADO; :0 I ED').
clause_of('c023_2024_main_00181','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',181,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','o CONTRATADO; :0 I ED').
contract_source_location('doc_ocs_023_2024',181,pages([11])).
contract_provenance('c023_2024_main_00181','doc_ocs_023_2024',paragraphs([181])).
contract_provenance_page('c023_2024_main_00181','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00182','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual,').
clause_of('c023_2024_main_00182','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',182,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual,').
contract_source_location('doc_ocs_023_2024',182,pages([11])).
contract_provenance('c023_2024_main_00182','doc_ocs_023_2024',paragraphs([182])).
contract_provenance_page('c023_2024_main_00182','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00183','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros G').
clause_of('c023_2024_main_00183','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',183,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros G').
contract_source_location('doc_ocs_023_2024',183,pages([11])).
contract_provenance('c023_2024_main_00183','doc_ocs_023_2024',paragraphs([183])).
contract_provenance_page('c023_2024_main_00183','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00184','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; 1 /2').
clause_of('c023_2024_main_00184','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',184,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; 1 /2').
contract_source_location('doc_ocs_023_2024',184,pages([11])).
contract_provenance('c023_2024_main_00184','doc_ocs_023_2024',paragraphs([184])).
contract_provenance_page('c023_2024_main_00184','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00185','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em /0').
clause_of('c023_2024_main_00185','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',185,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em /0').
contract_source_location('doc_ocs_023_2024',185,pages([11])).
contract_provenance('c023_2024_main_00185','doc_ocs_023_2024',paragraphs([185])).
contract_provenance_page('c023_2024_main_00185','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00186','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','razão do presente contrato, devendo adotar as medidas técnicas e administrativas').
clause_of('c023_2024_main_00186','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',186,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','razão do presente contrato, devendo adotar as medidas técnicas e administrativas').
contract_source_location('doc_ocs_023_2024',186,pages([11])).
contract_provenance('c023_2024_main_00186','doc_ocs_023_2024',paragraphs([186])).
contract_provenance_page('c023_2024_main_00186','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00187','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c023_2024_main_00187','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',187,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_023_2024',187,pages([12])).
contract_provenance('c023_2024_main_00187','doc_ocs_023_2024',paragraphs([187])).
contract_provenance_page('c023_2024_main_00187','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00188','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que').
clause_of('c023_2024_main_00188','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',188,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que').
contract_source_location('doc_ocs_023_2024',188,pages([12])).
contract_provenance('c023_2024_main_00188','doc_ocs_023_2024',paragraphs([188])).
contract_provenance_page('c023_2024_main_00188','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00189','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE A utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c023_2024_main_00189','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',189,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE A utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_023_2024',189,pages([12])).
contract_provenance('c023_2024_main_00189','doc_ocs_023_2024',paragraphs([189])).
contract_provenance_page('c023_2024_main_00189','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00190','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores').
clause_of('c023_2024_main_00190','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',190,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores').
contract_source_location('doc_ocs_023_2024',190,pages([12])).
contract_provenance('c023_2024_main_00190','doc_ocs_023_2024',paragraphs([190])).
contract_provenance_page('c023_2024_main_00190','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00191','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','S de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo BN P das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. CÓ IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c023_2024_main_00191','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',191,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','S de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo BN P das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. CÓ IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_023_2024',191,pages([12])).
contract_provenance('c023_2024_main_00191','doc_ocs_023_2024',paragraphs([191])).
contract_provenance_page('c023_2024_main_00191','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00192','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c023_2024_main_00192','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',192,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_023_2024',192,pages([12])).
contract_provenance('c023_2024_main_00192','doc_ocs_023_2024',paragraphs([192])).
contract_provenance_page('c023_2024_main_00192','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00193','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c023_2024_main_00193','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',193,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_023_2024',193,pages([12])).
contract_provenance('c023_2024_main_00193','doc_ocs_023_2024',paragraphs([193])).
contract_provenance_page('c023_2024_main_00193','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00194','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c023_2024_main_00194','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',194,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_023_2024',194,pages([12])).
contract_provenance('c023_2024_main_00194','doc_ocs_023_2024',paragraphs([194])).
contract_provenance_page('c023_2024_main_00194','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00195','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências R').
clause_of('c023_2024_main_00195','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',195,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências R').
contract_source_location('doc_ocs_023_2024',195,pages([12])).
contract_provenance('c023_2024_main_00195','doc_ocs_023_2024',paragraphs([195])).
contract_provenance_page('c023_2024_main_00195','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00196','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO :0').
clause_of('c023_2024_main_00196','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',196,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO :0').
contract_source_location('doc_ocs_023_2024',196,pages([12])).
contract_provenance('c023_2024_main_00196','doc_ocs_023_2024',paragraphs([196])).
contract_provenance_page('c023_2024_main_00196','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00197','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','disponibilizar as informações e documentos solicitados e colaborar com qualquer I ED').
clause_of('c023_2024_main_00197','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',197,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','disponibilizar as informações e documentos solicitados e colaborar com qualquer I ED').
contract_source_location('doc_ocs_023_2024',197,pages([12])).
contract_provenance('c023_2024_main_00197','doc_ocs_023_2024',paragraphs([197])).
contract_provenance_page('c023_2024_main_00197','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00198','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','investigação ou auditoria que venha a ser realizada.').
clause_of('c023_2024_main_00198','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',198,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_023_2024',198,pages([12])).
contract_provenance('c023_2024_main_00198','doc_ocs_023_2024',paragraphs([198])).
contract_provenance_page('c023_2024_main_00198','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00199','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de G').
clause_of('c023_2024_main_00199','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',199,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de G').
contract_source_location('doc_ocs_023_2024',199,pages([12])).
contract_provenance('c023_2024_main_00199','doc_ocs_023_2024',paragraphs([199])).
contract_provenance_page('c023_2024_main_00199','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00200','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
clause_of('c023_2024_main_00200','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',200,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
contract_source_location('doc_ocs_023_2024',200,pages([12])).
contract_provenance('c023_2024_main_00200','doc_ocs_023_2024',paragraphs([200])).
contract_provenance_page('c023_2024_main_00200','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00201','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','execução do objeto contratado, salvo quando tenha que manter a informação para o /2').
clause_of('c023_2024_main_00201','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',201,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','execução do objeto contratado, salvo quando tenha que manter a informação para o /2').
contract_source_location('doc_ocs_023_2024',201,pages([12])).
contract_provenance('c023_2024_main_00201','doc_ocs_023_2024',paragraphs([201])).
contract_provenance_page('c023_2024_main_00201','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00202','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','cumprimento de obrigação legal. /0').
clause_of('c023_2024_main_00202','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',202,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','cumprimento de obrigação legal. /0').
contract_source_location('doc_ocs_023_2024',202,pages([12])).
contract_provenance('c023_2024_main_00202','doc_ocs_023_2024',paragraphs([202])).
contract_provenance_page('c023_2024_main_00202','doc_ocs_023_2024',pages([12])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00203','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas').
clause_of('c023_2024_main_00203','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',203,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas').
contract_source_location('doc_ocs_023_2024',203,pages([13])).
contract_provenance('c023_2024_main_00203','doc_ocs_023_2024',paragraphs([203])).
contract_provenance_page('c023_2024_main_00203','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00204','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE A situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c023_2024_main_00204','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',204,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','DE A situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_023_2024',204,pages([13])).
contract_provenance('c023_2024_main_00204','doc_ocs_023_2024',paragraphs([204])).
contract_provenance_page('c023_2024_main_00204','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00205','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I S').
clause_of('c023_2024_main_00205','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',205,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I S').
contract_source_location('doc_ocs_023_2024',205,pages([13])).
contract_provenance('c023_2024_main_00205','doc_ocs_023_2024',paragraphs([205])).
contract_provenance_page('c023_2024_main_00205','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00206','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo BN P Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de CÓ tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c023_2024_main_00206','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',206,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo BN P Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de CÓ tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_023_2024',206,pages([13])).
contract_provenance('c023_2024_main_00206','doc_ocs_023_2024',paragraphs([206])).
contract_provenance_page('c023_2024_main_00206','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00207','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c023_2024_main_00207','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',207,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_023_2024',207,pages([13])).
contract_provenance('c023_2024_main_00207','doc_ocs_023_2024',paragraphs([207])).
contract_provenance_page('c023_2024_main_00207','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00208','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c023_2024_main_00208','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',208,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_023_2024',208,pages([13])).
contract_provenance('c023_2024_main_00208','doc_ocs_023_2024',paragraphs([208])).
contract_provenance_page('c023_2024_main_00208','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00209','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados R').
clause_of('c023_2024_main_00209','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',209,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados R').
contract_source_location('doc_ocs_023_2024',209,pages([13])).
contract_provenance('c023_2024_main_00209','doc_ocs_023_2024',paragraphs([209])).
contract_provenance_page('c023_2024_main_00209','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00210','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','pessoais expressamente contidos nos documentos decorrentes do procedimento de :0').
clause_of('c023_2024_main_00210','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',210,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','pessoais expressamente contidos nos documentos decorrentes do procedimento de :0').
contract_source_location('doc_ocs_023_2024',210,pages([13])).
contract_provenance('c023_2024_main_00210','doc_ocs_023_2024',paragraphs([210])).
contract_provenance_page('c023_2024_main_00210','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00211','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das I ED').
clause_of('c023_2024_main_00211','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',211,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das I ED').
contract_source_location('doc_ocs_023_2024',211,pages([13])).
contract_provenance('c023_2024_main_00211','doc_ocs_023_2024',paragraphs([211])).
contract_provenance_page('c023_2024_main_00211','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00212','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº').
clause_of('c023_2024_main_00212','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',212,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº').
contract_source_location('doc_ocs_023_2024',212,pages([13])).
contract_provenance('c023_2024_main_00212','doc_ocs_023_2024',paragraphs([212])).
contract_provenance_page('c023_2024_main_00212','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00213','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','12.527/ 2011 (Lei de Acesso à Informação). G').
clause_of('c023_2024_main_00213','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',213,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','12.527/ 2011 (Lei de Acesso à Informação). G').
contract_source_location('doc_ocs_023_2024',213,pages([13])).
contract_provenance('c023_2024_main_00213','doc_ocs_023_2024',paragraphs([213])).
contract_provenance_page('c023_2024_main_00213','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00214','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto').
clause_of('c023_2024_main_00214','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',214,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto').
contract_source_location('doc_ocs_023_2024',214,pages([13])).
contract_provenance('c023_2024_main_00214','doc_ocs_023_2024',paragraphs([214])).
contract_provenance_page('c023_2024_main_00214','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00215','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes comprometem-se a coletar o consentimento, quando necessário, conforme /2').
clause_of('c023_2024_main_00215','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',215,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes comprometem-se a coletar o consentimento, quando necessário, conforme /2').
contract_source_location('doc_ocs_023_2024',215,pages([13])).
contract_provenance('c023_2024_main_00215','doc_ocs_023_2024',paragraphs([215])).
contract_provenance_page('c023_2024_main_00215','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00216','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento,').
clause_of('c023_2024_main_00216','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',216,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento,').
contract_source_location('doc_ocs_023_2024',216,pages([13])).
contract_provenance('c023_2024_main_00216','doc_ocs_023_2024',paragraphs([216])).
contract_provenance_page('c023_2024_main_00216','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00217','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','para as finalidades descritas no parágrafo acima. /0').
clause_of('c023_2024_main_00217','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',217,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','para as finalidades descritas no parágrafo acima. /0').
contract_source_location('doc_ocs_023_2024',217,pages([13])).
contract_provenance('c023_2024_main_00217','doc_ocs_023_2024',paragraphs([217])).
contract_provenance_page('c023_2024_main_00217','doc_ocs_023_2024',pages([13])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00218','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c023_2024_main_00218','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',218,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_023_2024',218,pages([14])).
contract_provenance('c023_2024_main_00218','doc_ocs_023_2024',paragraphs([218])).
contract_provenance_page('c023_2024_main_00218','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00219','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','DE A').
clause_of('c023_2024_main_00219','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',219,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','DE A').
contract_source_location('doc_ocs_023_2024',219,pages([14])).
contract_provenance('c023_2024_main_00219','doc_ocs_023_2024',paragraphs([219])).
contract_provenance_page('c023_2024_main_00219','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00220','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c023_2024_main_00220','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',220,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_023_2024',220,pages([14])).
contract_provenance('c023_2024_main_00220','doc_ocs_023_2024',paragraphs([220])).
contract_provenance_page('c023_2024_main_00220','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00221','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, BRUNO AVILA GALVAO, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GEAT, ou seu substituto, a').
clause_of('c023_2024_main_00221','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',221,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, BRUNO AVILA GALVAO, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GEAT, ou seu substituto, a').
contract_source_location('doc_ocs_023_2024',221,pages([14])).
contract_provenance('c023_2024_main_00221','doc_ocs_023_2024',paragraphs([221])).
contract_provenance_page('c023_2024_main_00221','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00222','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos').
clause_of('c023_2024_main_00222','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',222,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos').
contract_source_location('doc_ocs_023_2024',222,pages([14])).
contract_provenance('c023_2024_main_00222','doc_ocs_023_2024',paragraphs([222])).
contract_provenance_page('c023_2024_main_00222','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00223','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','S serviços, bem como a liquidação da despesa e o atestado de cumprimento das BN P obrigações assumidas;').
clause_of('c023_2024_main_00223','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',223,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','S serviços, bem como a liquidação da despesa e o atestado de cumprimento das BN P obrigações assumidas;').
contract_source_location('doc_ocs_023_2024',223,pages([14])).
contract_provenance('c023_2024_main_00223','doc_ocs_023_2024',paragraphs([223])).
contract_provenance_page('c023_2024_main_00223','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00224','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; CÓ').
clause_of('c023_2024_main_00224','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',224,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; CÓ').
contract_source_location('doc_ocs_023_2024',224,pages([14])).
contract_provenance('c023_2024_main_00224','doc_ocs_023_2024',paragraphs([224])).
contract_provenance_page('c023_2024_main_00224','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00225','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c023_2024_main_00225','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',225,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_023_2024',225,pages([14])).
contract_provenance('c023_2024_main_00225','doc_ocs_023_2024',paragraphs([225])).
contract_provenance_page('c023_2024_main_00225','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00226','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c023_2024_main_00226','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',226,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','V. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_023_2024',226,pages([14])).
contract_provenance('c023_2024_main_00226','doc_ocs_023_2024',paragraphs([226])).
contract_provenance_page('c023_2024_main_00226','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00227','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c023_2024_main_00227','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',227,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VI. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_023_2024',227,pages([14])).
contract_provenance('c023_2024_main_00227','doc_ocs_023_2024',paragraphs([227])).
contract_provenance_page('c023_2024_main_00227','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00228','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c023_2024_main_00228','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',228,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','VII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_023_2024',228,pages([14])).
contract_provenance('c023_2024_main_00228','doc_ocs_023_2024',paragraphs([228])).
contract_provenance_page('c023_2024_main_00228','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00229','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, R').
clause_of('c023_2024_main_00229','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',229,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, R').
contract_source_location('doc_ocs_023_2024',229,pages([14])).
contract_provenance('c023_2024_main_00229','doc_ocs_023_2024',paragraphs([229])).
contract_provenance_page('c023_2024_main_00229','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00230','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou :0').
clause_of('c023_2024_main_00230','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',230,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','administradores ou sócios majoritários, que importem em discriminação de raça ou :0').
contract_source_location('doc_ocs_023_2024',230,pages([14])).
contract_provenance('c023_2024_main_00230','doc_ocs_023_2024',paragraphs([230])).
contract_provenance_page('c023_2024_main_00230','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00231','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática I ED').
clause_of('c023_2024_main_00231','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',231,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática I ED').
contract_source_location('doc_ocs_023_2024',231,pages([14])).
contract_provenance('c023_2024_main_00231','doc_ocs_023_2024',paragraphs([231])).
contract_provenance_page('c023_2024_main_00231','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00232','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','relacionada ao trabalho em condições análogas à escravidão, e de sentença').
clause_of('c023_2024_main_00232','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',232,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','relacionada ao trabalho em condições análogas à escravidão, e de sentença').
contract_source_location('doc_ocs_023_2024',232,pages([14])).
contract_provenance('c023_2024_main_00232','doc_ocs_023_2024',paragraphs([232])).
contract_provenance_page('c023_2024_main_00232','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00233','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime G').
clause_of('c023_2024_main_00233','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',233,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime G').
contract_source_location('doc_ocs_023_2024',233,pages([14])).
contract_provenance('c023_2024_main_00233','doc_ocs_023_2024',paragraphs([233])).
contract_provenance_page('c023_2024_main_00233','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00234','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','contra o meio ambiente. 1 /2 /0').
clause_of('c023_2024_main_00234','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',234,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','contra o meio ambiente. 1 /2 /0').
contract_source_location('doc_ocs_023_2024',234,pages([14])).
contract_provenance('c023_2024_main_00234','doc_ocs_023_2024',paragraphs([234])).
contract_provenance_page('c023_2024_main_00234','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00235','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou').
clause_of('c023_2024_main_00235','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',235,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou').
contract_source_location('doc_ocs_023_2024',235,pages([15])).
contract_provenance('c023_2024_main_00235','doc_ocs_023_2024',paragraphs([235])).
contract_provenance_page('c023_2024_main_00235','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00236','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DE A da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c023_2024_main_00236','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',236,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DE A da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_023_2024',236,pages([15])).
contract_provenance('c023_2024_main_00236','doc_ocs_023_2024',paragraphs([236])).
contract_provenance_page('c023_2024_main_00236','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00237','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de').
clause_of('c023_2024_main_00237','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',237,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de').
contract_source_location('doc_ocs_023_2024',237,pages([15])).
contract_provenance('c023_2024_main_00237','doc_ocs_023_2024',paragraphs([237])).
contract_provenance_page('c023_2024_main_00237','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00238','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','I declaração, sem prejuízo da verificação do sistema informativo interno do BNDES –').
clause_of('c023_2024_main_00238','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',238,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','I declaração, sem prejuízo da verificação do sistema informativo interno do BNDES –').
contract_source_location('doc_ocs_023_2024',238,pages([15])).
contract_provenance('c023_2024_main_00238','doc_ocs_023_2024',paragraphs([238])).
contract_provenance_page('c023_2024_main_00238','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00239','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','S Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de BN P sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CÓ').
clause_of('c023_2024_main_00239','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',239,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','S Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de BN P sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CÓ').
contract_source_location('doc_ocs_023_2024',239,pages([15])).
contract_provenance('c023_2024_main_00239','doc_ocs_023_2024',paragraphs([239])).
contract_provenance_page('c023_2024_main_00239','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00240','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c023_2024_main_00240','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',240,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_023_2024',240,pages([15])).
contract_provenance('c023_2024_main_00240','doc_ocs_023_2024',paragraphs([240])).
contract_provenance_page('c023_2024_main_00240','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00241','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c023_2024_main_00241','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',241,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_023_2024',241,pages([15])).
contract_provenance('c023_2024_main_00241','doc_ocs_023_2024',paragraphs([241])).
contract_provenance_page('c023_2024_main_00241','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00242','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c023_2024_main_00242','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',242,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_023_2024',242,pages([15])).
contract_provenance('c023_2024_main_00242','doc_ocs_023_2024',paragraphs([242])).
contract_provenance_page('c023_2024_main_00242','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00243','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c023_2024_main_00243','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',243,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_023_2024',243,pages([15])).
contract_provenance('c023_2024_main_00243','doc_ocs_023_2024',paragraphs([243])).
contract_provenance_page('c023_2024_main_00243','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00244','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c023_2024_main_00244','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',244,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_023_2024',244,pages([15])).
contract_provenance('c023_2024_main_00244','doc_ocs_023_2024',paragraphs([244])).
contract_provenance_page('c023_2024_main_00244','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00245','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. R').
clause_of('c023_2024_main_00245','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',245,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. R').
contract_source_location('doc_ocs_023_2024',245,pages([15])).
contract_provenance('c023_2024_main_00245','doc_ocs_023_2024',paragraphs([245])).
contract_provenance_page('c023_2024_main_00245','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00246','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,',':0 I').
clause_of('c023_2024_main_00246','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',246,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,',':0 I').
contract_source_location('doc_ocs_023_2024',246,pages([15])).
contract_provenance('c023_2024_main_00246','doc_ocs_023_2024',paragraphs([246])).
contract_provenance_page('c023_2024_main_00246','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00247','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ED').
clause_of('c023_2024_main_00247','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',247,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ED').
contract_source_location('doc_ocs_023_2024',247,pages([15])).
contract_provenance('c023_2024_main_00247','doc_ocs_023_2024',paragraphs([247])).
contract_provenance_page('c023_2024_main_00247','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00248','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer').
clause_of('c023_2024_main_00248','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',248,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer').
contract_source_location('doc_ocs_023_2024',248,pages([15])).
contract_provenance('c023_2024_main_00248','doc_ocs_023_2024',paragraphs([248])).
contract_provenance_page('c023_2024_main_00248','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00249','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO G').
clause_of('c023_2024_main_00249','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',249,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO G').
contract_source_location('doc_ocs_023_2024',249,pages([15])).
contract_provenance('c023_2024_main_00249','doc_ocs_023_2024',paragraphs([249])).
contract_provenance_page('c023_2024_main_00249','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00250','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ficará sujeito às seguintes penalidades: /2').
clause_of('c023_2024_main_00250','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',250,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ficará sujeito às seguintes penalidades: /2').
contract_source_location('doc_ocs_023_2024',250,pages([15])).
contract_provenance('c023_2024_main_00250','doc_ocs_023_2024',paragraphs([250])).
contract_provenance_page('c023_2024_main_00250','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00251','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c023_2024_main_00251','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',251,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_023_2024',251,pages([15])).
contract_provenance('c023_2024_main_00251','doc_ocs_023_2024',paragraphs([251])).
contract_provenance_page('c023_2024_main_00251','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00252','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e /0').
clause_of('c023_2024_main_00252','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',252,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e /0').
contract_source_location('doc_ocs_023_2024',252,pages([15])).
contract_provenance('c023_2024_main_00252','doc_ocs_023_2024',paragraphs([252])).
contract_provenance_page('c023_2024_main_00252','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00253','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c023_2024_main_00253','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',253,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_023_2024',253,pages([16])).
contract_provenance('c023_2024_main_00253','doc_ocs_023_2024',paragraphs([253])).
contract_provenance_page('c023_2024_main_00253','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00254','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro').
clause_of('c023_2024_main_00254','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',254,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro').
contract_source_location('doc_ocs_023_2024',254,pages([16])).
contract_provenance('c023_2024_main_00254','doc_ocs_023_2024',paragraphs([254])).
contract_provenance_page('c023_2024_main_00254','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00255','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','DE A As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c023_2024_main_00255','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',255,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','DE A As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_023_2024',255,pages([16])).
contract_provenance('c023_2024_main_00255','doc_ocs_023_2024',paragraphs([255])).
contract_provenance_page('c023_2024_main_00255','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00256','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo').
clause_of('c023_2024_main_00256','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',256,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo').
contract_source_location('doc_ocs_023_2024',256,pages([16])).
contract_provenance('c023_2024_main_00256','doc_ocs_023_2024',paragraphs([256])).
contract_provenance_page('c023_2024_main_00256','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00257','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a').
clause_of('c023_2024_main_00257','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',257,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a').
contract_source_location('doc_ocs_023_2024',257,pages([16])).
contract_provenance('c023_2024_main_00257','doc_ocs_023_2024',paragraphs([257])).
contract_provenance_page('c023_2024_main_00257','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00258','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','S reconsideração para a decisão de advertência, ou interpor o recurso cabível para as BN P demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c023_2024_main_00258','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',258,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','S reconsideração para a decisão de advertência, ou interpor o recurso cabível para as BN P demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_023_2024',258,pages([16])).
contract_provenance('c023_2024_main_00258','doc_ocs_023_2024',paragraphs([258])).
contract_provenance_page('c023_2024_main_00258','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00259','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro CÓ A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c023_2024_main_00259','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',259,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro CÓ A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_023_2024',259,pages([16])).
contract_provenance('c023_2024_main_00259','doc_ocs_023_2024',paragraphs([259])).
contract_provenance_page('c023_2024_main_00259','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00260','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c023_2024_main_00260','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',260,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_023_2024',260,pages([16])).
contract_provenance('c023_2024_main_00260','doc_ocs_023_2024',paragraphs([260])).
contract_provenance_page('c023_2024_main_00260','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00261','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c023_2024_main_00261','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',261,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_023_2024',261,pages([16])).
contract_provenance('c023_2024_main_00261','doc_ocs_023_2024',paragraphs([261])).
contract_provenance_page('c023_2024_main_00261','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00262','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c023_2024_main_00262','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',262,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_023_2024',262,pages([16])).
contract_provenance('c023_2024_main_00262','doc_ocs_023_2024',paragraphs([262])).
contract_provenance_page('c023_2024_main_00262','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00263','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c023_2024_main_00263','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',263,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_023_2024',263,pages([16])).
contract_provenance('c023_2024_main_00263','doc_ocs_023_2024',paragraphs([263])).
contract_provenance_page('c023_2024_main_00263','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00264','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: R').
clause_of('c023_2024_main_00264','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',264,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: R').
contract_source_location('doc_ocs_023_2024',264,pages([16])).
contract_provenance('c023_2024_main_00264','doc_ocs_023_2024',paragraphs([264])).
contract_provenance_page('c023_2024_main_00264','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00265','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES',':0').
clause_of('c023_2024_main_00265','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',265,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES',':0').
contract_source_location('doc_ocs_023_2024',265,pages([16])).
contract_provenance('c023_2024_main_00265','doc_ocs_023_2024',paragraphs([265])).
contract_provenance_page('c023_2024_main_00265','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00266','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal I ED').
clause_of('c023_2024_main_00266','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',266,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal I ED').
contract_source_location('doc_ocs_023_2024',266,pages([16])).
contract_provenance('c023_2024_main_00266','doc_ocs_023_2024',paragraphs([266])).
contract_provenance_page('c023_2024_main_00266','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00267','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','no recolhimento de quaisquer tributos;').
clause_of('c023_2024_main_00267','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',267,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_023_2024',267,pages([16])).
contract_provenance('c023_2024_main_00267','doc_ocs_023_2024',paragraphs([267])).
contract_provenance_page('c023_2024_main_00267','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00268','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c023_2024_main_00268','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',268,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_023_2024',268,pages([16])).
contract_provenance('c023_2024_main_00268','doc_ocs_023_2024',paragraphs([268])).
contract_provenance_page('c023_2024_main_00268','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00269','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos G').
clause_of('c023_2024_main_00269','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',269,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos G').
contract_source_location('doc_ocs_023_2024',269,pages([16])).
contract_provenance('c023_2024_main_00269','doc_ocs_023_2024',paragraphs([269])).
contract_provenance_page('c023_2024_main_00269','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00270','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ilícitos praticados. 1 /2 /0').
clause_of('c023_2024_main_00270','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',270,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','ilícitos praticados. 1 /2 /0').
contract_source_location('doc_ocs_023_2024',270,pages([16])).
contract_provenance('c023_2024_main_00270','doc_ocs_023_2024',paragraphs([270])).
contract_provenance_page('c023_2024_main_00270','doc_ocs_023_2024',pages([16])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00271','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c023_2024_main_00271','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',271,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_023_2024',271,pages([17])).
contract_provenance('c023_2024_main_00271','doc_ocs_023_2024',paragraphs([271])).
contract_provenance_page('c023_2024_main_00271','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00272','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','DE A').
clause_of('c023_2024_main_00272','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',272,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','DE A').
contract_source_location('doc_ocs_023_2024',272,pages([17])).
contract_provenance('c023_2024_main_00272','doc_ocs_023_2024',paragraphs([272])).
contract_provenance_page('c023_2024_main_00272','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00273','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c023_2024_main_00273','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',273,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_023_2024',273,pages([17])).
contract_provenance('c023_2024_main_00273','doc_ocs_023_2024',paragraphs([273])).
contract_provenance_page('c023_2024_main_00273','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00274','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c023_2024_main_00274','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',274,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_023_2024',274,pages([17])).
contract_provenance('c023_2024_main_00274','doc_ocs_023_2024',paragraphs([274])).
contract_provenance_page('c023_2024_main_00274','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00275','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I').
clause_of('c023_2024_main_00275','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',275,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I').
contract_source_location('doc_ocs_023_2024',275,pages([17])).
contract_provenance('c023_2024_main_00275','doc_ocs_023_2024',paragraphs([275])).
contract_provenance_page('c023_2024_main_00275','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00276','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro').
clause_of('c023_2024_main_00276','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',276,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro').
contract_source_location('doc_ocs_023_2024',276,pages([17])).
contract_provenance('c023_2024_main_00276','doc_ocs_023_2024',paragraphs([276])).
contract_provenance_page('c023_2024_main_00276','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00277','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','S Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que BN P for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. CÓ').
clause_of('c023_2024_main_00277','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',277,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','S Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que BN P for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. CÓ').
contract_source_location('doc_ocs_023_2024',277,pages([17])).
contract_provenance('c023_2024_main_00277','doc_ocs_023_2024',paragraphs([277])).
contract_provenance_page('c023_2024_main_00277','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00278','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c023_2024_main_00278','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',278,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_023_2024',278,pages([17])).
contract_provenance('c023_2024_main_00278','doc_ocs_023_2024',paragraphs([278])).
contract_provenance_page('c023_2024_main_00278','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00279','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c023_2024_main_00279','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',279,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_023_2024',279,pages([17])).
contract_provenance('c023_2024_main_00279','doc_ocs_023_2024',paragraphs([279])).
contract_provenance_page('c023_2024_main_00279','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00280','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c023_2024_main_00280','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',280,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_023_2024',280,pages([17])).
contract_provenance('c023_2024_main_00280','doc_ocs_023_2024',paragraphs([280])).
contract_provenance_page('c023_2024_main_00280','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00281','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c023_2024_main_00281','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',281,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_023_2024',281,pages([17])).
contract_provenance('c023_2024_main_00281','doc_ocs_023_2024',paragraphs([281])).
contract_provenance_page('c023_2024_main_00281','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00282','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável R').
clause_of('c023_2024_main_00282','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',282,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável R').
contract_source_location('doc_ocs_023_2024',282,pages([17])).
contract_provenance('c023_2024_main_00282','doc_ocs_023_2024',paragraphs([282])).
contract_provenance_page('c023_2024_main_00282','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00283','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste :0 I').
clause_of('c023_2024_main_00283','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',283,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste :0 I').
contract_source_location('doc_ocs_023_2024',283,pages([17])).
contract_provenance('c023_2024_main_00283','doc_ocs_023_2024',paragraphs([283])).
contract_provenance_page('c023_2024_main_00283','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00284','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','instrumento ou em seus anexos; ED').
clause_of('c023_2024_main_00284','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',284,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','instrumento ou em seus anexos; ED').
contract_source_location('doc_ocs_023_2024',284,pages([17])).
contract_provenance('c023_2024_main_00284','doc_ocs_023_2024',paragraphs([284])).
contract_provenance_page('c023_2024_main_00284','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00285','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; G').
clause_of('c023_2024_main_00285','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',285,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; G').
contract_source_location('doc_ocs_023_2024',285,pages([17])).
contract_provenance('c023_2024_main_00285','doc_ocs_023_2024',paragraphs([285])).
contract_provenance_page('c023_2024_main_00285','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00286','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que /2').
clause_of('c023_2024_main_00286','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',286,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que /2').
contract_source_location('doc_ocs_023_2024',286,pages([17])).
contract_provenance('c023_2024_main_00286','doc_ocs_023_2024',paragraphs([286])).
contract_provenance_page('c023_2024_main_00286','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00287','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','totalizem o mesmo prazo;').
clause_of('c023_2024_main_00287','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',287,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','totalizem o mesmo prazo;').
contract_source_location('doc_ocs_023_2024',287,pages([17])).
contract_provenance('c023_2024_main_00287','doc_ocs_023_2024',paragraphs([287])).
contract_provenance_page('c023_2024_main_00287','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00288','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO; /0').
clause_of('c023_2024_main_00288','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',288,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO; /0').
contract_source_location('doc_ocs_023_2024',288,pages([17])).
contract_provenance('c023_2024_main_00288','doc_ocs_023_2024',paragraphs([288])).
contract_provenance_page('c023_2024_main_00288','doc_ocs_023_2024',pages([17])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00289','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c023_2024_main_00289','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',289,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_023_2024',289,pages([18])).
contract_provenance('c023_2024_main_00289','doc_ocs_023_2024',paragraphs([289])).
contract_provenance_page('c023_2024_main_00289','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00290','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c023_2024_main_00290','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',290,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_023_2024',290,pages([18])).
contract_provenance('c023_2024_main_00290','doc_ocs_023_2024',paragraphs([290])).
contract_provenance_page('c023_2024_main_00290','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00291','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','DE A').
clause_of('c023_2024_main_00291','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',291,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','DE A').
contract_source_location('doc_ocs_023_2024',291,pages([18])).
contract_provenance('c023_2024_main_00291','doc_ocs_023_2024',paragraphs([291])).
contract_provenance_page('c023_2024_main_00291','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00292','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c023_2024_main_00292','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',292,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_023_2024',292,pages([18])).
contract_provenance('c023_2024_main_00292','doc_ocs_023_2024',paragraphs([292])).
contract_provenance_page('c023_2024_main_00292','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00293','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c023_2024_main_00293','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',293,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_023_2024',293,pages([18])).
contract_provenance('c023_2024_main_00293','doc_ocs_023_2024',paragraphs([293])).
contract_provenance_page('c023_2024_main_00293','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00294','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I S').
clause_of('c023_2024_main_00294','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',294,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I S').
contract_source_location('doc_ocs_023_2024',294,pages([18])).
contract_provenance('c023_2024_main_00294','doc_ocs_023_2024',paragraphs([294])).
contract_provenance_page('c023_2024_main_00294','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00295','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da BN P Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c023_2024_main_00295','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',295,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da BN P Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_023_2024',295,pages([18])).
contract_provenance('c023_2024_main_00295','doc_ocs_023_2024',paragraphs([295])).
contract_provenance_page('c023_2024_main_00295','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00296','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c023_2024_main_00296','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',296,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_023_2024',296,pages([18])).
contract_provenance('c023_2024_main_00296','doc_ocs_023_2024',paragraphs([296])).
contract_provenance_page('c023_2024_main_00296','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00297','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, CÓ impeditivo da execução do Contrato.').
clause_of('c023_2024_main_00297','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',297,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, CÓ impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_023_2024',297,pages([18])).
contract_provenance('c023_2024_main_00297','doc_ocs_023_2024',paragraphs([297])).
contract_provenance_page('c023_2024_main_00297','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00298','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c023_2024_main_00298','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',298,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_023_2024',298,pages([18])).
contract_provenance('c023_2024_main_00298','doc_ocs_023_2024',paragraphs([298])).
contract_provenance_page('c023_2024_main_00298','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00299','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c023_2024_main_00299','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',299,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_023_2024',299,pages([18])).
contract_provenance('c023_2024_main_00299','doc_ocs_023_2024',paragraphs([299])).
contract_provenance_page('c023_2024_main_00299','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00300','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c023_2024_main_00300','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',300,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_023_2024',300,pages([18])).
contract_provenance('c023_2024_main_00300','doc_ocs_023_2024',paragraphs([300])).
contract_provenance_page('c023_2024_main_00300','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00301','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 013/2023 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais R').
clause_of('c023_2024_main_00301','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',301,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 013/2023 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais R').
contract_source_location('doc_ocs_023_2024',301,pages([18])).
contract_provenance('c023_2024_main_00301','doc_ocs_023_2024',paragraphs([301])).
contract_provenance_page('c023_2024_main_00301','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00302','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS',':0 I').
clause_of('c023_2024_main_00302','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',302,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS',':0 I').
contract_source_location('doc_ocs_023_2024',302,pages([18])).
contract_provenance('c023_2024_main_00302','doc_ocs_023_2024',paragraphs([302])).
contract_provenance_page('c023_2024_main_00302','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00303','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo ED').
clause_of('c023_2024_main_00303','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',303,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo ED').
contract_source_location('doc_ocs_023_2024',303,pages([18])).
contract_provenance('c023_2024_main_00303','doc_ocs_023_2024',paragraphs([303])).
contract_provenance_page('c023_2024_main_00303','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00304','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá').
clause_of('c023_2024_main_00304','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',304,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá').
contract_source_location('doc_ocs_023_2024',304,pages([18])).
contract_provenance('c023_2024_main_00304','doc_ocs_023_2024',paragraphs([304])).
contract_provenance_page('c023_2024_main_00304','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00305','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer G').
clause_of('c023_2024_main_00305','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',305,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer G').
contract_source_location('doc_ocs_023_2024',305,pages([18])).
contract_provenance('c023_2024_main_00305','doc_ocs_023_2024',paragraphs([305])).
contract_provenance_page('c023_2024_main_00305','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00306','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','tempo. 1 /2 /0').
clause_of('c023_2024_main_00306','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',306,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','tempo. 1 /2 /0').
contract_source_location('doc_ocs_023_2024',306,pages([18])).
contract_provenance('c023_2024_main_00306','doc_ocs_023_2024',paragraphs([306])).
contract_provenance_page('c023_2024_main_00306','doc_ocs_023_2024',pages([18])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00307','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c023_2024_main_00307','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',307,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_023_2024',307,pages([19])).
contract_provenance('c023_2024_main_00307','doc_ocs_023_2024',paragraphs([307])).
contract_provenance_page('c023_2024_main_00307','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00308','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a').
clause_of('c023_2024_main_00308','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',308,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a').
contract_source_location('doc_ocs_023_2024',308,pages([19])).
contract_provenance('c023_2024_main_00308','doc_ocs_023_2024',paragraphs([308])).
contract_provenance_page('c023_2024_main_00308','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00309','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','DE A data de formalização jurídica deste instrumento.').
clause_of('c023_2024_main_00309','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',309,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','DE A data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_023_2024',309,pages([19])).
contract_provenance('c023_2024_main_00309','doc_ocs_023_2024',paragraphs([309])).
contract_provenance_page('c023_2024_main_00309','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00310','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c023_2024_main_00310','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',310,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_023_2024',310,pages([19])).
contract_provenance('c023_2024_main_00310','doc_ocs_023_2024',paragraphs([310])).
contract_provenance_page('c023_2024_main_00310','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00311','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','I S BN P _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES CÓ _____________________________________________________________________ SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A').
clause_of('c023_2024_main_00311','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',311,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','I S BN P _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES CÓ _____________________________________________________________________ SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A').
contract_source_location('doc_ocs_023_2024',311,pages([19])).
contract_provenance('c023_2024_main_00311','doc_ocs_023_2024',paragraphs([311])).
contract_provenance_page('c023_2024_main_00311','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00312','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
clause_of('c023_2024_main_00312','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',312,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_023_2024',312,pages([19])).
contract_provenance('c023_2024_main_00312','doc_ocs_023_2024',paragraphs([312])).
contract_provenance_page('c023_2024_main_00312','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00313','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ ________________________________ R').
clause_of('c023_2024_main_00313','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',313,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ ________________________________ R').
contract_source_location('doc_ocs_023_2024',313,pages([19])).
contract_provenance('c023_2024_main_00313','doc_ocs_023_2024',paragraphs([313])).
contract_provenance_page('c023_2024_main_00313','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00314','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO',':0 I ED').
clause_of('c023_2024_main_00314','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',314,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO',':0 I ED').
contract_source_location('doc_ocs_023_2024',314,pages([19])).
contract_provenance('c023_2024_main_00314','doc_ocs_023_2024',paragraphs([314])).
contract_provenance_page('c023_2024_main_00314','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00315','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','G').
clause_of('c023_2024_main_00315','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',315,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','G').
contract_source_location('doc_ocs_023_2024',315,pages([19])).
contract_provenance('c023_2024_main_00315','doc_ocs_023_2024',paragraphs([315])).
contract_provenance_page('c023_2024_main_00315','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_main_00316','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','1 /2 /0').
clause_of('c023_2024_main_00316','contrato_ocs_023_2024').
contract_source_unit('doc_ocs_023_2024',316,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','1 /2 /0').
contract_source_location('doc_ocs_023_2024',316,pages([19])).
contract_provenance('c023_2024_main_00316','doc_ocs_023_2024',paragraphs([316])).
contract_provenance_page('c023_2024_main_00316','doc_ocs_023_2024',pages([19])).
contract_clause('contrato_ocs_023_2024','c023_2024_et_00001','Preambulo','ANEXO I ± ESPECIFICAÇÕES TÉCNICAS').
clause_of('c023_2024_et_00001','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',1,'ANEXO I ± ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_023_2024',1,'pagina_20').
et_source_location('et_ocs_023_2024',1,pages([20])).
et_specification('et_ocs_023_2024',1,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','ANEXO I ± ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c023_2024_et_00001','et_ocs_023_2024',paragraphs([1])).
et_provenance_page('c023_2024_et_00001','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00001','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00002','Preambulo','DE A').
clause_of('c023_2024_et_00002','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',2,'DE A').
et_source_item('et_ocs_023_2024',2,'pagina_20').
et_source_location('et_ocs_023_2024',2,pages([20])).
et_specification('et_ocs_023_2024',2,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','DE A').
et_provenance('c023_2024_et_00002','et_ocs_023_2024',paragraphs([2])).
et_provenance_page('c023_2024_et_00002','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00002','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00003','ET 1','1. OBJETO').
clause_of('c023_2024_et_00003','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',3,'1. OBJETO').
et_source_item('et_ocs_023_2024',3,'1').
et_source_location('et_ocs_023_2024',3,pages([20])).
et_specification('et_ocs_023_2024',3,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1. OBJETO').
et_provenance('c023_2024_et_00003','et_ocs_023_2024',paragraphs([3])).
et_provenance_page('c023_2024_et_00003','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00003','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00004','ET 1.1','1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses). I').
clause_of('c023_2024_et_00004','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',4,'1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses). I').
et_source_item('et_ocs_023_2024',4,'1.1').
et_source_location('et_ocs_023_2024',4,pages([20])).
et_specification('et_ocs_023_2024',4,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1.1. Prestação de serviços continuados para emissão de certificados digitais de clientes e servidores, pelo prazo de 60 (sessenta meses). I').
et_provenance('c023_2024_et_00004','et_ocs_023_2024',paragraphs([4])).
et_provenance_page('c023_2024_et_00004','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00004','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00005','ET 1.2','1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços S Tabela 1- Lote I BN P Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30 CÓ').
clause_of('c023_2024_et_00005','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',5,'1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços S Tabela 1- Lote I BN P Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30 CÓ').
et_source_item('et_ocs_023_2024',5,'1.2').
et_source_location('et_ocs_023_2024',5,pages([20])).
et_specification('et_ocs_023_2024',5,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1.2. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços S Tabela 1- Lote I BN P Id Descrição do certificado Quantidade 1 Certificado digital e-Social (A1) Até 40 2 Certificado digital e-CNPJ (A3) Até 120 3 Visitas solicitadas Até 30 CÓ').
et_provenance('c023_2024_et_00005','et_ocs_023_2024',paragraphs([5])).
et_provenance_page('c023_2024_et_00005','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00005','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00006','ET 1.3','1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propósito específico 3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico').
clause_of('c023_2024_et_00006','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',6,'1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propósito específico 3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico').
et_source_item('et_ocs_023_2024',6,'1.3').
et_source_location('et_ocs_023_2024',6,pages([20])).
et_specification('et_ocs_023_2024',6,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1.3. Lote II: Certificados internacionais SSL para uso em servidores Web Tabela 2-Lote II Id Descrição do certificado Quantidade 1 Certificado digital internacional SSL OV (Organization Validation) Até 30 Wildcard 2 Certificado digital internacional SSL OV (Organization Validation) de Até 100 propósito específico 3 SAN (subject alternative name) para certificado digital Até 140 internacional SSL OV 4 Certificado digital internacional SSL EV (Extended Validation) de Até 20 propósito específico').
et_provenance('c023_2024_et_00006','et_ocs_023_2024',paragraphs([6])).
et_provenance_page('c023_2024_et_00006','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00006','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00007','ET 1.4','1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60 R').
clause_of('c023_2024_et_00007','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',7,'1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60 R').
et_source_item('et_ocs_023_2024',7,'1.4').
et_source_location('et_ocs_023_2024',7,pages([20])).
et_specification('et_ocs_023_2024',7,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1.4. Lote III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 3- Lote III Id Descrição do certificado Quantidade 1 Certificado digital e-CPF (A3) Até 1.500 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 3 Renovação de certificado digital e-CPF (A3) Até 750 4 Visitas solicitadas Até 60 R').
et_provenance('c023_2024_et_00007','et_ocs_023_2024',paragraphs([7])).
et_provenance_page('c023_2024_et_00007','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00007','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00008','ET 1.5','1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) :0 I Tabela 4- Lote IV ED Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 G 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB ¥ Sistema de Pagamentos Brasileiro (A1) Até 20 /2 5 Visitas solicitadas Até 20 /0').
clause_of('c023_2024_et_00008','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',8,'1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) :0 I Tabela 4- Lote IV ED Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 G 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB ¥ Sistema de Pagamentos Brasileiro (A1) Até 20 /2 5 Visitas solicitadas Até 20 /0').
et_source_item('et_ocs_023_2024',8,'1.5').
et_source_location('et_ocs_023_2024',8,pages([20])).
et_specification('et_ocs_023_2024',8,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1.5. Lote IV: Certificados digitais Open Finance e SPB (A1) :0 I Tabela 4- Lote IV ED Id Descrição do certificado Quantidade 1 Certificado digital SSL de Servidor ICP-Brasil (A1) Até 15 2 Certificado digital SSL de Cliente (transporte) ICP-Brasil (A1) Até 10 G 3 Certificado digital para Assinatura ICP-Brasil (A1) Até 10 4 Certificado digital SPB ¥ Sistema de Pagamentos Brasileiro (A1) Até 20 /2 5 Visitas solicitadas Até 20 /0').
et_provenance('c023_2024_et_00008','et_ocs_023_2024',paragraphs([8])).
et_provenance_page('c023_2024_et_00008','et_ocs_023_2024',pages([20])).
et_clause_scope('c023_2024_et_00008','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00009','ET 1.6','1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento ± CMP Tabela 5- Lote V Id Descrição do certificado Quantidade DE A 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10 I').
clause_of('c023_2024_et_00009','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',9,'1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento ± CMP Tabela 5- Lote V Id Descrição do certificado Quantidade DE A 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10 I').
et_source_item('et_ocs_023_2024',9,'1.6').
et_source_location('et_ocs_023_2024',9,pages([21])).
et_specification('et_ocs_023_2024',9,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1.6. Lote V: Certificados digitais padrão ICP-Brasil do Módulo de compensação de boletos de pagamento ± CMP Tabela 5- Lote V Id Descrição do certificado Quantidade DE A 1 Certificado digital Módulo de compensação de boletos de Até 20 pagamento - CMP (A1) 2 Visitas solicitadas Até 10 I').
et_provenance('c023_2024_et_00009','et_ocs_023_2024',paragraphs([9])).
et_provenance_page('c023_2024_et_00009','et_ocs_023_2024',pages([21])).
et_clause_scope('c023_2024_et_00009','noncontracted_lot_v').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00010','ET 1.7','1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços S Tabela 6 - Lote VI BN P Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 CÓ 4 Visitas solicitadas Até 10').
clause_of('c023_2024_et_00010','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',10,'1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços S Tabela 6 - Lote VI BN P Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 CÓ 4 Visitas solicitadas Até 10').
et_source_item('et_ocs_023_2024',10,'1.7').
et_source_location('et_ocs_023_2024',10,pages([21])).
et_specification('et_ocs_023_2024',10,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','1.7. Lote VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços S Tabela 6 - Lote VI BN P Id Descrição do certificado Quantidade 1 Certificado digital FGC - Fundo Garantidor de Crédito (A1) Até 20 2 Certificado digital Cadastro Positivo (A1) Até 20 3 Certificado digital Infoconv (A1) Até 20 CÓ 4 Visitas solicitadas Até 10').
et_provenance('c023_2024_et_00010','et_ocs_023_2024',paragraphs([10])).
et_provenance_page('c023_2024_et_00010','et_ocs_023_2024',pages([21])).
et_clause_scope('c023_2024_et_00010','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00011','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c023_2024_et_00011','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',11,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_023_2024',11,'2').
et_source_location('et_ocs_023_2024',11,pages([21])).
et_specification('et_ocs_023_2024',11,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c023_2024_et_00011','et_ocs_023_2024',paragraphs([11])).
et_provenance_page('c023_2024_et_00011','et_ocs_023_2024',pages([21])).
et_clause_scope('c023_2024_et_00011','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00012','ET 2.1','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro ± RJ B. São Paulo DESUL ± Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 ± São Paulo - SP C. Brasília DEREG ± Departamento de Relações com o Governo R Centro Empresarial Parque Cidade, Torre C, 12° andar :0 Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 ± I ED Brasília - DF D. Recife G DENOR ± Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem /2 Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 ± Recife - PE /0').
clause_of('c023_2024_et_00012','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',12,'2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro ± RJ B. São Paulo DESUL ± Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 ± São Paulo - SP C. Brasília DEREG ± Departamento de Relações com o Governo R Centro Empresarial Parque Cidade, Torre C, 12° andar :0 Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 ± I ED Brasília - DF D. Recife G DENOR ± Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem /2 Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 ± Recife - PE /0').
et_source_item('et_ocs_023_2024',12,'2.1').
et_source_location('et_ocs_023_2024',12,pages([21])).
et_specification('et_ocs_023_2024',12,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','2.1. Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Tabela 7- Unidades funcionais Unidades Funcionais A. Rio de Janeiro EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro ± RJ B. São Paulo DESUL ± Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510, 5º andar Vila Nova Conceição, - CEP: 04543-906 ± São Paulo - SP C. Brasília DEREG ± Departamento de Relações com o Governo R Centro Empresarial Parque Cidade, Torre C, 12° andar :0 Setor Comercial Sul - SCS B, Quadra 09, Lote C - CEP: 70308-200 ± I ED Brasília - DF D. Recife G DENOR ± Departamento Regional Nordeste Rua Padre Carapuceiro 858, Boa Viagem /2 Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar CEP: 51020-280 ± Recife - PE /0').
et_provenance('c023_2024_et_00012','et_ocs_023_2024',paragraphs([12])).
et_provenance_page('c023_2024_et_00012','et_ocs_023_2024',pages([21])).
et_clause_scope('c023_2024_et_00012','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00013','ET 2.2','2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
clause_of('c023_2024_et_00013','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',13,'2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
et_source_item('et_ocs_023_2024',13,'2.2').
et_source_location('et_ocs_023_2024',13,pages([22])).
et_specification('et_ocs_023_2024',13,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','2.2. Durante a vigência do CONTRATO o BNDES poderá alterar o endereço de suas unidades funcionais dentro do mesmo município, sem prejuízo ao serviço de emissão de certificados prestado pela CONTRATADA.').
et_provenance('c023_2024_et_00013','et_ocs_023_2024',paragraphs([13])).
et_provenance_page('c023_2024_et_00013','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00013','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00014','ET 3','3. DESCRIÇÃO DO OBJETO DE A').
clause_of('c023_2024_et_00014','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',14,'3. DESCRIÇÃO DO OBJETO DE A').
et_source_item('et_ocs_023_2024',14,'3').
et_source_location('et_ocs_023_2024',14,pages([22])).
et_specification('et_ocs_023_2024',14,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3. DESCRIÇÃO DO OBJETO DE A').
et_provenance('c023_2024_et_00014','et_ocs_023_2024',paragraphs([14])).
et_provenance_page('c023_2024_et_00014','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00014','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00015','ET 3.1','3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem. I S').
clause_of('c023_2024_et_00015','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',15,'3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem. I S').
et_source_item('et_ocs_023_2024',15,'3.1').
et_source_location('et_ocs_023_2024',15,pages([22])).
et_specification('et_ocs_023_2024',15,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.1. Nessa especificação, a expressão certificado tipo A1, ou simplesmente A1, se refere a certificados assinados que ficam armazenados no próprio computador. Já os certificados tipo A3, ou simplesmente A3, se referem a certificados assinados que ficam armazenados em mídias portáteis, como tokens USB ou nuvem. I S').
et_provenance('c023_2024_et_00015','et_ocs_023_2024',paragraphs([15])).
et_provenance_page('c023_2024_et_00015','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00015','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00016','ET 3.2','3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão.').
clause_of('c023_2024_et_00016','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',16,'3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão.').
et_source_item('et_ocs_023_2024',16,'3.2').
et_source_location('et_ocs_023_2024',16,pages([22])).
et_specification('et_ocs_023_2024',16,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.2. Para efeitos dessa especificação, os certificados tipo A1 possuem validade de 1 (um) BN P ano e certificados tipo A3 possuem validade de 3 (três) anos a partir da sua emissão.').
et_provenance('c023_2024_et_00016','et_ocs_023_2024',paragraphs([16])).
et_provenance_page('c023_2024_et_00016','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00016','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00017','ET 3.3','3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços CÓ').
clause_of('c023_2024_et_00017','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',17,'3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços CÓ').
et_source_item('et_ocs_023_2024',17,'3.3').
et_source_location('et_ocs_023_2024',17,pages([22])).
et_specification('et_ocs_023_2024',17,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3. Lote I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços CÓ').
et_provenance('c023_2024_et_00017','et_ocs_023_2024',paragraphs([17])).
et_provenance_page('c023_2024_et_00017','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00017','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00018','ET 3.3.1','3.3.1. Certificado digital e-Social (A1)').
clause_of('c023_2024_et_00018','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',18,'3.3.1. Certificado digital e-Social (A1)').
et_source_item('et_ocs_023_2024',18,'3.3.1').
et_source_location('et_ocs_023_2024',18,pages([22])).
et_specification('et_ocs_023_2024',18,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.1. Certificado digital e-Social (A1)').
et_provenance('c023_2024_et_00018','et_ocs_023_2024',paragraphs([18])).
et_provenance_page('c023_2024_et_00018','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00018','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00019','ET 3.3.1.1','3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil;').
clause_of('c023_2024_et_00019','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',19,'3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil;').
et_source_item('et_ocs_023_2024',19,'3.3.1.1').
et_source_location('et_ocs_023_2024',19,pages([22])).
et_specification('et_ocs_023_2024',19,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.1.1. Certificados digitais de pessoa jurídica para uso com o e-Social ± Sistema de Escrituração Digital das Obrigações Fiscais, Previdenciárias e Trabalhistas, tipo A1, padrão ICP-Brasil;').
et_provenance('c023_2024_et_00019','et_ocs_023_2024',paragraphs([19])).
et_provenance_page('c023_2024_et_00019','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00019','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00020','ET 3.3.1.2','3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação do e-Social´1.').
clause_of('c023_2024_et_00020','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',20,'3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação do e-Social´1.').
et_source_item('et_ocs_023_2024',20,'3.3.1.2').
et_source_location('et_ocs_023_2024',20,pages([22])).
et_specification('et_ocs_023_2024',20,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.1.2. O Certificado Digital deve atender às especificações do ³Manual de Orientação do e-Social´1.').
et_provenance('c023_2024_et_00020','et_ocs_023_2024',paragraphs([20])).
et_provenance_page('c023_2024_et_00020','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00020','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00021','ET 3.3.2','3.3.2. Certificado digital e-CNPJ (A3)').
clause_of('c023_2024_et_00021','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',21,'3.3.2. Certificado digital e-CNPJ (A3)').
et_source_item('et_ocs_023_2024',21,'3.3.2').
et_source_location('et_ocs_023_2024',21,pages([22])).
et_specification('et_ocs_023_2024',21,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.2. Certificado digital e-CNPJ (A3)').
et_provenance('c023_2024_et_00021','et_ocs_023_2024',paragraphs([21])).
et_provenance_page('c023_2024_et_00021','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00021','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00022','ET 3.3.2.1','3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil;').
clause_of('c023_2024_et_00022','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',22,'3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil;').
et_source_item('et_ocs_023_2024',22,'3.3.2.1').
et_source_location('et_ocs_023_2024',22,pages([22])).
et_specification('et_ocs_023_2024',22,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.2.1. Certificados digitais de cliente pessoa jurídica, tipo A3, padrão ICP-Brasil;').
et_provenance('c023_2024_et_00022','et_ocs_023_2024',paragraphs([22])).
et_provenance_page('c023_2024_et_00022','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00022','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00023','ET 3.3.2.2','3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
clause_of('c023_2024_et_00023','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',23,'3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_source_item('et_ocs_023_2024',23,'3.3.2.2').
et_source_location('et_ocs_023_2024',23,pages([22])).
et_specification('et_ocs_023_2024',23,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.2.2. Cada certificado e-CNPJ, padrão ICP-Brasil, deverá ser fornecido em um token USB com garantia de 3 (três) anos e o respectivo software de funcionamento para Windows 10 e Windows 11, ou superior, de 32 e 64 bits (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_provenance('c023_2024_et_00023','et_ocs_023_2024',paragraphs([23])).
et_provenance_page('c023_2024_et_00023','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00023','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00024','ET 3.3.2.3','3.3.2.3. Gestão dos tokens no BNDES').
clause_of('c023_2024_et_00024','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',24,'3.3.2.3. Gestão dos tokens no BNDES').
et_source_item('et_ocs_023_2024',24,'3.3.2.3').
et_source_location('et_ocs_023_2024',24,pages([22])).
et_specification('et_ocs_023_2024',24,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.2.3. Gestão dos tokens no BNDES').
et_provenance('c023_2024_et_00024','et_ocs_023_2024',paragraphs([24])).
et_provenance_page('c023_2024_et_00024','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00024','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00025','ET 3.3.2.3.1','3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9. R :0 I ED').
clause_of('c023_2024_et_00025','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',25,'3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9. R :0 I ED').
et_source_item('et_ocs_023_2024',25,'3.3.2.3.1').
et_source_location('et_ocs_023_2024',25,pages([22])).
et_specification('et_ocs_023_2024',25,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.2.3.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9. R :0 I ED').
et_provenance('c023_2024_et_00025','et_ocs_023_2024',paragraphs([25])).
et_provenance_page('c023_2024_et_00025','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00025','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00026','ET 3.3.3','3.3.3. Visitas solicitadas').
clause_of('c023_2024_et_00026','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',26,'3.3.3. Visitas solicitadas').
et_source_item('et_ocs_023_2024',26,'3.3.3').
et_source_location('et_ocs_023_2024',26,pages([22])).
et_specification('et_ocs_023_2024',26,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.3. Visitas solicitadas').
et_provenance('c023_2024_et_00026','et_ocs_023_2024',paragraphs([26])).
et_provenance_page('c023_2024_et_00026','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00026','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00027','ET 3.3.3.1','3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, G a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. /2 /0 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
clause_of('c023_2024_et_00027','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',27,'3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, G a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. /2 /0 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
et_source_item('et_ocs_023_2024',27,'3.3.3.1').
et_source_location('et_ocs_023_2024',27,pages([22])).
et_specification('et_ocs_023_2024',27,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.3.3.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, G a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. /2 /0 https://www.gov.br/esocial/pt-br/documentacao-tecnica/manuais/mos-s-1-1.pdf').
et_provenance('c023_2024_et_00027','et_ocs_023_2024',paragraphs([27])).
et_provenance_page('c023_2024_et_00027','et_ocs_023_2024',pages([22])).
et_clause_scope('c023_2024_et_00027','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00028','ET 3.4','3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
clause_of('c023_2024_et_00028','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',28,'3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
et_source_item('et_ocs_023_2024',28,'3.4').
et_source_location('et_ocs_023_2024',28,pages([23])).
et_specification('et_ocs_023_2024',28,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4. Lote II: Certificados internacionais SSL para uso em servidores Web').
et_provenance('c023_2024_et_00028','et_ocs_023_2024',paragraphs([28])).
et_provenance_page('c023_2024_et_00028','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00028','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00029','ET 3.4.1','3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores;').
clause_of('c023_2024_et_00029','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',29,'3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores;').
et_source_item('et_ocs_023_2024',29,'3.4.1').
et_source_location('et_ocs_023_2024',29,pages([23])).
et_specification('et_ocs_023_2024',29,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.1. Os certificados devem possuir criptografia de 256 bits e chave RSA de 2048 bits e serem instaláveis em quantidade ilimitada de servidores;').
et_provenance('c023_2024_et_00029','et_ocs_023_2024',paragraphs([29])).
et_provenance_page('c023_2024_et_00029','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00029','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00030','ET 3.4.2','3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que DE A seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis.').
clause_of('c023_2024_et_00030','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',30,'3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que DE A seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis.').
et_source_item('et_ocs_023_2024',30,'3.4.2').
et_source_location('et_ocs_023_2024',30,pages([23])).
et_specification('et_ocs_023_2024',30,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.2. Os Certificados Digitais devem ser emitidos por uma Autoridade Certificadora que DE A seja reconhecida, por padrão, sem a necessidade de nenhuma intervenção manual do usuário com navegadores de mercado, utilizados em computadores e dispositivos móveis.').
et_provenance('c023_2024_et_00030','et_ocs_023_2024',paragraphs([30])).
et_provenance_page('c023_2024_et_00030','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00030','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00031','ET 3.4.3','3.4.3. Certificado digital internacional SSL OV Wildcard I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado.').
clause_of('c023_2024_et_00031','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',31,'3.4.3. Certificado digital internacional SSL OV Wildcard I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado.').
et_source_item('et_ocs_023_2024',31,'3.4.3').
et_source_location('et_ocs_023_2024',31,pages([23])).
et_specification('et_ocs_023_2024',31,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.3. Certificado digital internacional SSL OV Wildcard I 3.4.3.1. O certificado digital deverá ser internacional OV (Organization Validation), tipo S BN P Wildcard, que permita a certificação de uma quantidade ilimitada de subdomínios de um único domínio, com apenas um certificado.').
et_provenance('c023_2024_et_00031','et_ocs_023_2024',paragraphs([31])).
et_provenance_page('c023_2024_et_00031','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00031','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00032','ET 3.4.4','3.4.4. Certificado digital internacional SSL OV de propósito específico CÓ').
clause_of('c023_2024_et_00032','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',32,'3.4.4. Certificado digital internacional SSL OV de propósito específico CÓ').
et_source_item('et_ocs_023_2024',32,'3.4.4').
et_source_location('et_ocs_023_2024',32,pages([23])).
et_specification('et_ocs_023_2024',32,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.4. Certificado digital internacional SSL OV de propósito específico CÓ').
et_provenance('c023_2024_et_00032','et_ocs_023_2024',paragraphs([32])).
et_provenance_page('c023_2024_et_00032','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00032','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00033','ET 3.4.4.1','3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br.').
clause_of('c023_2024_et_00033','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',33,'3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br.').
et_source_item('et_ocs_023_2024',33,'3.4.4.1').
et_source_location('et_ocs_023_2024',33,pages([23])).
et_specification('et_ocs_023_2024',33,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.4.1. O certificado digital deverá ser internacional SSL OV, de propósito específico, para atender domínios específicos, como por exemplo, bndes.gov.br.').
et_provenance('c023_2024_et_00033','et_ocs_023_2024',paragraphs([33])).
et_provenance_page('c023_2024_et_00033','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00033','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00034','ET 3.4.4.2','3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional.').
clause_of('c023_2024_et_00034','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',34,'3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional.').
et_source_item('et_ocs_023_2024',34,'3.4.4.2').
et_source_location('et_ocs_023_2024',34,pages([23])).
et_specification('et_ocs_023_2024',34,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.4.2. Todo certificado emitido deve possuir, por padrão, um SAN (Subject Alternative Name) com o mesmo CN do certificado, sem a necessidade de aquisição de um SAN adicional.').
et_provenance('c023_2024_et_00034','et_ocs_023_2024',paragraphs([34])).
et_provenance_page('c023_2024_et_00034','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00034','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00035','ET 3.4.4.3','3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado;').
clause_of('c023_2024_et_00035','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',35,'3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado;').
et_source_item('et_ocs_023_2024',35,'3.4.4.3').
et_source_location('et_ocs_023_2024',35,pages([23])).
et_specification('et_ocs_023_2024',35,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.4.3. Os certificados internacionais de propósito específico devem permitir a inclusão de nomes adicionais (SAN - Subject Alternative Name), conforme item 3.4.5, que serão informados pelo BNDES no momento do pedido do certificado;').
et_provenance('c023_2024_et_00035','et_ocs_023_2024',paragraphs([35])).
et_provenance_page('c023_2024_et_00035','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00035','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00036','ET 3.4.5','3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV').
clause_of('c023_2024_et_00036','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',36,'3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV').
et_source_item('et_ocs_023_2024',36,'3.4.5').
et_source_location('et_ocs_023_2024',36,pages([23])).
et_specification('et_ocs_023_2024',36,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.5. SAN (Subject Alternative Name) para certificado digital internacional SSL OV').
et_provenance('c023_2024_et_00036','et_ocs_023_2024',paragraphs([36])).
et_provenance_page('c023_2024_et_00036','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00036','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00037','ET 3.4.5.1','3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4').
clause_of('c023_2024_et_00037','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',37,'3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4').
et_source_item('et_ocs_023_2024',37,'3.4.5.1').
et_source_location('et_ocs_023_2024',37,pages([23])).
et_specification('et_ocs_023_2024',37,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.5.1. A contratada deve disponibilizar ao BNDES a opção de adicionar nomes SAN (Subject Alternative Name) nos pedidos dos certificados internacionais SSL OV de propósito específico, definidos no item 3.4.4').
et_provenance('c023_2024_et_00037','et_ocs_023_2024',paragraphs([37])).
et_provenance_page('c023_2024_et_00037','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00037','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00038','ET 3.4.5.2','3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado;').
clause_of('c023_2024_et_00038','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',38,'3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado;').
et_source_item('et_ocs_023_2024',38,'3.4.5.2').
et_source_location('et_ocs_023_2024',38,pages([23])).
et_specification('et_ocs_023_2024',38,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.5.2. Assim, para um dado pedido desse tipo de certificado, o custo do pedido deverá corresponder ao custo do certificado SSL base (item 3.4.4), adicionado do custo combinado da quantidade de SAN (item 3.4.5) adicionais solicitados pelo BNDES para inclusão no respectivo certificado;').
et_provenance('c023_2024_et_00038','et_ocs_023_2024',paragraphs([38])).
et_provenance_page('c023_2024_et_00038','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00038','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00039','ET 3.4.6','3.4.6. Certificado digital internacional SSL EV de propósito específico R').
clause_of('c023_2024_et_00039','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',39,'3.4.6. Certificado digital internacional SSL EV de propósito específico R').
et_source_item('et_ocs_023_2024',39,'3.4.6').
et_source_location('et_ocs_023_2024',39,pages([23])).
et_specification('et_ocs_023_2024',39,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.6. Certificado digital internacional SSL EV de propósito específico R').
et_provenance('c023_2024_et_00039','et_ocs_023_2024',paragraphs([39])).
et_provenance_page('c023_2024_et_00039','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00039','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00040','ET 3.4.6.1','3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :0 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser I ED internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo;').
clause_of('c023_2024_et_00040','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',40,'3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :0 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser I ED internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo;').
et_source_item('et_ocs_023_2024',40,'3.4.6.1').
et_source_location('et_ocs_023_2024',40,pages([23])).
et_specification('et_ocs_023_2024',40,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.6.1. O certificado digital será utilizado para Front-End do Open Finance Brasil, em :0 geral páginas Web, com uso de TLS, que são acessados pelo usuário final. Deverá ser I ED internacional EV (extended validation), de acordo com as especificações contidas no portal do Open Finance Brasil2 ou documentação que vier a sucedê-lo;').
et_provenance('c023_2024_et_00040','et_ocs_023_2024',paragraphs([40])).
et_provenance_page('c023_2024_et_00040','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00040','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00041','ET 3.4.6.2','3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados G em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
clause_of('c023_2024_et_00041','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',41,'3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados G em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_source_item('et_ocs_023_2024',41,'3.4.6.2').
et_source_location('et_ocs_023_2024',41,pages([23])).
et_specification('et_ocs_023_2024',41,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.4.6.2. O certificado digital deve ser compatível com navegadores de mercado, utilizados G em computadores e dispositivos móveis, para viabilizar um canal seguro para o usuário final no ato de autenticação e uso dos serviços; /2 Item 5.2.4 https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_provenance('c023_2024_et_00041','et_ocs_023_2024',paragraphs([41])).
et_provenance_page('c023_2024_et_00041','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00041','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00042','ET 5.2','5.2.-Certificados-ICP-Brasil').
clause_of('c023_2024_et_00042','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',42,'5.2.-Certificados-ICP-Brasil').
et_source_item('et_ocs_023_2024',42,'5.2').
et_source_location('et_ocs_023_2024',42,pages([23])).
et_specification('et_ocs_023_2024',42,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.-Certificados-ICP-Brasil').
et_provenance('c023_2024_et_00042','et_ocs_023_2024',paragraphs([42])).
et_provenance_page('c023_2024_et_00042','et_ocs_023_2024',pages([23])).
et_clause_scope('c023_2024_et_00042','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00043','ET 3.5','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
clause_of('c023_2024_et_00043','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',43,'3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
et_source_item('et_ocs_023_2024',43,'3.5').
et_source_location('et_ocs_023_2024',43,pages([24])).
et_specification('et_ocs_023_2024',43,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF)').
et_provenance('c023_2024_et_00043','et_ocs_023_2024',paragraphs([43])).
et_provenance_page('c023_2024_et_00043','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00043','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00044','ET 3.5.1','3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3); DE A').
clause_of('c023_2024_et_00044','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',44,'3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3); DE A').
et_source_item('et_ocs_023_2024',44,'3.5.1').
et_source_location('et_ocs_023_2024',44,pages([24])).
et_specification('et_ocs_023_2024',44,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.1. Nessa categoria encontram-se os tipos de certificados digitais e-CPF (A3) e e-CPF em nuvem (A3); DE A').
et_provenance('c023_2024_et_00044','et_ocs_023_2024',paragraphs([44])).
et_provenance_page('c023_2024_et_00044','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00044','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00045','ET 3.5.2','3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES; I').
clause_of('c023_2024_et_00045','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',45,'3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES; I').
et_source_item('et_ocs_023_2024',45,'3.5.2').
et_source_location('et_ocs_023_2024',45,pages([24])).
et_specification('et_ocs_023_2024',45,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES; I').
et_provenance('c023_2024_et_00045','et_ocs_023_2024',paragraphs([45])).
et_provenance_page('c023_2024_et_00045','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00045','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00046','ET 3.5.3','3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits S BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
clause_of('c023_2024_et_00046','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',46,'3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits S BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_source_item('et_ocs_023_2024',46,'3.5.3').
et_source_location('et_ocs_023_2024',46,pages([24])).
et_specification('et_ocs_023_2024',46,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.3. Certificados emitidos devem atender o padrão ICP-Brasil e possuir garantia de 3 (três) anos de funcionamento com Windows 10 e Windows 11, ou superior, de 32 e 64 bits S BN P (drivers, bibliotecas CSP e PKCS#11 e utilitários de gerenciamento de certificados).').
et_provenance('c023_2024_et_00046','et_ocs_023_2024',paragraphs([46])).
et_provenance_page('c023_2024_et_00046','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00046','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00047','ET 3.5.4','3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI. CÓ').
clause_of('c023_2024_et_00047','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',47,'3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI. CÓ').
et_source_item('et_ocs_023_2024',47,'3.5.4').
et_source_location('et_ocs_023_2024',47,pages([24])).
et_specification('et_ocs_023_2024',47,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.4. Deverá ser suportada a Interface de Programação de Aplicativos Criptográficos para assinaturas através do Microsoft CryptoAPI. CÓ').
et_provenance('c023_2024_et_00047','et_ocs_023_2024',paragraphs([47])).
et_provenance_page('c023_2024_et_00047','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00047','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00048','ET 3.5.5','3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas.').
clause_of('c023_2024_et_00048','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',48,'3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas.').
et_source_item('et_ocs_023_2024',48,'3.5.5').
et_source_location('et_ocs_023_2024',48,pages([24])).
et_specification('et_ocs_023_2024',48,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.5. O certificado digital de cliente pessoa física (e-CPF) não devem possuir limites de assinaturas digitais realizadas.').
et_provenance('c023_2024_et_00048','et_ocs_023_2024',paragraphs([48])).
et_provenance_page('c023_2024_et_00048','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00048','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00049','ET 3.5.6','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
clause_of('c023_2024_et_00049','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',49,'3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
et_source_item('et_ocs_023_2024',49,'3.5.6').
et_source_location('et_ocs_023_2024',49,pages([24])).
et_specification('et_ocs_023_2024',49,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
et_provenance('c023_2024_et_00049','et_ocs_023_2024',paragraphs([49])).
et_provenance_page('c023_2024_et_00049','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00049','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00050','ET 3.5.6.1','3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais;').
clause_of('c023_2024_et_00050','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',50,'3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais;').
et_source_item('et_ocs_023_2024',50,'3.5.6.1').
et_source_location('et_ocs_023_2024',50,pages([24])).
et_specification('et_ocs_023_2024',50,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais;').
et_provenance('c023_2024_et_00050','et_ocs_023_2024',paragraphs([50])).
et_provenance_page('c023_2024_et_00050','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00050','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00051','ET 3.5.6.2','3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação;').
clause_of('c023_2024_et_00051','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',51,'3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação;').
et_source_item('et_ocs_023_2024',51,'3.5.6.2').
et_source_location('et_ocs_023_2024',51,pages([24])).
et_specification('et_ocs_023_2024',51,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação;').
et_provenance('c023_2024_et_00051','et_ocs_023_2024',paragraphs([51])).
et_provenance_page('c023_2024_et_00051','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00051','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00052','ET 3.5.6.3','3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS);').
clause_of('c023_2024_et_00052','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',52,'3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS);').
et_source_item('et_ocs_023_2024',52,'3.5.6.3').
et_source_location('et_ocs_023_2024',52,pages([24])).
et_specification('et_ocs_023_2024',52,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.6.3. Os certificados devem ficar disponível ao usuário 24 horas por dia, 7 dias por semana, podendo ser acessados em smartphone (Android e iOS) ou computador (Windows e MacOS);').
et_provenance('c023_2024_et_00052','et_ocs_023_2024',paragraphs([52])).
et_provenance_page('c023_2024_et_00052','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00052','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00053','ET 3.5.6.4','3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares;').
clause_of('c023_2024_et_00053','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',53,'3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares;').
et_source_item('et_ocs_023_2024',53,'3.5.6.4').
et_source_location('et_ocs_023_2024',53,pages([24])).
et_specification('et_ocs_023_2024',53,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.6.4. A CONTRATADA deve disponibilizar todos os softwares necessários para uso do serviço de certificados digitais em nuvem, oferecendo guias de instalação, configuração e uso desses softwares;').
et_provenance('c023_2024_et_00053','et_ocs_023_2024',paragraphs([53])).
et_provenance_page('c023_2024_et_00053','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00053','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00054','ET 3.5.7','3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens.').
clause_of('c023_2024_et_00054','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',54,'3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens.').
et_source_item('et_ocs_023_2024',54,'3.5.7').
et_source_location('et_ocs_023_2024',54,pages([24])).
et_specification('et_ocs_023_2024',54,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens.').
et_provenance('c023_2024_et_00054','et_ocs_023_2024',paragraphs([54])).
et_provenance_page('c023_2024_et_00054','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00054','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00055','ET 3.5.8','3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou R por videoconferência. :0 I').
clause_of('c023_2024_et_00055','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',55,'3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou R por videoconferência. :0 I').
et_source_item('et_ocs_023_2024',55,'3.5.8').
et_source_location('et_ocs_023_2024',55,pages([24])).
et_specification('et_ocs_023_2024',55,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.8. Sempre que possível, os certificados digitais deverão ser emitidos por site web ou R por videoconferência. :0 I').
et_provenance('c023_2024_et_00055','et_ocs_023_2024',paragraphs([55])).
et_provenance_page('c023_2024_et_00055','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00055','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00056','ET 3.5.9','3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a ED Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em G qualquer uma das unidades funcionais do BNDES listadas no item 2.').
clause_of('c023_2024_et_00056','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',56,'3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a ED Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em G qualquer uma das unidades funcionais do BNDES listadas no item 2.').
et_source_item('et_ocs_023_2024',56,'3.5.9').
et_source_location('et_ocs_023_2024',56,pages([24])).
et_specification('et_ocs_023_2024',56,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a ED Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em G qualquer uma das unidades funcionais do BNDES listadas no item 2.').
et_provenance('c023_2024_et_00056','et_ocs_023_2024',paragraphs([56])).
et_provenance_page('c023_2024_et_00056','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00056','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00057','ET 3.5.9.1','3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. /0').
clause_of('c023_2024_et_00057','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',57,'3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. /0').
et_source_item('et_ocs_023_2024',57,'3.5.9.1').
et_source_location('et_ocs_023_2024',57,pages([24])).
et_specification('et_ocs_023_2024',57,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.9.1. A Contratada deverá permitir o agendamento por ambiente Web para /2 atendimento nos seus postos de atendimento. /0').
et_provenance('c023_2024_et_00057','et_ocs_023_2024',paragraphs([57])).
et_provenance_page('c023_2024_et_00057','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_et_00057','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00058','ET 3.5.9.1','3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
clause_of('c023_2024_et_00058','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',58,'3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
et_source_item('et_ocs_023_2024',58,'3.5.9.1').
et_source_location('et_ocs_023_2024',58,pages([25])).
et_specification('et_ocs_023_2024',58,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.9.1. Na ocasião do atendimento presencial, em loja ou no BNDES, o processo de emissão deve ser finalizado com a entrega do token físico ao usuário, contendo o certificado pronto para uso.').
et_provenance('c023_2024_et_00058','et_ocs_023_2024',paragraphs([58])).
et_provenance_page('c023_2024_et_00058','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00058','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00059','ET 3.5.9.2','3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a DE A prestação do serviço no prazo contratado e sem custos adicionais para o BNDES.').
clause_of('c023_2024_et_00059','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',59,'3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a DE A prestação do serviço no prazo contratado e sem custos adicionais para o BNDES.').
et_source_item('et_ocs_023_2024',59,'3.5.9.2').
et_source_location('et_ocs_023_2024',59,pages([25])).
et_specification('et_ocs_023_2024',59,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.9.2. Essas visitas técnicas presenciais aqui mencionadas não serão consideradas ³visitas solicitadas´ pelo BNDES e devem ser executadas pela Contratada para garantir a DE A prestação do serviço no prazo contratado e sem custos adicionais para o BNDES.').
et_provenance('c023_2024_et_00059','et_ocs_023_2024',paragraphs([59])).
et_provenance_page('c023_2024_et_00059','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00059','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00060','ET 3.5.10','3.5.10.Renovação de certificado digital e-CPF (A3) I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na S BN P emissão do certificado.').
clause_of('c023_2024_et_00060','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',60,'3.5.10.Renovação de certificado digital e-CPF (A3) I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na S BN P emissão do certificado.').
et_source_item('et_ocs_023_2024',60,'3.5.10').
et_source_location('et_ocs_023_2024',60,pages([25])).
et_specification('et_ocs_023_2024',60,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.10.Renovação de certificado digital e-CPF (A3) I 3.5.10.1. A renovação de certificado digital ocorrerá somente durante a vigência contratual e a renovação contemplará uma nova validade pelo mesmo prazo definido na S BN P emissão do certificado.').
et_provenance('c023_2024_et_00060','et_ocs_023_2024',paragraphs([60])).
et_provenance_page('c023_2024_et_00060','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00060','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00061','ET 3.5.10.2','3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada. CÓ').
clause_of('c023_2024_et_00061','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',61,'3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada. CÓ').
et_source_item('et_ocs_023_2024',61,'3.5.10.2').
et_source_location('et_ocs_023_2024',61,pages([25])).
et_specification('et_ocs_023_2024',61,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.10.2. Somente serão solicitadas renovações de certificados emitidos previamente pela própria Contratada. CÓ').
et_provenance('c023_2024_et_00061','et_ocs_023_2024',paragraphs([61])).
et_provenance_page('c023_2024_et_00061','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00061','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00062','ET 3.5.10.3','3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário.').
clause_of('c023_2024_et_00062','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',62,'3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário.').
et_source_item('et_ocs_023_2024',62,'3.5.10.3').
et_source_location('et_ocs_023_2024',62,pages([25])).
et_specification('et_ocs_023_2024',62,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.10.3. A renovação dos certificados digitais e-CPF (A3) deverá, preferencialmente, não demandar um novo fornecimento de dispositivo token USB, aproveitando o mesmo token do usuário.').
et_provenance('c023_2024_et_00062','et_ocs_023_2024',paragraphs([62])).
et_provenance_page('c023_2024_et_00062','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00062','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00063','ET 3.5.10.4','3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
clause_of('c023_2024_et_00063','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',63,'3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
et_source_item('et_ocs_023_2024',63,'3.5.10.4').
et_source_location('et_ocs_023_2024',63,pages([25])).
et_specification('et_ocs_023_2024',63,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
et_provenance('c023_2024_et_00063','et_ocs_023_2024',paragraphs([63])).
et_provenance_page('c023_2024_et_00063','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00063','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00064','ET 3.5.11','3.5.11.Gestão dos tokens no BNDES').
clause_of('c023_2024_et_00064','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',64,'3.5.11.Gestão dos tokens no BNDES').
et_source_item('et_ocs_023_2024',64,'3.5.11').
et_source_location('et_ocs_023_2024',64,pages([25])).
et_specification('et_ocs_023_2024',64,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.11.Gestão dos tokens no BNDES').
et_provenance('c023_2024_et_00064','et_ocs_023_2024',paragraphs([64])).
et_provenance_page('c023_2024_et_00064','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00064','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00065','ET 3.5.11.1','3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
clause_of('c023_2024_et_00065','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',65,'3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
et_source_item('et_ocs_023_2024',65,'3.5.11.1').
et_source_location('et_ocs_023_2024',65,pages([25])).
et_specification('et_ocs_023_2024',65,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.11.1. Visando promover a emissão remota dos certificados via web ou por videoconferência, a Contratada poderá manter, a seu critério, durante a vigência contratual, um estoque de tokens novos sob a guarda do BNDES. A gestão desse tokens será conforme o estabelecido no item 3.9.').
et_provenance('c023_2024_et_00065','et_ocs_023_2024',paragraphs([65])).
et_provenance_page('c023_2024_et_00065','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00065','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00066','ET 3.5.12','3.5.12. Visitas solicitadas').
clause_of('c023_2024_et_00066','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',66,'3.5.12. Visitas solicitadas').
et_source_item('et_ocs_023_2024',66,'3.5.12').
et_source_location('et_ocs_023_2024',66,pages([25])).
et_specification('et_ocs_023_2024',66,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.12. Visitas solicitadas').
et_provenance('c023_2024_et_00066','et_ocs_023_2024',paragraphs([66])).
et_provenance_page('c023_2024_et_00066','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00066','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00067','ET 3.5.12.1','3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
clause_of('c023_2024_et_00067','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',67,'3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_source_item('et_ocs_023_2024',67,'3.5.12.1').
et_source_location('et_ocs_023_2024',67,pages([25])).
et_specification('et_ocs_023_2024',67,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.5.12.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_provenance('c023_2024_et_00067','et_ocs_023_2024',paragraphs([67])).
et_provenance_page('c023_2024_et_00067','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00067','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00068','ET 3.6','3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
clause_of('c023_2024_et_00068','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',68,'3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
et_source_item('et_ocs_023_2024',68,'3.6').
et_source_location('et_ocs_023_2024',68,pages([25])).
et_specification('et_ocs_023_2024',68,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6. Lote IV: Certificados digitais (A1) Open Finance e SPB').
et_provenance('c023_2024_et_00068','et_ocs_023_2024',paragraphs([68])).
et_provenance_page('c023_2024_et_00068','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00068','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00069','ET 3.6.1','3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil R').
clause_of('c023_2024_et_00069','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',69,'3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil R').
et_source_item('et_ocs_023_2024',69,'3.6.1').
et_source_location('et_ocs_023_2024',69,pages([25])).
et_specification('et_ocs_023_2024',69,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.1. Certificado digital (A1) de Servidor Open Finance ICP-Brasil R').
et_provenance('c023_2024_et_00069','et_ocs_023_2024',paragraphs([69])).
et_provenance_page('c023_2024_et_00069','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00069','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00070','ET 3.6.1.1','3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :0 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open I ED Finance Brasil3 ou documentação que vier a sucedê-lo.').
clause_of('c023_2024_et_00070','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',70,'3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :0 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open I ED Finance Brasil3 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_023_2024',70,'3.6.1.1').
et_source_location('et_ocs_023_2024',70,pages([25])).
et_specification('et_ocs_023_2024',70,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.1.1. Certificado digital de servidor para o Open Finance Brasil, tipo A1, emitido em :0 hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open I ED Finance Brasil3 ou documentação que vier a sucedê-lo.').
et_provenance('c023_2024_et_00070','et_ocs_023_2024',paragraphs([70])).
et_provenance_page('c023_2024_et_00070','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00070','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00071','ET 3.6.2','3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil G /2 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
clause_of('c023_2024_et_00071','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',71,'3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil G /2 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_source_item('et_ocs_023_2024',71,'3.6.2').
et_source_location('et_ocs_023_2024',71,pages([25])).
et_specification('et_ocs_023_2024',71,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.2. Certificado digital (A1) de Cliente Open Finance ICP-Brasil G /2 item 5.2.1 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0# /0').
et_provenance('c023_2024_et_00071','et_ocs_023_2024',paragraphs([71])).
et_provenance_page('c023_2024_et_00071','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00071','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00072','ET 5.2','5.2.-Certificados-ICP-Brasil').
clause_of('c023_2024_et_00072','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',72,'5.2.-Certificados-ICP-Brasil').
et_source_item('et_ocs_023_2024',72,'5.2').
et_source_location('et_ocs_023_2024',72,pages([25])).
et_specification('et_ocs_023_2024',72,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.-Certificados-ICP-Brasil').
et_provenance('c023_2024_et_00072','et_ocs_023_2024',paragraphs([72])).
et_provenance_page('c023_2024_et_00072','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_et_00072','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00073','ET 3.6.2.1','3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
clause_of('c023_2024_et_00073','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',73,'3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_023_2024',73,'3.6.2.1').
et_source_location('et_ocs_023_2024',73,pages([26])).
et_specification('et_ocs_023_2024',73,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.2.1. Certificado digital de Aplicação Cliente, tipo A1, emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil4 ou documentação que vier a sucedê-lo.').
et_provenance('c023_2024_et_00073','et_ocs_023_2024',paragraphs([73])).
et_provenance_page('c023_2024_et_00073','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00073','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00074','ET 3.6.3','3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil DE A').
clause_of('c023_2024_et_00074','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',74,'3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil DE A').
et_source_item('et_ocs_023_2024',74,'3.6.3').
et_source_location('et_ocs_023_2024',74,pages([26])).
et_specification('et_ocs_023_2024',74,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.3. Certificado digital (A1) para Assinatura Open Finance ICP-Brasil DE A').
et_provenance('c023_2024_et_00074','et_ocs_023_2024',paragraphs([74])).
et_provenance_page('c023_2024_et_00074','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00074','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00075','ET 3.6.3.1','3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo.').
clause_of('c023_2024_et_00075','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',75,'3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_023_2024',75,'3.6.3.1').
et_source_location('et_ocs_023_2024',75,pages([26])).
et_specification('et_ocs_023_2024',75,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.3.1. Certificado digital para assinatura do payload através do JWS (JSON Web Signature), tipo A1 emitido em hierarquia válida da ICP-Brasil, conforme especificações vigentes no portal do Open Finance Brasil5 ou documentação que vier a sucedê-lo.').
et_provenance('c023_2024_et_00075','et_ocs_023_2024',paragraphs([75])).
et_provenance_page('c023_2024_et_00075','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00075','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00076','ET 3.6.4','3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil;').
clause_of('c023_2024_et_00076','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',76,'3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil;').
et_source_item('et_ocs_023_2024',76,'3.6.4').
et_source_location('et_ocs_023_2024',76,pages([26])).
et_specification('et_ocs_023_2024',76,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.4. Certificado digital SPB ± Sistema de Pagamentos Brasileiro (A1) I S BN P 3.6.4.1. Certificados digitais de servidor de ambiente de produção, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da ICP- Brasil;').
et_provenance('c023_2024_et_00076','et_ocs_023_2024',paragraphs([76])).
et_provenance_page('c023_2024_et_00076','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00076','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00077','ET 3.6.4.2','3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil;').
clause_of('c023_2024_et_00077','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',77,'3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil;').
et_source_item('et_ocs_023_2024',77,'3.6.4.2').
et_source_location('et_ocs_023_2024',77,pages([26])).
et_specification('et_ocs_023_2024',77,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.4.2. Certificados digitais de servidor de ambiente de homologação, para uso com o SPB ± Sistema de Pagamentos Brasileiro, tipo A1 emitido em hierarquia válida e atual da CÓ ICP-Brasil;').
et_provenance('c023_2024_et_00077','et_ocs_023_2024',paragraphs([77])).
et_provenance_page('c023_2024_et_00077','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00077','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00078','ET 3.6.4.3','3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo.').
clause_of('c023_2024_et_00078','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',78,'3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo.').
et_source_item('et_ocs_023_2024',78,'3.6.4.3').
et_source_location('et_ocs_023_2024',78,pages([26])).
et_specification('et_ocs_023_2024',78,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.4.3. O Certificado Digital deve atender às especificações da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informações presentes no Manual de Segurança da SFN6 e no Manual de Redes da RSFN7 ou documentação que vier a sucedê-lo.').
et_provenance('c023_2024_et_00078','et_ocs_023_2024',paragraphs([78])).
et_provenance_page('c023_2024_et_00078','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00078','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00079','ET 3.6.5','3.6.5. Visitas solicitadas').
clause_of('c023_2024_et_00079','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',79,'3.6.5. Visitas solicitadas').
et_source_item('et_ocs_023_2024',79,'3.6.5').
et_source_location('et_ocs_023_2024',79,pages([26])).
et_specification('et_ocs_023_2024',79,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.5. Visitas solicitadas').
et_provenance('c023_2024_et_00079','et_ocs_023_2024',paragraphs([79])).
et_provenance_page('c023_2024_et_00079','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00079','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00080','ET 3.6.5.1','3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
clause_of('c023_2024_et_00080','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',80,'3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_source_item('et_ocs_023_2024',80,'3.6.5.1').
et_source_location('et_ocs_023_2024',80,pages([26])).
et_specification('et_ocs_023_2024',80,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.6.5.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10.').
et_provenance('c023_2024_et_00080','et_ocs_023_2024',paragraphs([80])).
et_provenance_page('c023_2024_et_00080','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00080','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00081','ET 3.7','3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP').
clause_of('c023_2024_et_00081','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',81,'3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP').
et_source_item('et_ocs_023_2024',81,'3.7').
et_source_location('et_ocs_023_2024',81,pages([26])).
et_specification('et_ocs_023_2024',81,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.7. Lote V: Certificados digitais (A1) Módulo de compensação de boletos de pagamento - CMP').
et_provenance('c023_2024_et_00081','et_ocs_023_2024',paragraphs([81])).
et_provenance_page('c023_2024_et_00081','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00081','noncontracted_lot_v').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00082','ET 3.7.1','3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil;').
clause_of('c023_2024_et_00082','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',82,'3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil;').
et_source_item('et_ocs_023_2024',82,'3.7.1').
et_source_location('et_ocs_023_2024',82,pages([26])).
et_specification('et_ocs_023_2024',82,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.7.1. Certificados digitais de servidor para uso no Módulo de compensação de boletos de pagamento, criado no âmbito do projeto de Modernização da liquidação da cobrança e operado pela Nuclea (antiga Câmara Interbancária de Pagamentos - CIP). Devem ser do tipo A1 e emitidos em hierarquia válida e atual da ICP-Brasil;').
et_provenance('c023_2024_et_00082','et_ocs_023_2024',paragraphs([82])).
et_provenance_page('c023_2024_et_00082','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00082','noncontracted_lot_v').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00083','ET 3.7.2','3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação R de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara :0 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. I ED G Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c023_2024_et_00083','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',83,'3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação R de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara :0 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. I ED G Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_023_2024',83,'3.7.2').
et_source_location('et_ocs_023_2024',83,pages([26])).
et_specification('et_ocs_023_2024',83,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.7.2. O Certificado digital deve estar em conformidade com TODAS as exigências técnicas e operacionais do Manual de Integração e Segurança ± Módulo de compensação R de boletos de pagamento CMP ± em sua última versão, da Nuclea (antiga Câmara :0 Interbancária de Pagamentos ± CIP) ou em manual que vier a sucedê-lo. I ED G Item 5.2.2 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c023_2024_et_00083','et_ocs_023_2024',paragraphs([83])).
et_provenance_page('c023_2024_et_00083','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00083','noncontracted_lot_v').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00084','ET 5.2','5.2.-Certificados-ICP-Brasil /2 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
clause_of('c023_2024_et_00084','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',84,'5.2.-Certificados-ICP-Brasil /2 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_source_item('et_ocs_023_2024',84,'5.2').
et_source_location('et_ocs_023_2024',84,pages([26])).
et_specification('et_ocs_023_2024',84,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.-Certificados-ICP-Brasil /2 Item 5.2.3 do endereço https://openfinancebrasil.atlassian.net/wiki/spaces/OF/pages/82313425/PT+Padr+o+de+Certificados+Open+Finance+Brasil+2.0#').
et_provenance('c023_2024_et_00084','et_ocs_023_2024',paragraphs([84])).
et_provenance_page('c023_2024_et_00084','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00084','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00085','ET 5.2','5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf /0 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual_de_Redes_do_SFN_Ver_9.2.pdf').
clause_of('c023_2024_et_00085','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',85,'5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf /0 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual_de_Redes_do_SFN_Ver_9.2.pdf').
et_source_item('et_ocs_023_2024',85,'5.2').
et_source_location('et_ocs_023_2024',85,pages([26])).
et_specification('et_ocs_023_2024',85,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.-Certificados-ICP-Brasil https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual%20de%20Seguran%C3%A7a%20do%20SFN-v5_05.pdf /0 https://www.bcb.gov.br/content/estabilidadefinanceira/cedsfn/Manual_de_Redes_do_SFN_Ver_9.2.pdf').
et_provenance('c023_2024_et_00085','et_ocs_023_2024',paragraphs([85])).
et_provenance_page('c023_2024_et_00085','et_ocs_023_2024',pages([26])).
et_clause_scope('c023_2024_et_00085','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00086','ET 5.2','mu Classificagdo: Documento Ostensivo (Lei n® 13.303/2016)').
clause_of('c023_2024_et_00086','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',86,'mu Classificagdo: Documento Ostensivo (Lei n® 13.303/2016)').
et_source_item('et_ocs_023_2024',86,'pagina_27').
et_source_location('et_ocs_023_2024',86,pages([27])).
et_specification('et_ocs_023_2024',86,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','mu Classificagdo: Documento Ostensivo (Lei n® 13.303/2016)').
et_provenance('c023_2024_et_00086','et_ocs_023_2024',paragraphs([86])).
et_provenance_page('c023_2024_et_00086','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00086','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00087','ET 3.7.3','3.7.3. Visitas solicitadas').
clause_of('c023_2024_et_00087','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',87,'3.7.3. Visitas solicitadas').
et_source_item('et_ocs_023_2024',87,'3.7.3').
et_source_location('et_ocs_023_2024',87,pages([27])).
et_specification('et_ocs_023_2024',87,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.7.3. Visitas solicitadas').
et_provenance('c023_2024_et_00087','et_ocs_023_2024',paragraphs([87])).
et_provenance_page('c023_2024_et_00087','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00087','noncontracted_lot_v').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00088','ET 3.7.3.1','3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10.').
clause_of('c023_2024_et_00088','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',88,'3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10.').
et_source_item('et_ocs_023_2024',88,'3.7.3.1').
et_source_location('et_ocs_023_2024',88,pages([27])).
et_specification('et_ocs_023_2024',88,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.7.3.1. Nas emiss6es dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realizagao de visitas técnicas presenciais para atendimento de seus usuarios. Essas visitas solicitadas devem ser realizadas conforme o __ item 3.10.').
et_provenance('c023_2024_et_00088','et_ocs_023_2024',paragraphs([88])).
et_provenance_page('c023_2024_et_00088','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00088','noncontracted_lot_v').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00089','ET 3.8','3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos').
clause_of('c023_2024_et_00089','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',89,'3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos').
et_source_item('et_ocs_023_2024',89,'3.8').
et_source_location('et_ocs_023_2024',89,pages([27])).
et_specification('et_ocs_023_2024',89,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8. Lote VI - Certificados digitais padrao ICP-Brasil (A1) servidores e servigos').
et_provenance('c023_2024_et_00089','et_ocs_023_2024',paragraphs([89])).
et_provenance_page('c023_2024_et_00089','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00089','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00090','ET 3.8.1','3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
clause_of('c023_2024_et_00090','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',90,'3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
et_source_item('et_ocs_023_2024',90,'3.8.1').
et_source_location('et_ocs_023_2024',90,pages([27])).
et_specification('et_ocs_023_2024',90,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.1. Certificado digital FGC - Fundo Garantidor de Crédito (A1)').
et_provenance('c023_2024_et_00090','et_ocs_023_2024',paragraphs([90])).
et_provenance_page('c023_2024_et_00090','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00090','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00091','ET 3.8.1.1','3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil);').
clause_of('c023_2024_et_00091','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',91,'3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil);').
et_source_item('et_ocs_023_2024',91,'3.8.1.1').
et_source_location('et_ocs_023_2024',91,pages([27])).
et_specification('et_ocs_023_2024',91,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.1.1. Certificados digitais de cliente e servidor para ambiente de produgao ou homologac¢ao, do tipo A1, emitido em hierarquia valida e atual da ICP-Brasil e campo obrigatoério SERIALNUMBER contendo 0 CNPJ do BNDES para utilizagao nas integragdes com o FGC e€ o BB (Banco do Brasil);').
et_provenance('c023_2024_et_00091','et_ocs_023_2024',paragraphs([91])).
et_provenance_page('c023_2024_et_00091','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00091','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00092','ET 3.8.1.2','3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigées” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los:').
clause_of('c023_2024_et_00092','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',92,'3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigées” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los:').
et_source_item('et_ocs_023_2024',92,'3.8.1.2').
et_source_location('et_ocs_023_2024',92,pages([27])).
et_specification('et_ocs_023_2024',92,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.1.2. O Certificado Digital deve atender as especificagdes do “Manual Operacional e Técnico para o Censo”, “Manual Operacional e Técnico para o Contribuigées” e “Manual para Instituigao Associada para a integracao com o BB”, definidos pelo FGC e pelo BB, disponiveis no portal do FGC a seguir, ou outros que venham a substitui-los:').
et_provenance('c023_2024_et_00092','et_ocs_023_2024',paragraphs([92])).
et_provenance_page('c023_2024_et_00092','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00092','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00093','ET 3.8.1.2','EGC-Censo® FGC-Contribuigées? FGC-BB"°').
clause_of('c023_2024_et_00093','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',93,'EGC-Censo® FGC-Contribuigées? FGC-BB"°').
et_source_item('et_ocs_023_2024',93,'pagina_27').
et_source_location('et_ocs_023_2024',93,pages([27])).
et_specification('et_ocs_023_2024',93,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','EGC-Censo® FGC-Contribuigées? FGC-BB"°').
et_provenance('c023_2024_et_00093','et_ocs_023_2024',paragraphs([93])).
et_provenance_page('c023_2024_et_00093','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00093','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00094','ET 3.8.2','3.8.2. Certificado digital Cadastro Positivo (A1)').
clause_of('c023_2024_et_00094','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',94,'3.8.2. Certificado digital Cadastro Positivo (A1)').
et_source_item('et_ocs_023_2024',94,'3.8.2').
et_source_location('et_ocs_023_2024',94,pages([27])).
et_specification('et_ocs_023_2024',94,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.2. Certificado digital Cadastro Positivo (A1)').
et_provenance('c023_2024_et_00094','et_ocs_023_2024',paragraphs([94])).
et_provenance_page('c023_2024_et_00094','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00094','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00095','ET 3.8.2.1','3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil;').
clause_of('c023_2024_et_00095','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',95,'3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil;').
et_source_item('et_ocs_023_2024',95,'3.8.2.1').
et_source_location('et_ocs_023_2024',95,pages([27])).
et_specification('et_ocs_023_2024',95,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.2.1. Certificados digitais de servidor para uso no Cadastro Positivo, operado pela Nuclea (antiga Camara Interbancaria de Pagamentos - CIP), tipo A1, padrao ICP-Brasil;').
et_provenance('c023_2024_et_00095','et_ocs_023_2024',paragraphs([95])).
et_provenance_page('c023_2024_et_00095','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00095','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00096','ET 3.8.2.2','3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”;').
clause_of('c023_2024_et_00096','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',96,'3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”;').
et_source_item('et_ocs_023_2024',96,'3.8.2.2').
et_source_location('et_ocs_023_2024',96,pages([27])).
et_specification('et_ocs_023_2024',96,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.2.2. O Certificado Digital deve atender as especificagdes da RSFN (Rede do Sistema Financeiro Nacional) definidas pelo Banco Central, conforme informagées presentes no “Manual de Seguranga da RSFN”;').
et_provenance('c023_2024_et_00096','et_ocs_023_2024',paragraphs([96])).
et_provenance_page('c023_2024_et_00096','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00096','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00097','ET 3.8.2.3','3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é€ parte integrante da Nuclea.').
clause_of('c023_2024_et_00097','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',97,'3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é€ parte integrante da Nuclea.').
et_source_item('et_ocs_023_2024',97,'3.8.2.3').
et_source_location('et_ocs_023_2024',97,pages([27])).
et_specification('et_ocs_023_2024',97,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.2.3. O Certificado digital deve estar em conformidade com TODAS as exigéncias técnicas e operacionais do manual técnico da Camara de Cessao de Crédito - C3 - em sua Ultima versao. A C3 é€ parte integrante da Nuclea.').
et_provenance('c023_2024_et_00097','et_ocs_023_2024',paragraphs([97])).
et_provenance_page('c023_2024_et_00097','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00097','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00098','ET 3.8.3','3.8.3. Certificado digital Infoconv (A1)').
clause_of('c023_2024_et_00098','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',98,'3.8.3. Certificado digital Infoconv (A1)').
et_source_item('et_ocs_023_2024',98,'3.8.3').
et_source_location('et_ocs_023_2024',98,pages([27])).
et_specification('et_ocs_023_2024',98,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.3. Certificado digital Infoconv (A1)').
et_provenance('c023_2024_et_00098','et_ocs_023_2024',paragraphs([98])).
et_provenance_page('c023_2024_et_00098','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00098','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00099','ET 3.8.3.1','3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servicgo Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informagdes para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil;').
clause_of('c023_2024_et_00099','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',99,'3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servicgo Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informagdes para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil;').
et_source_item('et_ocs_023_2024',99,'3.8.3.1').
et_source_location('et_ocs_023_2024',99,pages([27])).
et_specification('et_ocs_023_2024',99,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.3.1. Certificados digitais de servidor para uso por empresas ou orgaos da administragao publica, que assinam contratos com a Receita Federal e com o Servicgo Federal de Processamento de Dados (SERPRO), para utilizarem o Sistema de Informagdes para Convenentes via WebServices (INFOCONV), tipo A1, padrao ICP- Brasil;').
et_provenance('c023_2024_et_00099','et_ocs_023_2024',paragraphs([99])).
et_provenance_page('c023_2024_et_00099','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00099','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00100','ET 3.8.3.1','® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf').
clause_of('c023_2024_et_00100','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',100,'® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf').
et_source_item('et_ocs_023_2024',100,'pagina_27').
et_source_location('et_ocs_023_2024',100,pages([27])).
et_specification('et_ocs_023_2024',100,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','® https://fgc.org.br/backend/upload/media/arquivos/Associadas/CENSO/manualoperacionaletecnicocenso-v111.pdf').
et_provenance('c023_2024_et_00100','et_ocs_023_2024',paragraphs([100])).
et_provenance_page('c023_2024_et_00100','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00100','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00101','ET 3.8.3.1','9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf').
clause_of('c023_2024_et_00101','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',101,'9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf').
et_source_item('et_ocs_023_2024',101,'pagina_27').
et_source_location('et_ocs_023_2024',101,pages([27])).
et_specification('et_ocs_023_2024',101,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9 https://fgc.org. br/backend/upload/media/arquivos/Associadas/Contribuicoes/manualoperacionaletecnicocontribuicoes-v17.pdf').
et_provenance('c023_2024_et_00101','et_ocs_023_2024',paragraphs([101])).
et_provenance_page('c023_2024_et_00101','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00101','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00102','ET 3.8.3.1','10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf').
clause_of('c023_2024_et_00102','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',102,'10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf').
et_source_item('et_ocs_023_2024',102,'pagina_27').
et_source_location('et_ocs_023_2024',102,pages([27])).
et_specification('et_ocs_023_2024',102,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','10 https://fgc.org.br/backend/upload/media/arquivos/Associadas/Contribuicoes/manual-para-instituicao-associada-v 10-publicado- em-20211207.pdf').
et_provenance('c023_2024_et_00102','et_ocs_023_2024',paragraphs([102])).
et_provenance_page('c023_2024_et_00102','et_ocs_023_2024',pages([27])).
et_clause_scope('c023_2024_et_00102','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00103','ET 3.8.3.2','3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. DE A').
clause_of('c023_2024_et_00103','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',103,'3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. DE A').
et_source_item('et_ocs_023_2024',103,'3.8.3.2').
et_source_location('et_ocs_023_2024',103,pages([28])).
et_specification('et_ocs_023_2024',103,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.3.2. O Certificado Digital deve atender às especificações do Manual Técnico do Sistema de Informações para Convenentes via WebService definidas pelo SERPRO e RFB. DE A').
et_provenance('c023_2024_et_00103','et_ocs_023_2024',paragraphs([103])).
et_provenance_page('c023_2024_et_00103','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00103','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00104','ET 3.8.4','3.8.4. Visitas solicitadas').
clause_of('c023_2024_et_00104','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',104,'3.8.4. Visitas solicitadas').
et_source_item('et_ocs_023_2024',104,'3.8.4').
et_source_location('et_ocs_023_2024',104,pages([28])).
et_specification('et_ocs_023_2024',104,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.4. Visitas solicitadas').
et_provenance('c023_2024_et_00104','et_ocs_023_2024',paragraphs([104])).
et_provenance_page('c023_2024_et_00104','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00104','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00105','ET 3.8.4.1','3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P').
clause_of('c023_2024_et_00105','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',105,'3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P').
et_source_item('et_ocs_023_2024',105,'3.8.4.1').
et_source_location('et_ocs_023_2024',105,pages([28])).
et_specification('et_ocs_023_2024',105,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.8.4.1. Nas emissões dos certificados desse lote, o BNDES pode solicitar, a seu critério, a realização de visitas técnicas presenciais para atendimento de seus usuários. Essas visitas solicitadas devem ser realizadas conforme o item 3.10. I S BN P').
et_provenance('c023_2024_et_00105','et_ocs_023_2024',paragraphs([105])).
et_provenance_page('c023_2024_et_00105','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00105','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00106','ET 3.9','3.9. Funcionamento e garantia dos tokens para certificados A3').
clause_of('c023_2024_et_00106','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',106,'3.9. Funcionamento e garantia dos tokens para certificados A3').
et_source_item('et_ocs_023_2024',106,'3.9').
et_source_location('et_ocs_023_2024',106,pages([28])).
et_specification('et_ocs_023_2024',106,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9. Funcionamento e garantia dos tokens para certificados A3').
et_provenance('c023_2024_et_00106','et_ocs_023_2024',paragraphs([106])).
et_provenance_page('c023_2024_et_00106','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00106','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00107','ET 3.9.1','3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato CÓ').
clause_of('c023_2024_et_00107','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',107,'3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato CÓ').
et_source_item('et_ocs_023_2024',107,'3.9.1').
et_source_location('et_ocs_023_2024',107,pages([28])).
et_specification('et_ocs_023_2024',107,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.1. Os tokens (mídia física) necessários para o armazenamento dos certificados A3 podem ser enviados para o gestor do Contrato do BNDES após a assinatura do contrato CÓ').
et_provenance('c023_2024_et_00107','et_ocs_023_2024',paragraphs([107])).
et_provenance_page('c023_2024_et_00107','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00107','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00108','ET 3.9.2','3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais.').
clause_of('c023_2024_et_00108','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',108,'3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais.').
et_source_item('et_ocs_023_2024',108,'3.9.2').
et_source_location('et_ocs_023_2024',108,pages([28])).
et_specification('et_ocs_023_2024',108,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.2. Esse quantitativo será utilizado para emissão de certificados digitais pela Web ou por videoconferência e visa diminuir o número de visitas necessárias para a emissão dos certificados digitais.').
et_provenance('c023_2024_et_00108','et_ocs_023_2024',paragraphs([108])).
et_provenance_page('c023_2024_et_00108','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00108','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00109','ET 3.9.3','3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens.').
clause_of('c023_2024_et_00109','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',109,'3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens.').
et_source_item('et_ocs_023_2024',109,'3.9.3').
et_source_location('et_ocs_023_2024',109,pages([28])).
et_specification('et_ocs_023_2024',109,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.3. O gestor do Contrato do BNDES e o preposto da Contratada poderão acordar a quantidade e a forma de envio e recebimento dos tokens.').
et_provenance('c023_2024_et_00109','et_ocs_023_2024',paragraphs([109])).
et_provenance_page('c023_2024_et_00109','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00109','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00110','ET 3.9.4','3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada.').
clause_of('c023_2024_et_00110','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',110,'3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada.').
et_source_item('et_ocs_023_2024',110,'3.9.4').
et_source_location('et_ocs_023_2024',110,pages([28])).
et_specification('et_ocs_023_2024',110,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.4. As despesas de envio ou recolhimento dos tokens serão de responsabilidade da Contratada.').
et_provenance('c023_2024_et_00110','et_ocs_023_2024',paragraphs([110])).
et_provenance_page('c023_2024_et_00110','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00110','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00111','ET 3.9.5','3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES.').
clause_of('c023_2024_et_00111','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',111,'3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES.').
et_source_item('et_ocs_023_2024',111,'3.9.5').
et_source_location('et_ocs_023_2024',111,pages([28])).
et_specification('et_ocs_023_2024',111,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.5. Caso ocorra falha no processo de emissão ou armazenamento do certificado no token, poderá ser necessária a emissão de outro certificado ou o consumo de um outro token, de acordo com o tipo de falha ocorrida. Exceto em casos de mau uso, a contratada deve garantir a execução do serviço de emissão, contornando as eventuais falhas, sem custos adicionais ao BNDES.').
et_provenance('c023_2024_et_00111','et_ocs_023_2024',paragraphs([111])).
et_provenance_page('c023_2024_et_00111','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00111','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00112','ET 3.9.6','3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido.').
clause_of('c023_2024_et_00112','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',112,'3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido.').
et_source_item('et_ocs_023_2024',112,'3.9.6').
et_source_location('et_ocs_023_2024',112,pages([28])).
et_specification('et_ocs_023_2024',112,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.6. O BNDES efetuará o pagamento do valor contratado do respectivo serviço somente após a conclusão de todo o processo de emissão e armazenamento com sucesso do certificado no token fornecido.').
et_provenance('c023_2024_et_00112','et_ocs_023_2024',paragraphs([112])).
et_provenance_page('c023_2024_et_00112','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00112','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00113','ET 3.9.7','3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
clause_of('c023_2024_et_00113','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',113,'3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
et_source_item('et_ocs_023_2024',113,'3.9.7').
et_source_location('et_ocs_023_2024',113,pages([28])).
et_specification('et_ocs_023_2024',113,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.7. Ao final do contrato, os tokens não utilizados poderão ser recolhidos pela Contratada.').
et_provenance('c023_2024_et_00113','et_ocs_023_2024',paragraphs([113])).
et_provenance_page('c023_2024_et_00113','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00113','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00114','ET 3.9.8','3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los.').
clause_of('c023_2024_et_00114','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',114,'3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los.').
et_source_item('et_ocs_023_2024',114,'3.9.8').
et_source_location('et_ocs_023_2024',114,pages([28])).
et_specification('et_ocs_023_2024',114,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.8. Não havendo o recolhimento dos tokens pela Contratada até o 30º dia corrido após o encerramento do contrato, o BNDES irá fazer o descarte dos equipamentos da forma que entender ser a mais ecologicamente possível, podendo inclusive reutilizá-los.').
et_provenance('c023_2024_et_00114','et_ocs_023_2024',paragraphs([114])).
et_provenance_page('c023_2024_et_00114','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00114','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00115','ET 3.9.9','3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas R de uso de PIN sem bloquear o respectivo PIN. :0 I ED').
clause_of('c023_2024_et_00115','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',115,'3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas R de uso de PIN sem bloquear o respectivo PIN. :0 I ED').
et_source_item('et_ocs_023_2024',115,'3.9.9').
et_source_location('et_ocs_023_2024',115,pages([28])).
et_specification('et_ocs_023_2024',115,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.9. A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas R de uso de PIN sem bloquear o respectivo PIN. :0 I ED').
et_provenance('c023_2024_et_00115','et_ocs_023_2024',paragraphs([115])).
et_provenance_page('c023_2024_et_00115','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00115','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00116','ET 3.9.10','3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK.').
clause_of('c023_2024_et_00116','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',116,'3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK.').
et_source_item('et_ocs_023_2024',116,'3.9.10').
et_source_location('et_ocs_023_2024',116,pages([28])).
et_specification('et_ocs_023_2024',116,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.10.A solução deverá permitir um número mínimo de 5 (cinco) tentativas consecutivas de uso de PUK sem bloquear o respectivo PUK.').
et_provenance('c023_2024_et_00116','et_ocs_023_2024',paragraphs([116])).
et_provenance_page('c023_2024_et_00116','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00116','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00117','ET 3.9.11','3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução G de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2').
clause_of('c023_2024_et_00117','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',117,'3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução G de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2').
et_source_item('et_ocs_023_2024',117,'3.9.11').
et_source_location('et_ocs_023_2024',117,pages([28])).
et_specification('et_ocs_023_2024',117,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.11.A Contratada deverá homologar previamente, junto às equipes do BNDES, a solução G de token e o software específico para funcionamento com as estações de trabalho do BNDES, em até 5 (cinco) dias úteis após a solicitação do BNDES. /2').
et_provenance('c023_2024_et_00117','et_ocs_023_2024',paragraphs([117])).
et_provenance_page('c023_2024_et_00117','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00117','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00118','ET 3.9.11.1','3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados. /0').
clause_of('c023_2024_et_00118','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',118,'3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados. /0').
et_source_item('et_ocs_023_2024',118,'3.9.11.1').
et_source_location('et_ocs_023_2024',118,pages([28])).
et_specification('et_ocs_023_2024',118,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.11.1. A Contratada deverá priorizar, durante toda a vigência do contrato, a utilização do mesmo modelo de token e software homologados. /0').
et_provenance('c023_2024_et_00118','et_ocs_023_2024',paragraphs([118])).
et_provenance_page('c023_2024_et_00118','et_ocs_023_2024',pages([28])).
et_clause_scope('c023_2024_et_00118','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00119','ET 3.9.11.2','3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
clause_of('c023_2024_et_00119','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',119,'3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
et_source_item('et_ocs_023_2024',119,'3.9.11.2').
et_source_location('et_ocs_023_2024',119,pages([29])).
et_specification('et_ocs_023_2024',119,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.11.2. Qualquer alteração na solução de hardware e software somente será aceita com uma nova homologação da solução de software e hardware junto às equipes do BNDES.').
et_provenance('c023_2024_et_00119','et_ocs_023_2024',paragraphs([119])).
et_provenance_page('c023_2024_et_00119','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00119','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00120','ET 3.9.12','3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para DE A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento.').
clause_of('c023_2024_et_00120','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',120,'3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para DE A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento.').
et_source_item('et_ocs_023_2024',120,'3.9.12').
et_source_location('et_ocs_023_2024',120,pages([29])).
et_specification('et_ocs_023_2024',120,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para DE A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento.').
et_provenance('c023_2024_et_00120','et_ocs_023_2024',paragraphs([120])).
et_provenance_page('c023_2024_et_00120','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00120','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00121','ET 3.9.13','3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P').
clause_of('c023_2024_et_00121','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',121,'3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P').
et_source_item('et_ocs_023_2024',121,'3.9.13').
et_source_location('et_ocs_023_2024',121,pages([29])).
et_specification('et_ocs_023_2024',121,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.13.A garantia deverá ser de, no mínimo, 3 (três) anos contra defeitos de hardware ou I software para tokens dos certificados digitais tipo A3 (Lotes I e III), a contar do recebimento S feito pelo BNDES. BN P').
et_provenance('c023_2024_et_00121','et_ocs_023_2024',paragraphs([121])).
et_provenance_page('c023_2024_et_00121','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00121','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00122','ET 3.9.14','3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. CÓ').
clause_of('c023_2024_et_00122','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',122,'3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. CÓ').
et_source_item('et_ocs_023_2024',122,'3.9.14').
et_source_location('et_ocs_023_2024',122,pages([29])).
et_specification('et_ocs_023_2024',122,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.9.14.Caso o token necessite ser substituído ou apresente erro que comprometa o funcionamento do certificado ali armazenado, um novo token com certificado deverá ser fornecido, no prazo de até 10 (dez) dias corridos, a partir da data da notificação do BNDES, sem qualquer custo. CÓ').
et_provenance('c023_2024_et_00122','et_ocs_023_2024',paragraphs([122])).
et_provenance_page('c023_2024_et_00122','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00122','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00123','ET 3.10','3.10. Visitas solicitadas pelo BNDES').
clause_of('c023_2024_et_00123','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',123,'3.10. Visitas solicitadas pelo BNDES').
et_source_item('et_ocs_023_2024',123,'3.10').
et_source_location('et_ocs_023_2024',123,pages([29])).
et_specification('et_ocs_023_2024',123,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10. Visitas solicitadas pelo BNDES').
et_provenance('c023_2024_et_00123','et_ocs_023_2024',paragraphs([123])).
et_provenance_page('c023_2024_et_00123','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00123','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00124','ET 3.10.1','3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil.').
clause_of('c023_2024_et_00124','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',124,'3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil.').
et_source_item('et_ocs_023_2024',124,'3.10.1').
et_source_location('et_ocs_023_2024',124,pages([29])).
et_specification('et_ocs_023_2024',124,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.1.As visitas explicitamente solicitadas pelo BNDES objetivam validar presencialmente a documentação para a emissão de certificados digitais padrão ICP-Brasil.').
et_provenance('c023_2024_et_00124','et_ocs_023_2024',paragraphs([124])).
et_provenance_page('c023_2024_et_00124','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00124','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00125','ET 3.10.2','3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia.').
clause_of('c023_2024_et_00125','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',125,'3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia.').
et_source_item('et_ocs_023_2024',125,'3.10.2').
et_source_location('et_ocs_023_2024',125,pages([29])).
et_specification('et_ocs_023_2024',125,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.2.Não há relação de número de visitas e certificados, podendo em uma mesma visita serem validadas várias emissões de certificados como, por exemplo, emissão de certificados e-CNPJ(A3) para 3 empresas do BNDES com 3 cópias de cada certificado, totalizando 9 certificados em uma visita. Essas emissões são sequenciais em um único momento do dia.').
et_provenance('c023_2024_et_00125','et_ocs_023_2024',paragraphs([125])).
et_provenance_page('c023_2024_et_00125','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00125','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00126','ET 3.10.3','3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local).').
clause_of('c023_2024_et_00126','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',126,'3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local).').
et_source_item('et_ocs_023_2024',126,'3.10.3').
et_source_location('et_ocs_023_2024',126,pages([29])).
et_specification('et_ocs_023_2024',126,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.3.As visitas deverão ser realizadas no prazo de até 5 (cinco) dias úteis contados a partir da data de solicitação do BNDES, em qualquer uma das unidades funcionais do BNDES listadas no item 2 ou, em casos de exceção, previstos apenas para a alta administração do BNDES (Presidência e Diretoria), em outros endereços localizados nas capitais do Rio de Janeiro, São Paulo, Recife e Brasília, para entrega dos tokens e a emissão dos certificados digitais. As visitas devem ser realizadas em dias úteis entre 9:00h e 18:00h (horário local).').
et_provenance('c023_2024_et_00126','et_ocs_023_2024',paragraphs([126])).
et_provenance_page('c023_2024_et_00126','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00126','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00127','ET 3.10.4','3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar.').
clause_of('c023_2024_et_00127','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',127,'3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar.').
et_source_item('et_ocs_023_2024',127,'3.10.4').
et_source_location('et_ocs_023_2024',127,pages([29])).
et_specification('et_ocs_023_2024',127,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.4.As visitas solicitadas podem ser demandadas somente pelo gestor do contrato no BNDES ou por quem este indicar.').
et_provenance('c023_2024_et_00127','et_ocs_023_2024',paragraphs([127])).
et_provenance_page('c023_2024_et_00127','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00127','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00128','ET 3.10.5','3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido: R :0').
clause_of('c023_2024_et_00128','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',128,'3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido: R :0').
et_source_item('et_ocs_023_2024',128,'3.10.5').
et_source_location('et_ocs_023_2024',128,pages([29])).
et_specification('et_ocs_023_2024',128,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.5.As visitas somente serão demandadas pelo BNDES em casos de exceção, devendo o BNDES seguir a seguinte lista de prioridades para a validação da documentação e assinatura do pedido: R :0').
et_provenance('c023_2024_et_00128','et_ocs_023_2024',paragraphs([128])).
et_provenance_page('c023_2024_et_00128','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00128','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00129','ET 3.10.5.1','3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. I ED').
clause_of('c023_2024_et_00129','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',129,'3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. I ED').
et_source_item('et_ocs_023_2024',129,'3.10.5.1').
et_source_location('et_ocs_023_2024',129,pages([29])).
et_specification('et_ocs_023_2024',129,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.5.1. Primeiro, por assinatura por certificação digital conforme item 4.8. I ED').
et_provenance('c023_2024_et_00129','et_ocs_023_2024',paragraphs([129])).
et_provenance_page('c023_2024_et_00129','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00129','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00130','ET 3.10.5.2','3.10.5.2. Segundo, por validação por videoconferência.').
clause_of('c023_2024_et_00130','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',130,'3.10.5.2. Segundo, por validação por videoconferência.').
et_source_item('et_ocs_023_2024',130,'3.10.5.2').
et_source_location('et_ocs_023_2024',130,pages([29])).
et_specification('et_ocs_023_2024',130,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.5.2. Segundo, por validação por videoconferência.').
et_provenance('c023_2024_et_00130','et_ocs_023_2024',paragraphs([130])).
et_provenance_page('c023_2024_et_00130','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00130','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00131','ET 3.10.5.3','3.10.5.3. Por último, a opção da validação por visita presencial solicitada. G /2').
clause_of('c023_2024_et_00131','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',131,'3.10.5.3. Por último, a opção da validação por visita presencial solicitada. G /2').
et_source_item('et_ocs_023_2024',131,'3.10.5.3').
et_source_location('et_ocs_023_2024',131,pages([29])).
et_specification('et_ocs_023_2024',131,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','3.10.5.3. Por último, a opção da validação por visita presencial solicitada. G /2').
et_provenance('c023_2024_et_00131','et_ocs_023_2024',paragraphs([131])).
et_provenance_page('c023_2024_et_00131','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00131','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00132','ET 4','4. CONDIÇÕES GERAIS /0').
clause_of('c023_2024_et_00132','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',132,'4. CONDIÇÕES GERAIS /0').
et_source_item('et_ocs_023_2024',132,'4').
et_source_location('et_ocs_023_2024',132,pages([29])).
et_specification('et_ocs_023_2024',132,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4. CONDIÇÕES GERAIS /0').
et_provenance('c023_2024_et_00132','et_ocs_023_2024',paragraphs([132])).
et_provenance_page('c023_2024_et_00132','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_et_00132','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00133','ET 4.1','4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
clause_of('c023_2024_et_00133','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',133,'4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
et_source_item('et_ocs_023_2024',133,'4.1').
et_source_location('et_ocs_023_2024',133,pages([30])).
et_specification('et_ocs_023_2024',133,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.1. A solicitação de emissão dos certificados será feita ao longo da vigência do Contrato e não há garantia de solicitação para emissão de todo o quantitativo de certificados constantes nessa especificação.').
et_provenance('c023_2024_et_00133','et_ocs_023_2024',paragraphs([133])).
et_provenance_page('c023_2024_et_00133','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00133','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00134','ET 4.2','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade DE A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. I S').
clause_of('c023_2024_et_00134','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',134,'4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade DE A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. I S').
et_source_item('et_ocs_023_2024',134,'4.2').
et_source_location('et_ocs_023_2024',134,pages([30])).
et_specification('et_ocs_023_2024',134,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade DE A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. I S').
et_provenance('c023_2024_et_00134','et_ocs_023_2024',paragraphs([134])).
et_provenance_page('c023_2024_et_00134','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00134','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00135','ET 4.3','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
clause_of('c023_2024_et_00135','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',135,'4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
et_source_item('et_ocs_023_2024',135,'4.3').
et_source_location('et_ocs_023_2024',135,pages([30])).
et_specification('et_ocs_023_2024',135,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
et_provenance('c023_2024_et_00135','et_ocs_023_2024',paragraphs([135])).
et_provenance_page('c023_2024_et_00135','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00135','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00136','ET 4.4','4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de CÓ agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo.').
clause_of('c023_2024_et_00136','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',136,'4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de CÓ agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo.').
et_source_item('et_ocs_023_2024',136,'4.4').
et_source_location('et_ocs_023_2024',136,pages([30])).
et_specification('et_ocs_023_2024',136,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.4. A Contratada deverá informar ao BNDES, antecipadamente, quais os procedimentos de CÓ agendamento para validação e emissão dos certificados, seja presencial ou por videoconferências, bem como, a relação dos documentos necessários para a emissão dos certificados digitais de cada tipo.').
et_provenance('c023_2024_et_00136','et_ocs_023_2024',paragraphs([136])).
et_provenance_page('c023_2024_et_00136','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00136','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00137','ET 4.5','4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil.').
clause_of('c023_2024_et_00137','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',137,'4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil.').
et_source_item('et_ocs_023_2024',137,'4.5').
et_source_location('et_ocs_023_2024',137,pages([30])).
et_specification('et_ocs_023_2024',137,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.5. A contratada deverá emitir certificados nas cadeias de certificação em conformidade com as regras de funcionamento da ICP-Brasil estabelecidas pelo Comitê Gestor da ICP- Brasil.').
et_provenance('c023_2024_et_00137','et_ocs_023_2024',paragraphs([137])).
et_provenance_page('c023_2024_et_00137','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00137','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00138','ET 4.5.1','4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES.').
clause_of('c023_2024_et_00138','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',138,'4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES.').
et_source_item('et_ocs_023_2024',138,'4.5.1').
et_source_location('et_ocs_023_2024',138,pages([30])).
et_specification('et_ocs_023_2024',138,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.5.1. Na eventualidade de atualização das cadeias de certificados digitais que impactem o seu funcionamento, a Contratada deverá emitir os novos certificados na nova estrutura sem custo adicional para o BNDES.').
et_provenance('c023_2024_et_00138','et_ocs_023_2024',paragraphs([138])).
et_provenance_page('c023_2024_et_00138','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00138','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00139','ET 4.6','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
clause_of('c023_2024_et_00139','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',139,'4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
et_source_item('et_ocs_023_2024',139,'4.6').
et_source_location('et_ocs_023_2024',139,pages([30])).
et_specification('et_ocs_023_2024',139,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
et_provenance('c023_2024_et_00139','et_ocs_023_2024',paragraphs([139])).
et_provenance_page('c023_2024_et_00139','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00139','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00140','ET 4.6.1','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
clause_of('c023_2024_et_00140','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',140,'4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
et_source_item('et_ocs_023_2024',140,'4.6.1').
et_source_location('et_ocs_023_2024',140,pages([30])).
et_specification('et_ocs_023_2024',140,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
et_provenance('c023_2024_et_00140','et_ocs_023_2024',paragraphs([140])).
et_provenance_page('c023_2024_et_00140','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00140','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00141','ET 4.7','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. R').
clause_of('c023_2024_et_00141','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',141,'4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. R').
et_source_item('et_ocs_023_2024',141,'4.7').
et_source_location('et_ocs_023_2024',141,pages([30])).
et_specification('et_ocs_023_2024',141,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. R').
et_provenance('c023_2024_et_00141','et_ocs_023_2024',paragraphs([141])).
et_provenance_page('c023_2024_et_00141','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00141','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00142','ET 4.8','4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :0 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do I responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do ED Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. G').
clause_of('c023_2024_et_00142','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',142,'4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :0 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do I responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do ED Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. G').
et_source_item('et_ocs_023_2024',142,'4.8').
et_source_location('et_ocs_023_2024',142,pages([30])).
et_specification('et_ocs_023_2024',142,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.8. O processo de validação e a assinatura dos certificados padrão ICP-Brasil tipo (A1), :0 sempre que a legislação permitir, deve ser realizado por assinatura com e-CPF (A3) do I responsável pelo BNDES ou pelo responsável pelo BNDES perante a Receita Federal do ED Brasil, conforme o tipo de certificado, sem a necessidade de validação presencial ou por videoconferência. G').
et_provenance('c023_2024_et_00142','et_ocs_023_2024',paragraphs([142])).
et_provenance_page('c023_2024_et_00142','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00142','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00143','ET 4.9','4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2').
clause_of('c023_2024_et_00143','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',143,'4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2').
et_source_item('et_ocs_023_2024',143,'4.9').
et_source_location('et_ocs_023_2024',143,pages([30])).
et_specification('et_ocs_023_2024',143,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.9. A Contratada emitirá os certificados digitais do tipo A1, em até 5 (cinco) dias úteis após a coleta das assinaturas necessárias à emissão do certificado em questão. /2').
et_provenance('c023_2024_et_00143','et_ocs_023_2024',paragraphs([143])).
et_provenance_page('c023_2024_et_00143','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00143','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00144','ET 4.10','4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
clause_of('c023_2024_et_00144','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',144,'4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
et_source_item('et_ocs_023_2024',144,'4.10').
et_source_location('et_ocs_023_2024',144,pages([30])).
et_specification('et_ocs_023_2024',144,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
et_provenance('c023_2024_et_00144','et_ocs_023_2024',paragraphs([144])).
et_provenance_page('c023_2024_et_00144','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_et_00144','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00145','ET 4.10','execução dos serviços, tais como a validação presencial de certificados digitais nas localidades onde não dispuser dos meios necessários, sendo vedada a subcontratação total do objeto.').
clause_of('c023_2024_et_00145','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',145,'execução dos serviços, tais como a validação presencial de certificados digitais nas localidades onde não dispuser dos meios necessários, sendo vedada a subcontratação total do objeto.').
et_source_item('et_ocs_023_2024',145,'pagina_31').
et_source_location('et_ocs_023_2024',145,pages([31])).
et_specification('et_ocs_023_2024',145,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','execução dos serviços, tais como a validação presencial de certificados digitais nas localidades onde não dispuser dos meios necessários, sendo vedada a subcontratação total do objeto.').
et_provenance('c023_2024_et_00145','et_ocs_023_2024',paragraphs([145])).
et_provenance_page('c023_2024_et_00145','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00145','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00146','ET 4.11','4.11. A Contratada poderá se utilizar de Autoridades de Registro e/ou Autoridade DE A Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI ± Instituto Nacional de Tecnologia da Informação.').
clause_of('c023_2024_et_00146','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',146,'4.11. A Contratada poderá se utilizar de Autoridades de Registro e/ou Autoridade DE A Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI ± Instituto Nacional de Tecnologia da Informação.').
et_source_item('et_ocs_023_2024',146,'4.11').
et_source_location('et_ocs_023_2024',146,pages([31])).
et_specification('et_ocs_023_2024',146,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.11. A Contratada poderá se utilizar de Autoridades de Registro e/ou Autoridade DE A Certificadora, com quem possua acordos operacionais firmados para este fim, respeitadas todas as condições contratuais e a regulamentação definida pelo ITI ± Instituto Nacional de Tecnologia da Informação.').
et_provenance('c023_2024_et_00146','et_ocs_023_2024',paragraphs([146])).
et_provenance_page('c023_2024_et_00146','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00146','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00147','ET 4.12','4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão I de certificados de validade internacional. S BN P').
clause_of('c023_2024_et_00147','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',147,'4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão I de certificados de validade internacional. S BN P').
et_source_item('et_ocs_023_2024',147,'4.12').
et_source_location('et_ocs_023_2024',147,pages([31])).
et_specification('et_ocs_023_2024',147,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.12. A Contratada poderá utilizar uma Autoridade Certificadora internacional para emissão I de certificados de validade internacional. S BN P').
et_provenance('c023_2024_et_00147','et_ocs_023_2024',paragraphs([147])).
et_provenance_page('c023_2024_et_00147','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00147','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00148','ET 4.13','4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES.').
clause_of('c023_2024_et_00148','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',148,'4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES.').
et_source_item('et_ocs_023_2024',148,'4.13').
et_source_location('et_ocs_023_2024',148,pages([31])).
et_specification('et_ocs_023_2024',148,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.13. Certificados internacionais SSL para uso em servidores Web com SSL devem ser emitidos em até 5 dias úteis após a solicitação do BNDES.').
et_provenance('c023_2024_et_00148','et_ocs_023_2024',paragraphs([148])).
et_provenance_page('c023_2024_et_00148','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00148','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00149','ET 4.14','4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: CÓ Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalação de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalação de 3.9.12 Até 10 dias software Substituir token Até 10 dias 3.9.14 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3').
clause_of('c023_2024_et_00149','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',149,'4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: CÓ Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalação de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalação de 3.9.12 Até 10 dias software Substituir token Até 10 dias 3.9.14 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3').
et_source_item('et_ocs_023_2024',149,'4.14').
et_source_location('et_ocs_023_2024',149,pages([31])).
et_specification('et_ocs_023_2024',149,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.14. Os tempos para atendimento são sumarizados nas tabelas abaixo: CÓ Tabela 8- Prazos de execução Tempo para atendimento Item Atividades gerais da contratada (dias úteis) Validar documentos e agendar emissão Até 5 dias 4.6 Realizar visita Até 5 dias 3.10.3 Emitir certificados SSL internacional após validação Até 5 dias 4.13 Emitir certificado A1 ou A3 após a validação Até 5 dias 4.9 Tabela 9 - Prazos administrativos Tempo para atendimento Item Atividades gerais da contratada (dias ÚTEIS) Disponibilizar procedimento Até 5 dias 4.7 Homologar o token Até 5 dias 3.9.11 Iniciar atendimento / suporte a instalação de software Até 1 dia 3.9.12 Terminar atendimento / suporte a instalação de 3.9.12 Até 10 dias software Substituir token Até 10 dias 3.9.14 Tempo para atendimento Item Atividades gerais da contratada (dias CORRIDOS) Até 10 dias antes da 4.2 Reemitir certificado por revogação planejada revogação Reemitir certificado por revogação inesperada Até 2 dias após revogação 4.3').
et_provenance('c023_2024_et_00149','et_ocs_023_2024',paragraphs([149])).
et_provenance_page('c023_2024_et_00149','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00149','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00150','ET 4.15','4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo R à Contratada qualquer substituição que se faça necessária devido a substituição, atualização :0 ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES. I ED').
clause_of('c023_2024_et_00150','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',150,'4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo R à Contratada qualquer substituição que se faça necessária devido a substituição, atualização :0 ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES. I ED').
et_source_item('et_ocs_023_2024',150,'4.15').
et_source_location('et_ocs_023_2024',150,pages([31])).
et_specification('et_ocs_023_2024',150,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.15. Os certificados ICP-Brasil devem ser emitidos em hierarquias válidas e atuais, cabendo R à Contratada qualquer substituição que se faça necessária devido a substituição, atualização :0 ou revogação de hierarquia ou cadeia de certificados, sem custos ao BNDES. I ED').
et_provenance('c023_2024_et_00150','et_ocs_023_2024',paragraphs([150])).
et_provenance_page('c023_2024_et_00150','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00150','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00151','ET 4.16','4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que G compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital. /2').
clause_of('c023_2024_et_00151','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',151,'4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que G compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital. /2').
et_source_item('et_ocs_023_2024',151,'4.16').
et_source_location('et_ocs_023_2024',151,pages([31])).
et_specification('et_ocs_023_2024',151,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.16. As características técnicas descritas para todos os certificados solicitados neste documento são as características mínimas que devem ser atendidas pelas LICITANTES. Assim sendo, podem ser oferecidos certificados equivalentes ou superiores, desde que G compatíveis com os requisitos destas especificações e com o correto funcionamento dos processos de certificação digital. /2').
et_provenance('c023_2024_et_00151','et_ocs_023_2024',paragraphs([151])).
et_provenance_page('c023_2024_et_00151','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00151','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00152','ET 5','5. REQUISITOS DA PROPOSTA /0').
clause_of('c023_2024_et_00152','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',152,'5. REQUISITOS DA PROPOSTA /0').
et_source_item('et_ocs_023_2024',152,'5').
et_source_location('et_ocs_023_2024',152,pages([31])).
et_specification('et_ocs_023_2024',152,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5. REQUISITOS DA PROPOSTA /0').
et_provenance('c023_2024_et_00152','et_ocs_023_2024',paragraphs([152])).
et_provenance_page('c023_2024_et_00152','et_ocs_023_2024',pages([31])).
et_clause_scope('c023_2024_et_00152','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00153','ET 5.1','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c023_2024_et_00153','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',153,'5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_023_2024',153,'5.1').
et_source_location('et_ocs_023_2024',153,pages([32])).
et_specification('et_ocs_023_2024',153,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.1. Cada LICITANTE deverá cotar, em valores unitários e globais, para o(s) lote (s) em que queira competir, os serviços do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_provenance('c023_2024_et_00153','et_ocs_023_2024',paragraphs([153])).
et_provenance_page('c023_2024_et_00153','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00153','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00154','ET 5.2','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo DE A relacionados:').
clause_of('c023_2024_et_00154','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',154,'5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo DE A relacionados:').
et_source_item('et_ocs_023_2024',154,'5.2').
et_source_location('et_ocs_023_2024',154,pages([32])).
et_specification('et_ocs_023_2024',154,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo DE A relacionados:').
et_provenance('c023_2024_et_00154','et_ocs_023_2024',paragraphs([154])).
et_provenance_page('c023_2024_et_00154','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00154','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00155','ET 5.2.1','5.2.1. Descrição clara do Lote do OBJETO a que se refere.').
clause_of('c023_2024_et_00155','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',155,'5.2.1. Descrição clara do Lote do OBJETO a que se refere.').
et_source_item('et_ocs_023_2024',155,'5.2.1').
et_source_location('et_ocs_023_2024',155,pages([32])).
et_specification('et_ocs_023_2024',155,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.1. Descrição clara do Lote do OBJETO a que se refere.').
et_provenance('c023_2024_et_00155','et_ocs_023_2024',paragraphs([155])).
et_provenance_page('c023_2024_et_00155','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00155','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00156','ET 5.2.2','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. I').
clause_of('c023_2024_et_00156','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',156,'5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. I').
et_source_item('et_ocs_023_2024',156,'5.2.2').
et_source_location('et_ocs_023_2024',156,pages([32])).
et_specification('et_ocs_023_2024',156,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. I').
et_provenance('c023_2024_et_00156','et_ocs_023_2024',paragraphs([156])).
et_provenance_page('c023_2024_et_00156','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00156','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00157','ET 5.2.3','5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P').
clause_of('c023_2024_et_00157','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',157,'5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P').
et_source_item('et_ocs_023_2024',157,'5.2.3').
et_source_location('et_ocs_023_2024',157,pages([32])).
et_specification('et_ocs_023_2024',157,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.3. Identificação do responsável, com seu CPF e e-mail. S BN P').
et_provenance('c023_2024_et_00157','et_ocs_023_2024',paragraphs([157])).
et_provenance_page('c023_2024_et_00157','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00157','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00158','ET 5.2.4','5.2.4. Data e assinatura do responsável.').
clause_of('c023_2024_et_00158','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',158,'5.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_023_2024',158,'5.2.4').
et_source_location('et_ocs_023_2024',158,pages([32])).
et_specification('et_ocs_023_2024',158,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.4. Data e assinatura do responsável.').
et_provenance('c023_2024_et_00158','et_ocs_023_2024',paragraphs([158])).
et_provenance_page('c023_2024_et_00158','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00158','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00159','ET 5.2.5','5.2.5. Prazo de validade da proposta. CÓ').
clause_of('c023_2024_et_00159','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',159,'5.2.5. Prazo de validade da proposta. CÓ').
et_source_item('et_ocs_023_2024',159,'5.2.5').
et_source_location('et_ocs_023_2024',159,pages([32])).
et_specification('et_ocs_023_2024',159,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.5. Prazo de validade da proposta. CÓ').
et_provenance('c023_2024_et_00159','et_ocs_023_2024',paragraphs([159])).
et_provenance_page('c023_2024_et_00159','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00159','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00160','ET 5.2.6','5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
clause_of('c023_2024_et_00160','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',160,'5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_source_item('et_ocs_023_2024',160,'5.2.6').
et_source_location('et_ocs_023_2024',160,pages([32])).
et_specification('et_ocs_023_2024',160,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.2.6. Planilhas com as cotações, conforme modelo disponibilizado junto ao edital.').
et_provenance('c023_2024_et_00160','et_ocs_023_2024',paragraphs([160])).
et_provenance_page('c023_2024_et_00160','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00160','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00161','ET 5.3','5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE.').
clause_of('c023_2024_et_00161','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',161,'5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE.').
et_source_item('et_ocs_023_2024',161,'5.3').
et_source_location('et_ocs_023_2024',161,pages([32])).
et_specification('et_ocs_023_2024',161,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.3. Deverá ser apresentada uma Proposta de Preços para cada LOTE de interesse da LICITANTE.').
et_provenance('c023_2024_et_00161','et_ocs_023_2024',paragraphs([161])).
et_provenance_page('c023_2024_et_00161','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00161','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00162','ET 5.4','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c023_2024_et_00162','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',162,'5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_023_2024',162,'5.4').
et_source_location('et_ocs_023_2024',162,pages([32])).
et_specification('et_ocs_023_2024',162,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.4. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_provenance('c023_2024_et_00162','et_ocs_023_2024',paragraphs([162])).
et_provenance_page('c023_2024_et_00162','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00162','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00163','ET 5.5','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
clause_of('c023_2024_et_00163','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',163,'5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_source_item('et_ocs_023_2024',163,'5.5').
et_source_location('et_ocs_023_2024',163,pages([32])).
et_specification('et_ocs_023_2024',163,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.5. As descrições constantes nos modelos de planilhas de preços, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição do material, equipamentos e serviços a serem fornecidos.').
et_provenance('c023_2024_et_00163','et_ocs_023_2024',paragraphs([163])).
et_provenance_page('c023_2024_et_00163','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00163','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00164','ET 5.6','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c023_2024_et_00164','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',164,'5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_023_2024',164,'5.6').
et_source_location('et_ocs_023_2024',164,pages([32])).
et_specification('et_ocs_023_2024',164,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.6. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_provenance('c023_2024_et_00164','et_ocs_023_2024',paragraphs([164])).
et_provenance_page('c023_2024_et_00164','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00164','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00165','ET 5.7','5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c023_2024_et_00165','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',165,'5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_023_2024',165,'5.7').
et_source_location('et_ocs_023_2024',165,pages([32])).
et_specification('et_ocs_023_2024',165,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.7. A Proposta de Preço para cada LOTE deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_provenance('c023_2024_et_00165','et_ocs_023_2024',paragraphs([165])).
et_provenance_page('c023_2024_et_00165','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00165','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00166','ET 5.8','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
clause_of('c023_2024_et_00166','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',166,'5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_023_2024',166,'5.8').
et_source_location('et_ocs_023_2024',166,pages([32])).
et_specification('et_ocs_023_2024',166,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.8. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura das propostas.').
et_provenance('c023_2024_et_00166','et_ocs_023_2024',paragraphs([166])).
et_provenance_page('c023_2024_et_00166','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00166','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00167','ET 5.9','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de R Preços disponibilizada em arquivo digital no formato Excel. :0 I').
clause_of('c023_2024_et_00167','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',167,'5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de R Preços disponibilizada em arquivo digital no formato Excel. :0 I').
et_source_item('et_ocs_023_2024',167,'5.9').
et_source_location('et_ocs_023_2024',167,pages([32])).
et_specification('et_ocs_023_2024',167,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.9. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de certificado digital e visitas solicitadas, conforme a Planilha de Formação de R Preços disponibilizada em arquivo digital no formato Excel. :0 I').
et_provenance('c023_2024_et_00167','et_ocs_023_2024',paragraphs([167])).
et_provenance_page('c023_2024_et_00167','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00167','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00168','ET 5.10','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços ED sem anuência do BNDES.').
clause_of('c023_2024_et_00168','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',168,'5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços ED sem anuência do BNDES.').
et_source_item('et_ocs_023_2024',168,'5.10').
et_source_location('et_ocs_023_2024',168,pages([32])).
et_specification('et_ocs_023_2024',168,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.10. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços ED sem anuência do BNDES.').
et_provenance('c023_2024_et_00168','et_ocs_023_2024',paragraphs([168])).
et_provenance_page('c023_2024_et_00168','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00168','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00169','ET 5.11','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: G').
clause_of('c023_2024_et_00169','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',169,'5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: G').
et_source_item('et_ocs_023_2024',169,'5.11').
et_source_location('et_ocs_023_2024',169,pages([32])).
et_specification('et_ocs_023_2024',169,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.11. Serão exigidos, para aceitação de cada proposta, os seguintes requisitos: G').
et_provenance('c023_2024_et_00169','et_ocs_023_2024',paragraphs([169])).
et_provenance_page('c023_2024_et_00169','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00169','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00170','ET 5.11.1','5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2').
clause_of('c023_2024_et_00170','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',170,'5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2').
et_source_item('et_ocs_023_2024',170,'5.11.1').
et_source_location('et_ocs_023_2024',170,pages([32])).
et_specification('et_ocs_023_2024',170,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.11.1.Planilha de preços, conforme modelo de planilha fornecido por arquivo digital em formato Excel junto ao Edital; /2').
et_provenance('c023_2024_et_00170','et_ocs_023_2024',paragraphs([170])).
et_provenance_page('c023_2024_et_00170','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00170','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00171','ET 5.11.2','5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital').
clause_of('c023_2024_et_00171','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',171,'5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital').
et_source_item('et_ocs_023_2024',171,'5.11.2').
et_source_location('et_ocs_023_2024',171,pages([32])).
et_specification('et_ocs_023_2024',171,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.11.2.Declaração de que a proposta comercial atende a todos os prazos, requisitos e /0 especificações técnicas, conforme modelo definido no Edital').
et_provenance('c023_2024_et_00171','et_ocs_023_2024',paragraphs([171])).
et_provenance_page('c023_2024_et_00171','et_ocs_023_2024',pages([32])).
et_clause_scope('c023_2024_et_00171','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00172','ET 5.12','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
clause_of('c023_2024_et_00172','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',172,'5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_source_item('et_ocs_023_2024',172,'5.12').
et_source_location('et_ocs_023_2024',172,pages([33])).
et_specification('et_ocs_023_2024',172,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.12. Como condição para aceitação da proposta, a equipe técnica que dará suporte à licitação poderá, sempre que julgar necessário, realizar diligência com vistas à comprovação das características técnicas exigidas.').
et_provenance('c023_2024_et_00172','et_ocs_023_2024',paragraphs([172])).
et_provenance_page('c023_2024_et_00172','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00172','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00173','ET 5.13','5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível DE A em https://estrutura.iti.gov.br/. I S').
clause_of('c023_2024_et_00173','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',173,'5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível DE A em https://estrutura.iti.gov.br/. I S').
et_source_item('et_ocs_023_2024',173,'5.13').
et_source_location('et_ocs_023_2024',173,pages([33])).
et_specification('et_ocs_023_2024',173,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','5.13. Comprovação que está credenciada como Autoridade Certificadora ou como Autoridade de Registro no Instituto Nacional de Tecnologia da Informação ± disponível DE A em https://estrutura.iti.gov.br/. I S').
et_provenance('c023_2024_et_00173','et_ocs_023_2024',paragraphs([173])).
et_provenance_page('c023_2024_et_00173','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00173','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00174','ET 6','6. AJUSTES DE PAGAMENTO BN P').
clause_of('c023_2024_et_00174','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',174,'6. AJUSTES DE PAGAMENTO BN P').
et_source_item('et_ocs_023_2024',174,'6').
et_source_location('et_ocs_023_2024',174,pages([33])).
et_specification('et_ocs_023_2024',174,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','6. AJUSTES DE PAGAMENTO BN P').
et_provenance('c023_2024_et_00174','et_ocs_023_2024',paragraphs([174])).
et_provenance_page('c023_2024_et_00174','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00174','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00175','ET 6.1','6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
clause_of('c023_2024_et_00175','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',175,'6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
et_source_item('et_ocs_023_2024',175,'6.1').
et_source_location('et_ocs_023_2024',175,pages([33])).
et_specification('et_ocs_023_2024',175,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','6.1. O descumprimento dos prazos estabelecidos na Tabela 8- Prazos de execução do item').
et_provenance('c023_2024_et_00175','et_ocs_023_2024',paragraphs([175])).
et_provenance_page('c023_2024_et_00175','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00175','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00176','ET 4.14','4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de CÓ pagamento, à aplicação das penalidades previstas no item 7.').
clause_of('c023_2024_et_00176','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',176,'4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de CÓ pagamento, à aplicação das penalidades previstas no item 7.').
et_source_item('et_ocs_023_2024',176,'4.14').
et_source_location('et_ocs_023_2024',176,pages([33])).
et_specification('et_ocs_023_2024',176,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','4.14 sujeitará a CONTRATADA a redução de 5% do valor na fatura do certificado por dia útil de atraso, limitada ao valor máximo de 30% de ajuste de pagamento na fatura do respectivo mês. Ultrapassado esse limite máximo a CONTRATADA estará sujeita, além do ajuste de CÓ pagamento, à aplicação das penalidades previstas no item 7.').
et_provenance('c023_2024_et_00176','et_ocs_023_2024',paragraphs([176])).
et_provenance_page('c023_2024_et_00176','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00176','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00177','ET 6.2','6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
clause_of('c023_2024_et_00177','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',177,'6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_source_item('et_ocs_023_2024',177,'6.2').
et_source_location('et_ocs_023_2024',177,pages([33])).
et_specification('et_ocs_023_2024',177,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','6.2. Os ajustes estabelecidos no item 6.1 serão comunicados à CONTRATADA pelo BNDES, antes da emissão da respectiva fatura.').
et_provenance('c023_2024_et_00177','et_ocs_023_2024',paragraphs([177])).
et_provenance_page('c023_2024_et_00177','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00177','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00178','ET 6.3','6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
clause_of('c023_2024_et_00178','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',178,'6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_source_item('et_ocs_023_2024',178,'6.3').
et_source_location('et_ocs_023_2024',178,pages([33])).
et_specification('et_ocs_023_2024',178,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','6.3. Os prazos máximos estipulados poderão ser estendidos pelo Gestor do Contrato, desde que motivadamente e sendo devidamente registrado nos documentos de acompanhamento do contrato.').
et_provenance('c023_2024_et_00178','et_ocs_023_2024',paragraphs([178])).
et_provenance_page('c023_2024_et_00178','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00178','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00179','ET 6.4','6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c023_2024_et_00179','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',179,'6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_023_2024',179,'6.4').
et_source_location('et_ocs_023_2024',179,pages([33])).
et_specification('et_ocs_023_2024',179,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','6.4. A contagem do tempo poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c023_2024_et_00179','et_ocs_023_2024',paragraphs([179])).
et_provenance_page('c023_2024_et_00179','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00179','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00180','ET 6.5','6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c023_2024_et_00180','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',180,'6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_023_2024',180,'6.5').
et_source_location('et_ocs_023_2024',180,pages([33])).
et_specification('et_ocs_023_2024',180,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','6.5. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c023_2024_et_00180','et_ocs_023_2024',paragraphs([180])).
et_provenance_page('c023_2024_et_00180','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00180','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00181','ET 7','7. PENALIDADES').
clause_of('c023_2024_et_00181','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',181,'7. PENALIDADES').
et_source_item('et_ocs_023_2024',181,'7').
et_source_location('et_ocs_023_2024',181,pages([33])).
et_specification('et_ocs_023_2024',181,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7. PENALIDADES').
et_provenance('c023_2024_et_00181','et_ocs_023_2024',paragraphs([181])).
et_provenance_page('c023_2024_et_00181','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00181','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00182','ET 7.1','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
clause_of('c023_2024_et_00182','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',182,'7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_source_item('et_ocs_023_2024',182,'7.1').
et_source_location('et_ocs_023_2024',182,pages([33])).
et_specification('et_ocs_023_2024',182,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a(s) CONTRATADA(S) ficarão sujeitas às seguintes penalidades:').
et_provenance('c023_2024_et_00182','et_ocs_023_2024',paragraphs([182])).
et_provenance_page('c023_2024_et_00182','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00182','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00183','ET 7.1.1','7.1.1. Advertência;').
clause_of('c023_2024_et_00183','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',183,'7.1.1. Advertência;').
et_source_item('et_ocs_023_2024',183,'7.1.1').
et_source_location('et_ocs_023_2024',183,pages([33])).
et_specification('et_ocs_023_2024',183,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.1.1. Advertência;').
et_provenance('c023_2024_et_00183','et_ocs_023_2024',paragraphs([183])).
et_provenance_page('c023_2024_et_00183','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00183','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00184','ET 7.1.2','7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento R das obrigações contratuais; e :0 I').
clause_of('c023_2024_et_00184','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',184,'7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento R das obrigações contratuais; e :0 I').
et_source_item('et_ocs_023_2024',184,'7.1.2').
et_source_location('et_ocs_023_2024',184,pages([33])).
et_specification('et_ocs_023_2024',184,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.1.2. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento R das obrigações contratuais; e :0 I').
et_provenance('c023_2024_et_00184','et_ocs_023_2024',paragraphs([184])).
et_provenance_page('c023_2024_et_00184','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00184','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00185','ET 7.1.3','7.1.3. Suspensão temporária de participação em licitação e impedimento de ED contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. G').
clause_of('c023_2024_et_00185','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',185,'7.1.3. Suspensão temporária de participação em licitação e impedimento de ED contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. G').
et_source_item('et_ocs_023_2024',185,'7.1.3').
et_source_location('et_ocs_023_2024',185,pages([33])).
et_specification('et_ocs_023_2024',185,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.1.3. Suspensão temporária de participação em licitação e impedimento de ED contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. G').
et_provenance('c023_2024_et_00185','et_ocs_023_2024',paragraphs([185])).
et_provenance_page('c023_2024_et_00185','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00185','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00186','ET 7.2','7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2').
clause_of('c023_2024_et_00186','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',186,'7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2').
et_source_item('et_ocs_023_2024',186,'7.2').
et_source_location('et_ocs_023_2024',186,pages([33])).
et_specification('et_ocs_023_2024',186,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. /2').
et_provenance('c023_2024_et_00186','et_ocs_023_2024',paragraphs([186])).
et_provenance_page('c023_2024_et_00186','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00186','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00187','ET 7.3','7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c023_2024_et_00187','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',187,'7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_023_2024',187,'7.3').
et_source_location('et_ocs_023_2024',187,pages([33])).
et_specification('et_ocs_023_2024',187,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à /0 CONTRATADA em questão o contraditório e a ampla defesa.').
et_provenance('c023_2024_et_00187','et_ocs_023_2024',paragraphs([187])).
et_provenance_page('c023_2024_et_00187','et_ocs_023_2024',pages([33])).
et_clause_scope('c023_2024_et_00187','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00188','ET 7.4','7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c023_2024_et_00188','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',188,'7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_023_2024',188,'7.4').
et_source_location('et_ocs_023_2024',188,pages([34])).
et_specification('et_ocs_023_2024',188,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.4. O somatório de todas as penalidades aplicadas em razão do item 7.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_provenance('c023_2024_et_00188','et_ocs_023_2024',paragraphs([188])).
et_provenance_page('c023_2024_et_00188','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00188','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00189','ET 7.5','7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. DE A').
clause_of('c023_2024_et_00189','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',189,'7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. DE A').
et_source_item('et_ocs_023_2024',189,'7.5').
et_source_location('et_ocs_023_2024',189,pages([34])).
et_specification('et_ocs_023_2024',189,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','7.5. A aplicação das sanções previstas não impede a rescisão do CONTRATO pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. DE A').
et_provenance('c023_2024_et_00189','et_ocs_023_2024',paragraphs([189])).
et_provenance_page('c023_2024_et_00189','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00189','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00190','ET 8','8. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c023_2024_et_00190','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',190,'8. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_023_2024',190,'8').
et_source_location('et_ocs_023_2024',190,pages([34])).
et_specification('et_ocs_023_2024',190,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','8. PRAZO DE VIGÊNCIA DO CONTRATO').
et_provenance('c023_2024_et_00190','et_ocs_023_2024',paragraphs([190])).
et_provenance_page('c023_2024_et_00190','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00190','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00191','ET 8.1','8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P').
clause_of('c023_2024_et_00191','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',191,'8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P').
et_source_item('et_ocs_023_2024',191,'8.1').
et_source_location('et_ocs_023_2024',191,pages([34])).
et_specification('et_ocs_023_2024',191,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','8.1. A vigência dos Contratos será de 60 (sessenta) meses, contados a partir de 14/12/2023 I ou da data de assinatura do contrato, o que ocorrer por último. S BN P').
et_provenance('c023_2024_et_00191','et_ocs_023_2024',paragraphs([191])).
et_provenance_page('c023_2024_et_00191','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00191','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00192','ET 9','9. CONDIÇÕES DE PAGAMENTO').
clause_of('c023_2024_et_00192','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',192,'9. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_023_2024',192,'9').
et_source_location('et_ocs_023_2024',192,pages([34])).
et_specification('et_ocs_023_2024',192,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9. CONDIÇÕES DE PAGAMENTO').
et_provenance('c023_2024_et_00192','et_ocs_023_2024',paragraphs([192])).
et_provenance_page('c023_2024_et_00192','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00192','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00193','ET 9.1','9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
clause_of('c023_2024_et_00193','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',193,'9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
et_source_item('et_ocs_023_2024',193,'9.1').
et_source_location('et_ocs_023_2024',193,pages([34])).
et_specification('et_ocs_023_2024',193,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.1. Até o quinto dia útil do mês subsequente ao da emissão do(s) certificado(s) deverá ser apresentado ao Gestor do Contrato do BNDES, relatório contendo a listagem de certificados CÓ emitidos e visitas realizadas no mês. Neste momento o objeto será recebido provisoriamente, através da emissão de Termo de Recebimento Provisório, para posterior verificação de sua conformidade com as especificações, condições e obrigações previstas no Termo de Referência, no Contrato e em seus demais anexos. Verificada a necessidade de ajustes, correções e/ou substituições, o seguinte procedimento será adotado:').
et_provenance('c023_2024_et_00193','et_ocs_023_2024',paragraphs([193])).
et_provenance_page('c023_2024_et_00193','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00193','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00194','ET 9.1.1','9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
clause_of('c023_2024_et_00194','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',194,'9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
et_source_item('et_ocs_023_2024',194,'9.1.1').
et_source_location('et_ocs_023_2024',194,pages([34])).
et_specification('et_ocs_023_2024',194,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.1.1. A Contratada será convocada a efetuá-los, às suas expensas, em prazo a ser definido na convocação. A concessão de prazo para ajustes, correções e/ou substituições não impede a instauração de procedimento punitivo para aplicação de penalidade;').
et_provenance('c023_2024_et_00194','et_ocs_023_2024',paragraphs([194])).
et_provenance_page('c023_2024_et_00194','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00194','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00195','ET 9.1.2','9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
clause_of('c023_2024_et_00195','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',195,'9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
et_source_item('et_ocs_023_2024',195,'9.1.2').
et_source_location('et_ocs_023_2024',195,pages([34])).
et_specification('et_ocs_023_2024',195,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.1.2. Realizados os ajustes e/ou as substituições solicitadas pelo BNDES, será emitido novo Termo de Recebimento Provisório, sendo realizada, em seguida, nova avaliação de conformidade pelo BNDES; e').
et_provenance('c023_2024_et_00195','et_ocs_023_2024',paragraphs([195])).
et_provenance_page('c023_2024_et_00195','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00195','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00196','ET 9.1.3','9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
clause_of('c023_2024_et_00196','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',196,'9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
et_source_item('et_ocs_023_2024',196,'9.1.3').
et_source_location('et_ocs_023_2024',196,pages([34])).
et_specification('et_ocs_023_2024',196,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.1.3. Não realizados os ajustes e/ou as substituições solicitadas, o objeto será rejeitado, total ou parcialmente, podendo o Contrato ser rescindido pelo BNDES, sem prejuízo da instauração de procedimento punitivo para a aplicação de penalidade.').
et_provenance('c023_2024_et_00196','et_ocs_023_2024',paragraphs([196])).
et_provenance_page('c023_2024_et_00196','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00196','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00197','ET 9.2','9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
clause_of('c023_2024_et_00197','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',197,'9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
et_source_item('et_ocs_023_2024',197,'9.2').
et_source_location('et_ocs_023_2024',197,pages([34])).
et_specification('et_ocs_023_2024',197,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.2. Verificado o atendimento das especificações, condições e obrigações previstas neste Anexo, no Contrato e seus demais anexos, o BNDES receberá definitivamente o objeto, através da emissão de Termo de Recebimento Definitivo, sendo observado que o recebimento definitivo do objeto:').
et_provenance('c023_2024_et_00197','et_ocs_023_2024',paragraphs([197])).
et_provenance_page('c023_2024_et_00197','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00197','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00198','ET 9.2.1','9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
clause_of('c023_2024_et_00198','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',198,'9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
et_source_item('et_ocs_023_2024',198,'9.2.1').
et_source_location('et_ocs_023_2024',198,pages([34])).
et_specification('et_ocs_023_2024',198,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.2.1. Constitui condição indispensável para o pagamento do valor ajustado; e').
et_provenance('c023_2024_et_00198','et_ocs_023_2024',paragraphs([198])).
et_provenance_page('c023_2024_et_00198','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00198','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00199','ET 9.2.2','9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados. R :0').
clause_of('c023_2024_et_00199','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',199,'9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados. R :0').
et_source_item('et_ocs_023_2024',199,'9.2.2').
et_source_location('et_ocs_023_2024',199,pages([34])).
et_specification('et_ocs_023_2024',199,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.2.2. Não exclui a responsabilidade do Contratado por vícios revelados posteriormente, nem pela garantia dos bens entregues e/ou dos serviços realizados. R :0').
et_provenance('c023_2024_et_00199','et_ocs_023_2024',paragraphs([199])).
et_provenance_page('c023_2024_et_00199','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00199','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00200','ET 9.3','9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a I Nota Fiscal/Fatura correspondente ao objeto recebido. ED').
clause_of('c023_2024_et_00200','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',200,'9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a I Nota Fiscal/Fatura correspondente ao objeto recebido. ED').
et_source_item('et_ocs_023_2024',200,'9.3').
et_source_location('et_ocs_023_2024',200,pages([34])).
et_specification('et_ocs_023_2024',200,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.3. De posse do Termo de Recebimento Definitivo, a(s) Contratada(s) poderá(ão) emitir a I Nota Fiscal/Fatura correspondente ao objeto recebido. ED').
et_provenance('c023_2024_et_00200','et_ocs_023_2024',paragraphs([200])).
et_provenance_page('c023_2024_et_00200','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00200','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00201','ET 9.4','9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados digitais e as visitas destinadas à emissão dos certificados digitais. G').
clause_of('c023_2024_et_00201','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',201,'9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados digitais e as visitas destinadas à emissão dos certificados digitais. G').
et_source_item('et_ocs_023_2024',201,'9.4').
et_source_location('et_ocs_023_2024',201,pages([34])).
et_specification('et_ocs_023_2024',201,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.4. Deverão ser emitidas Notas Fiscais/Faturas separadas para a emissão de certificados digitais e as visitas destinadas à emissão dos certificados digitais. G').
et_provenance('c023_2024_et_00201','et_ocs_023_2024',paragraphs([201])).
et_provenance_page('c023_2024_et_00201','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00201','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00202','ET 9.5','9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. /0').
clause_of('c023_2024_et_00202','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',202,'9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. /0').
et_source_item('et_ocs_023_2024',202,'9.5').
et_source_location('et_ocs_023_2024',202,pages([34])).
et_specification('et_ocs_023_2024',202,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.5. O pagamento a ser efetuado fica atrelado à quantidade de certificados emitidos e às /2 visitas realizadas. /0').
et_provenance('c023_2024_et_00202','et_ocs_023_2024',paragraphs([202])).
et_provenance_page('c023_2024_et_00202','et_ocs_023_2024',pages([34])).
et_clause_scope('c023_2024_et_00202','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00203','ET 9.6','9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
clause_of('c023_2024_et_00203','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',203,'9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_source_item('et_ocs_023_2024',203,'9.6').
et_source_location('et_ocs_023_2024',203,pages([35])).
et_specification('et_ocs_023_2024',203,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','9.6. As faturas serão analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisão.').
et_provenance('c023_2024_et_00203','et_ocs_023_2024',paragraphs([203])).
et_provenance_page('c023_2024_et_00203','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00203','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00204','ET 10','10. REAJUSTE DE A').
clause_of('c023_2024_et_00204','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',204,'10. REAJUSTE DE A').
et_source_item('et_ocs_023_2024',204,'10').
et_source_location('et_ocs_023_2024',204,pages([35])).
et_specification('et_ocs_023_2024',204,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','10. REAJUSTE DE A').
et_provenance('c023_2024_et_00204','et_ocs_023_2024',paragraphs([204])).
et_provenance_page('c023_2024_et_00204','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00204','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00205','ET 10.1','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P').
clause_of('c023_2024_et_00205','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',205,'10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P').
et_source_item('et_ocs_023_2024',205,'10.1').
et_source_location('et_ocs_023_2024',205,pages([35])).
et_specification('et_ocs_023_2024',205,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','10.1. O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação ± ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada ± IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos I cujo objeto compreenda bens e serviços de TI S BN P').
et_provenance('c023_2024_et_00205','et_ocs_023_2024',paragraphs([205])).
et_provenance_page('c023_2024_et_00205','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00205','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00206','ET 11','11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) CÓ').
clause_of('c023_2024_et_00206','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',206,'11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) CÓ').
et_source_item('et_ocs_023_2024',206,'11').
et_source_location('et_ocs_023_2024',206,pages([35])).
et_specification('et_ocs_023_2024',206,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11. OBRIGAÇÕES ESPECIAIS DA(S) CONTRATADA(S) CÓ').
et_provenance('c023_2024_et_00206','et_ocs_023_2024',paragraphs([206])).
et_provenance_page('c023_2024_et_00206','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00206','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00207','ET 11.1','11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
clause_of('c023_2024_et_00207','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',207,'11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_source_item('et_ocs_023_2024',207,'11.1').
et_source_location('et_ocs_023_2024',207,pages([35])).
et_specification('et_ocs_023_2024',207,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da Contratada:').
et_provenance('c023_2024_et_00207','et_ocs_023_2024',paragraphs([207])).
et_provenance_page('c023_2024_et_00207','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00207','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00208','ET 11.1.1','11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
clause_of('c023_2024_et_00208','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',208,'11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_source_item('et_ocs_023_2024',208,'11.1.1').
et_source_location('et_ocs_023_2024',208,pages([35])).
et_specification('et_ocs_023_2024',208,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.1.Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, não podendo, em qualquer hipótese, transferir a outras empresas a responsabilidade por problemas ocorridos na execução do serviço.').
et_provenance('c023_2024_et_00208','et_ocs_023_2024',paragraphs([208])).
et_provenance_page('c023_2024_et_00208','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00208','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00209','ET 11.1.2','11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c023_2024_et_00209','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',209,'11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_023_2024',209,'11.1.2').
et_source_location('et_ocs_023_2024',209,pages([35])).
et_specification('et_ocs_023_2024',209,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.Indicar um profissional para a função de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_provenance('c023_2024_et_00209','et_ocs_023_2024',paragraphs([209])).
et_provenance_page('c023_2024_et_00209','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00209','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00210','ET 11.1.2.1','11.1.2.1. É responsabilidade do preposto:').
clause_of('c023_2024_et_00210','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',210,'11.1.2.1. É responsabilidade do preposto:').
et_source_item('et_ocs_023_2024',210,'11.1.2.1').
et_source_location('et_ocs_023_2024',210,pages([35])).
et_specification('et_ocs_023_2024',210,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1. É responsabilidade do preposto:').
et_provenance('c023_2024_et_00210','et_ocs_023_2024',paragraphs([210])).
et_provenance_page('c023_2024_et_00210','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00210','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00211','ET 11.1.2.1.1','11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados;').
clause_of('c023_2024_et_00211','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',211,'11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados;').
et_source_item('et_ocs_023_2024',211,'11.1.2.1.1').
et_source_location('et_ocs_023_2024',211,pages([35])).
et_specification('et_ocs_023_2024',211,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.1. Acompanhar o ciclo de vida da emissão dos certificados;').
et_provenance('c023_2024_et_00211','et_ocs_023_2024',paragraphs([211])).
et_provenance_page('c023_2024_et_00211','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00211','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00212','ET 11.1.2.1.2','11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
clause_of('c023_2024_et_00212','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',212,'11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
et_source_item('et_ocs_023_2024',212,'11.1.2.1.2').
et_source_location('et_ocs_023_2024',212,pages([35])).
et_specification('et_ocs_023_2024',212,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.2. Orientar no acesso aos sistemas de pedidos de certificados;').
et_provenance('c023_2024_et_00212','et_ocs_023_2024',paragraphs([212])).
et_provenance_page('c023_2024_et_00212','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00212','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00213','ET 11.1.2.1.3','11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
clause_of('c023_2024_et_00213','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',213,'11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
et_source_item('et_ocs_023_2024',213,'11.1.2.1.3').
et_source_location('et_ocs_023_2024',213,pages([35])).
et_specification('et_ocs_023_2024',213,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.3. Orientar na geração de pedidos de certificados, tanto no processo de criação do arquivo (*.csr) quanto nas ferramentas ou consoles de pedidos da Contratada;').
et_provenance('c023_2024_et_00213','et_ocs_023_2024',paragraphs([213])).
et_provenance_page('c023_2024_et_00213','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00213','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00214','ET 11.1.2.1.4','11.1.2.1.4. Informar a documentação necessária para a validação do certificado;').
clause_of('c023_2024_et_00214','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',214,'11.1.2.1.4. Informar a documentação necessária para a validação do certificado;').
et_source_item('et_ocs_023_2024',214,'11.1.2.1.4').
et_source_location('et_ocs_023_2024',214,pages([35])).
et_specification('et_ocs_023_2024',214,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.4. Informar a documentação necessária para a validação do certificado;').
et_provenance('c023_2024_et_00214','et_ocs_023_2024',paragraphs([214])).
et_provenance_page('c023_2024_et_00214','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00214','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00215','ET 11.1.2.1.5','11.1.2.1.5. Orientar na resolução de pendências da validação da documentação;').
clause_of('c023_2024_et_00215','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',215,'11.1.2.1.5. Orientar na resolução de pendências da validação da documentação;').
et_source_item('et_ocs_023_2024',215,'11.1.2.1.5').
et_source_location('et_ocs_023_2024',215,pages([35])).
et_specification('et_ocs_023_2024',215,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.5. Orientar na resolução de pendências da validação da documentação;').
et_provenance('c023_2024_et_00215','et_ocs_023_2024',paragraphs([215])).
et_provenance_page('c023_2024_et_00215','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00215','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00216','ET 11.1.2.1.6','11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; R :0').
clause_of('c023_2024_et_00216','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',216,'11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; R :0').
et_source_item('et_ocs_023_2024',216,'11.1.2.1.6').
et_source_location('et_ocs_023_2024',216,pages([35])).
et_specification('et_ocs_023_2024',216,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.6. Prover o agendamento solicitado pelo BNDES; R :0').
et_provenance('c023_2024_et_00216','et_ocs_023_2024',paragraphs([216])).
et_provenance_page('c023_2024_et_00216','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00216','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00217','ET 11.1.2.1.7','11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; I ED').
clause_of('c023_2024_et_00217','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',217,'11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; I ED').
et_source_item('et_ocs_023_2024',217,'11.1.2.1.7').
et_source_location('et_ocs_023_2024',217,pages([35])).
et_specification('et_ocs_023_2024',217,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.7. Interagir com a Autoridade de Registro para sanar pendências ou dúvidas; I ED').
et_provenance('c023_2024_et_00217','et_ocs_023_2024',paragraphs([217])).
et_provenance_page('c023_2024_et_00217','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00217','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00218','ET 11.1.2.1.8','11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados;').
clause_of('c023_2024_et_00218','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',218,'11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados;').
et_source_item('et_ocs_023_2024',218,'11.1.2.1.8').
et_source_location('et_ocs_023_2024',218,pages([35])).
et_specification('et_ocs_023_2024',218,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.8. Auxiliar no processo de download ou recebimento dos certificados;').
et_provenance('c023_2024_et_00218','et_ocs_023_2024',paragraphs([218])).
et_provenance_page('c023_2024_et_00218','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00218','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00219','ET 11.1.2.1.9','11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas G no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2').
clause_of('c023_2024_et_00219','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',219,'11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas G no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2').
et_source_item('et_ocs_023_2024',219,'11.1.2.1.9').
et_source_location('et_ocs_023_2024',219,pages([35])).
et_specification('et_ocs_023_2024',219,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.9. Interagir com autoridades de emissão de certificados internacionais, apenas G no lote II - Certificados internacionais SSL para uso em servidores Web com SSL, 1.3. e; /2').
et_provenance('c023_2024_et_00219','et_ocs_023_2024',paragraphs([219])).
et_provenance_page('c023_2024_et_00219','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00219','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00220','ET 11.1.2.1.10','11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. /0').
clause_of('c023_2024_et_00220','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',220,'11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. /0').
et_source_item('et_ocs_023_2024',220,'11.1.2.1.10').
et_source_location('et_ocs_023_2024',220,pages([35])).
et_specification('et_ocs_023_2024',220,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.2.1.10. Garantir que os prazos estabelecidos no item 4.14 sejam cumpridos. /0').
et_provenance('c023_2024_et_00220','et_ocs_023_2024',paragraphs([220])).
et_provenance_page('c023_2024_et_00220','et_ocs_023_2024',pages([35])).
et_clause_scope('c023_2024_et_00220','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00221','ET 11.1.3','11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
clause_of('c023_2024_et_00221','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',221,'11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
et_source_item('et_ocs_023_2024',221,'11.1.3').
et_source_location('et_ocs_023_2024',221,pages([36])).
et_specification('et_ocs_023_2024',221,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.3.A Contratada deverá informar o telefone direto e e-mail para comunicação com o preposto em até 10 (dez) dias úteis após a assinatura do contrato.').
et_provenance('c023_2024_et_00221','et_ocs_023_2024',paragraphs([221])).
et_provenance_page('c023_2024_et_00221','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00221','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00222','ET 11.1.4','11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas DE A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c023_2024_et_00222','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',222,'11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas DE A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_023_2024',222,'11.1.4').
et_source_location('et_ocs_023_2024',222,pages([36])).
et_specification('et_ocs_023_2024',222,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.4.Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas DE A públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, sendo vedada a divulgação das informações obtidas a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c023_2024_et_00222','et_ocs_023_2024',paragraphs([222])).
et_provenance_page('c023_2024_et_00222','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00222','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00223','ET 11.1.5','11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P').
clause_of('c023_2024_et_00223','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',223,'11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P').
et_source_item('et_ocs_023_2024',223,'11.1.5').
et_source_location('et_ocs_023_2024',223,pages([36])).
et_specification('et_ocs_023_2024',223,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.5.Apresentar, antes do início da prestação dos serviços, Termo de Confidencialidade ± Modelo A (Representante), cuja minuta é apresentada no Edital, assinado por seus I S representantes legais; BN P').
et_provenance('c023_2024_et_00223','et_ocs_023_2024',paragraphs([223])).
et_provenance_page('c023_2024_et_00223','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00223','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00224','ET 11.1.6','11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
clause_of('c023_2024_et_00224','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',224,'11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_source_item('et_ocs_023_2024',224,'11.1.6').
et_source_location('et_ocs_023_2024',224,pages([36])).
et_specification('et_ocs_023_2024',224,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.6.Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior desta Cláusula;').
et_provenance('c023_2024_et_00224','et_ocs_023_2024',paragraphs([224])).
et_provenance_page('c023_2024_et_00224','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00224','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00225','ET 11.1.7','11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; CÓ').
clause_of('c023_2024_et_00225','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',225,'11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; CÓ').
et_source_item('et_ocs_023_2024',225,'11.1.7').
et_source_location('et_ocs_023_2024',225,pages([36])).
et_specification('et_ocs_023_2024',225,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.7.Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; CÓ').
et_provenance('c023_2024_et_00225','et_ocs_023_2024',paragraphs([225])).
et_provenance_page('c023_2024_et_00225','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00225','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00226','ET 11.1.8','11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c023_2024_et_00226','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',226,'11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_023_2024',226,'11.1.8').
et_source_location('et_ocs_023_2024',226,pages([36])).
et_specification('et_ocs_023_2024',226,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.8.Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_provenance('c023_2024_et_00226','et_ocs_023_2024',paragraphs([226])).
et_provenance_page('c023_2024_et_00226','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00226','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00227','ET 11.1.9','11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
clause_of('c023_2024_et_00227','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',227,'11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_source_item('et_ocs_023_2024',227,'11.1.9').
et_source_location('et_ocs_023_2024',227,pages([36])).
et_specification('et_ocs_023_2024',227,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','11.1.9.Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_provenance('c023_2024_et_00227','et_ocs_023_2024',paragraphs([227])).
et_provenance_page('c023_2024_et_00227','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00227','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00228','ET 12','12. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c023_2024_et_00228','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',228,'12. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_023_2024',228,'12').
et_source_location('et_ocs_023_2024',228,pages([36])).
et_specification('et_ocs_023_2024',228,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12. VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c023_2024_et_00228','et_ocs_023_2024',paragraphs([228])).
et_provenance_page('c023_2024_et_00228','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00228','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00229','ET 12.1','12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e R :0 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). I ED').
clause_of('c023_2024_et_00229','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',229,'12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e R :0 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). I ED').
et_source_item('et_ocs_023_2024',229,'12.1').
et_source_location('et_ocs_023_2024',229,pages([36])).
et_specification('et_ocs_023_2024',229,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.1. O valor global máximo estimado para a contratação é R$ 1.664.350,90 (um milhão, seiscentos e sessenta e quatro mil, trezentos e cinquenta reais e noventa centavos), distribuídos conforme a seguir: Ź Lote I: Até R$ 55.972,40 (cinquenta e cinco mil, novecentos e setenta e dois reais e quarenta centavos); Ź Lote II: Até R$ 229.782,00 (duzentos e vinte e nove mil, setecentos e oitenta e dois reais); Ź Lote III: Até R$ 1.112.247,50 (um milhão, cento e doze mil, duzentos e quarenta e sete reais e cinquenta centavos); Ź Lote IV: Até R$ 107.179,00 (cento e sete mil, cento e setenta e nove reais); Ź Lote V: Até R$ 44.800,00 (quarenta e quatro mil e oitocentos reais); e R :0 Ź Lote VI: Até R$ 114.370,00 (cento e quatorze mil, trezentos e setenta reais). I ED').
et_provenance('c023_2024_et_00229','et_ocs_023_2024',paragraphs([229])).
et_provenance_page('c023_2024_et_00229','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00229','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00230','ET 12.2','12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: G').
clause_of('c023_2024_et_00230','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',230,'12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: G').
et_source_item('et_ocs_023_2024',230,'12.2').
et_source_location('et_ocs_023_2024',230,pages([36])).
et_specification('et_ocs_023_2024',230,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.2. Os valores unitários estimados detalhados nas tabelas a seguir serão os máximos admitidos no certame: G').
et_provenance('c023_2024_et_00230','et_ocs_023_2024',paragraphs([230])).
et_provenance_page('c023_2024_et_00230','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00230','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00231','ET 12.3','12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 /0').
clause_of('c023_2024_et_00231','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',231,'12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 /0').
et_source_item('et_ocs_023_2024',231,'12.3').
et_source_location('et_ocs_023_2024',231,pages([36])).
et_specification('et_ocs_023_2024',231,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.3. LOTE I: Certificados digitais padrão ICP-Brasil (A1 e A3) servidores e serviços /2 /0').
et_provenance('c023_2024_et_00231','et_ocs_023_2024',paragraphs([231])).
et_provenance_page('c023_2024_et_00231','et_ocs_023_2024',pages([36])).
et_clause_scope('c023_2024_et_00231','noncontracted_lot_i').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00232','ET 12.3','Tabela 10- Estimativa lote I').
clause_of('c023_2024_et_00232','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',232,'Tabela 10- Estimativa lote I').
et_source_item('et_ocs_023_2024',232,'pagina_37').
et_source_location('et_ocs_023_2024',232,pages([37])).
et_specification('et_ocs_023_2024',232,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','Tabela 10- Estimativa lote I').
et_provenance('c023_2024_et_00232','et_ocs_023_2024',paragraphs([232])).
et_provenance_page('c023_2024_et_00232','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00232','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00233','ET 12.3','Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário)').
clause_of('c023_2024_et_00233','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',233,'Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário)').
et_source_item('et_ocs_023_2024',233,'pagina_37').
et_source_location('et_ocs_023_2024',233,pages([37])).
et_specification('et_ocs_023_2024',233,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário)').
et_provenance('c023_2024_et_00233','et_ocs_023_2024',paragraphs([233])).
et_provenance_page('c023_2024_et_00233','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00233','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00234','ET 12.3','DE A 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00').
clause_of('c023_2024_et_00234','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',234,'DE A 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00').
et_source_item('et_ocs_023_2024',234,'pagina_37').
et_source_location('et_ocs_023_2024',234,pages([37])).
et_specification('et_ocs_023_2024',234,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','DE A 1 Certificado digital e-Social Até 40 R$ 208,31 R$ 8.332,40 (A1) 2 Certificado digital e-CNPJ Até 120 R$ 369,50 R$ 44.340,00 (A3) 3 Visitas solicitadas Até 30 R$ 110,00 R$ 3.300,00').
et_provenance('c023_2024_et_00234','et_ocs_023_2024',paragraphs([234])).
et_provenance_page('c023_2024_et_00234','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00234','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00235','ET 12.3','I S Valor total global ==> R$ 55.972,40 BN P').
clause_of('c023_2024_et_00235','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',235,'I S Valor total global ==> R$ 55.972,40 BN P').
et_source_item('et_ocs_023_2024',235,'pagina_37').
et_source_location('et_ocs_023_2024',235,pages([37])).
et_specification('et_ocs_023_2024',235,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','I S Valor total global ==> R$ 55.972,40 BN P').
et_provenance('c023_2024_et_00235','et_ocs_023_2024',paragraphs([235])).
et_provenance_page('c023_2024_et_00235','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00235','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00236','ET 12.4','12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II CÓ Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==>').
clause_of('c023_2024_et_00236','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',236,'12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II CÓ Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==>').
et_source_item('et_ocs_023_2024',236,'12.4').
et_source_location('et_ocs_023_2024',236,pages([37])).
et_specification('et_ocs_023_2024',236,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.4. LOTE II: Certificados internacionais SSL para uso em servidores Web Tabela 11- Estimativa lote II CÓ Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário) Certificado digital internacional SSL OV 1 Até 30 R$ 2.128,30 R$ 63.849,00 Wildcard Certificado digital internacional SSL OV de 2 Até 100 R$ 654,53 R$ 65.453,00 propósito específico SAN (subject alternative name) para 3 Até 140 R$ 375,00 R$ 52.500,00 certificado digital internacional SSL OV Certificado digital SSL EV de propósito 4 Até 20 R$ 2.399,00 R$ 47.980,00 específico R$ Valor total global ==>').
et_provenance('c023_2024_et_00236','et_ocs_023_2024',paragraphs([236])).
et_provenance_page('c023_2024_et_00236','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00236','noncontracted_lot_ii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00237','ET 229.782','229.782,00').
clause_of('c023_2024_et_00237','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',237,'229.782,00').
et_source_item('et_ocs_023_2024',237,'229.782').
et_source_location('et_ocs_023_2024',237,pages([37])).
et_specification('et_ocs_023_2024',237,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','229.782,00').
et_provenance('c023_2024_et_00237','et_ocs_023_2024',paragraphs([237])).
et_provenance_page('c023_2024_et_00237','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00237','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00238','ET 12.5','12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) 1 Certificado digital e-CPF (A3) Até 1.500 R$ 254,00 R$ 381.000,00 R 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 R$ 204,95 R$ 512.375,00 :0 I 3 Renovação certificado digital e-CPF (A3) Até 750 R$ 260,63 R$ 195.472,50 ED 4 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00 Valor total global ==> R$ 1.112.247,50 G').
clause_of('c023_2024_et_00238','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',238,'12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) 1 Certificado digital e-CPF (A3) Até 1.500 R$ 254,00 R$ 381.000,00 R 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 R$ 204,95 R$ 512.375,00 :0 I 3 Renovação certificado digital e-CPF (A3) Até 750 R$ 260,63 R$ 195.472,50 ED 4 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00 Valor total global ==> R$ 1.112.247,50 G').
et_source_item('et_ocs_023_2024',238,'12.5').
et_source_location('et_ocs_023_2024',238,pages([37])).
et_specification('et_ocs_023_2024',238,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.5. LOTE III: Certificados digitais padrão ICP-Brasil pessoa física Tabela 12- Estimativa lote III Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade x Valor unitário unitário) 1 Certificado digital e-CPF (A3) Até 1.500 R$ 254,00 R$ 381.000,00 R 2 Certificado digital e-CPF em nuvem (A3) Até 2.500 R$ 204,95 R$ 512.375,00 :0 I 3 Renovação certificado digital e-CPF (A3) Até 750 R$ 260,63 R$ 195.472,50 ED 4 Visitas solicitadas Até 60 R$ 390,00 R$ 23.400,00 Valor total global ==> R$ 1.112.247,50 G').
et_provenance('c023_2024_et_00238','et_ocs_023_2024',paragraphs([238])).
et_provenance_page('c023_2024_et_00238','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00238','contracted_lot_iii').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00239','ET 12.6','12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) /2 /0').
clause_of('c023_2024_et_00239','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',239,'12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) /2 /0').
et_source_item('et_ocs_023_2024',239,'12.6').
et_source_location('et_ocs_023_2024',239,pages([37])).
et_specification('et_ocs_023_2024',239,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.6. LOTE IV: Certificados digitais Open Finance e SPB (A1) /2 /0').
et_provenance('c023_2024_et_00239','et_ocs_023_2024',paragraphs([239])).
et_provenance_page('c023_2024_et_00239','et_ocs_023_2024',pages([37])).
et_clause_scope('c023_2024_et_00239','noncontracted_lot_iv').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00240','ET 12.6','Tabela 13- Estimativa lote IV').
clause_of('c023_2024_et_00240','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',240,'Tabela 13- Estimativa lote IV').
et_source_item('et_ocs_023_2024',240,'pagina_38').
et_source_location('et_ocs_023_2024',240,pages([38])).
et_specification('et_ocs_023_2024',240,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','Tabela 13- Estimativa lote IV').
et_provenance('c023_2024_et_00240','et_ocs_023_2024',paragraphs([240])).
et_provenance_page('c023_2024_et_00240','et_ocs_023_2024',pages([38])).
et_clause_scope('c023_2024_et_00240','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00241','ET 12.6','Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário)').
clause_of('c023_2024_et_00241','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',241,'Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário)').
et_source_item('et_ocs_023_2024',241,'pagina_38').
et_source_location('et_ocs_023_2024',241,pages([38])).
et_specification('et_ocs_023_2024',241,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','Valor total do Id Id Descrição do certificado Quantidade Valor unitário (Quantidade x Valor unitário)').
et_provenance('c023_2024_et_00241','et_ocs_023_2024',paragraphs([241])).
et_provenance_page('c023_2024_et_00241','et_ocs_023_2024',pages([38])).
et_clause_scope('c023_2024_et_00241','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00242','ET 12.6','DE A Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1)').
clause_of('c023_2024_et_00242','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',242,'DE A Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1)').
et_source_item('et_ocs_023_2024',242,'pagina_38').
et_source_location('et_ocs_023_2024',242,pages([38])).
et_specification('et_ocs_023_2024',242,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','DE A Certificado digital SSL de 1 Até 15 R$ 1.705,60 R$ 25.584,00 Servidor ICP-Brasil (A1) Certificado digital SSL de 2 Até 10 R$ 1.650,00 R$ 16.500,00 Cliente ICP-Brasil (A1)').
et_provenance('c023_2024_et_00242','et_ocs_023_2024',paragraphs([242])).
et_provenance_page('c023_2024_et_00242','et_ocs_023_2024',pages([38])).
et_clause_scope('c023_2024_et_00242','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00243','ET 12.6','I Certificado digital para').
clause_of('c023_2024_et_00243','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',243,'I Certificado digital para').
et_source_item('et_ocs_023_2024',243,'pagina_38').
et_source_location('et_ocs_023_2024',243,pages([38])).
et_specification('et_ocs_023_2024',243,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','I Certificado digital para').
et_provenance('c023_2024_et_00243','et_ocs_023_2024',paragraphs([243])).
et_provenance_page('c023_2024_et_00243','et_ocs_023_2024',pages([38])).
et_clause_scope('c023_2024_et_00243','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00244','ET 12.6','S 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) BN P Certificado digital SPB ¥ 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 CÓ Valor total global ==> R$ 107.179,00').
clause_of('c023_2024_et_00244','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',244,'S 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) BN P Certificado digital SPB ¥ 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 CÓ Valor total global ==> R$ 107.179,00').
et_source_item('et_ocs_023_2024',244,'pagina_38').
et_source_location('et_ocs_023_2024',244,pages([38])).
et_specification('et_ocs_023_2024',244,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','S 3 Até 10 R$ 1.967,50 R$ 19.675,00 Assinatura ICP-Brasil (A1) BN P Certificado digital SPB ¥ 4 Sistema de Pagamentos Até 20 R$ 1.881,00 R$ 37.620,00 Brasileiro (A1) 5 Visitas solicitadas Até 20 R$ 390,00 R$ 7.800,00 CÓ Valor total global ==> R$ 107.179,00').
et_provenance('c023_2024_et_00244','et_ocs_023_2024',paragraphs([244])).
et_provenance_page('c023_2024_et_00244','et_ocs_023_2024',pages([38])).
et_clause_scope('c023_2024_et_00244','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00245','ET 12.7','12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento - Até 20 R$ 1.890,00 R$ 37.800,00 CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00').
clause_of('c023_2024_et_00245','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',245,'12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento - Até 20 R$ 1.890,00 R$ 37.800,00 CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00').
et_source_item('et_ocs_023_2024',245,'12.7').
et_source_location('et_ocs_023_2024',245,pages([38])).
et_specification('et_ocs_023_2024',245,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.7. LOTE V: Certificado digital Módulo de compensação de boletos de pagamento - CMP (A1) Tabela 14- Estimativa lote V Valor total do Id Valor Id Descrição do certificado Quantidade (Quantidade unitário x Valor unitário) Certificado digital Módulo de 1 compensação de boletos de pagamento - Até 20 R$ 1.890,00 R$ 37.800,00 CMP (A1) 2 Visitas solicitadas Até 10 R$ 700,00 R$ 7.000,00 Valor total global ==> R$ 44.800,00').
et_provenance('c023_2024_et_00245','et_ocs_023_2024',paragraphs([245])).
et_provenance_page('c023_2024_et_00245','et_ocs_023_2024',pages([38])).
et_clause_scope('c023_2024_et_00245','noncontracted_lot_v').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00246','ET 12.8','12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id R Id Descrição do certificado Quantidade Valor unitário (Quantidade x :0 Valor unitário) I ED Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 2 Até 20 R$ 1.883,00 R$ 37.660,00 G (A1) 3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 /2 4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00 /0').
clause_of('c023_2024_et_00246','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',246,'12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id R Id Descrição do certificado Quantidade Valor unitário (Quantidade x :0 Valor unitário) I ED Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 2 Até 20 R$ 1.883,00 R$ 37.660,00 G (A1) 3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 /2 4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00 /0').
et_source_item('et_ocs_023_2024',246,'12.8').
et_source_location('et_ocs_023_2024',246,pages([38])).
et_specification('et_ocs_023_2024',246,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','12.8. LOTE VI: Certificados digitais padrão ICP-Brasil (A1) servidores e serviços Tabela 15 - Estimativa lote VI Valor total do Id R Id Descrição do certificado Quantidade Valor unitário (Quantidade x :0 Valor unitário) I ED Certificado digital FGC - Fundo 1 Até 20 R$ 1.890,00 R$ 37.800,00 Garantidor de Crédito (A1) Certificado digital Cadastro Positivo 2 Até 20 R$ 1.883,00 R$ 37.660,00 G (A1) 3 Certificado digital Infoconv (A1) Até 20 R$ 1.750,50 R$ 35.010,00 /2 4 Visitas solicitadas Até 10 R$ 390,00 R$ 3.900,00 /0').
et_provenance('c023_2024_et_00246','et_ocs_023_2024',paragraphs([246])).
et_provenance_page('c023_2024_et_00246','et_ocs_023_2024',pages([38])).
et_clause_scope('c023_2024_et_00246','noncontracted_lot_vi').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00247','ET 12.8','Valor total global ==> R$ 114.370,00').
clause_of('c023_2024_et_00247','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',247,'Valor total global ==> R$ 114.370,00').
et_source_item('et_ocs_023_2024',247,'pagina_39').
et_source_location('et_ocs_023_2024',247,pages([39])).
et_specification('et_ocs_023_2024',247,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','Valor total global ==> R$ 114.370,00').
et_provenance('c023_2024_et_00247','et_ocs_023_2024',paragraphs([247])).
et_provenance_page('c023_2024_et_00247','et_ocs_023_2024',pages([39])).
et_clause_scope('c023_2024_et_00247','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00248','ET 12.8','I DE A S BN P CÓ R').
clause_of('c023_2024_et_00248','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',248,'I DE A S BN P CÓ R').
et_source_item('et_ocs_023_2024',248,'pagina_39').
et_source_location('et_ocs_023_2024',248,pages([39])).
et_specification('et_ocs_023_2024',248,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','I DE A S BN P CÓ R').
et_provenance('c023_2024_et_00248','et_ocs_023_2024',paragraphs([248])).
et_provenance_page('c023_2024_et_00248','et_ocs_023_2024',pages([39])).
et_clause_scope('c023_2024_et_00248','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00249','ET 12.8',':0 I ED').
clause_of('c023_2024_et_00249','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',249,':0 I ED').
et_source_item('et_ocs_023_2024',249,'pagina_39').
et_source_location('et_ocs_023_2024',249,pages([39])).
et_specification('et_ocs_023_2024',249,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item',':0 I ED').
et_provenance('c023_2024_et_00249','et_ocs_023_2024',paragraphs([249])).
et_provenance_page('c023_2024_et_00249','et_ocs_023_2024',pages([39])).
et_clause_scope('c023_2024_et_00249','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00250','ET 12.8','G').
clause_of('c023_2024_et_00250','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',250,'G').
et_source_item('et_ocs_023_2024',250,'pagina_39').
et_source_location('et_ocs_023_2024',250,pages([39])).
et_specification('et_ocs_023_2024',250,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','G').
et_provenance('c023_2024_et_00250','et_ocs_023_2024',paragraphs([250])).
et_provenance_page('c023_2024_et_00250','et_ocs_023_2024',pages([39])).
et_clause_scope('c023_2024_et_00250','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00251','ET 12.8','/2 /0').
clause_of('c023_2024_et_00251','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',251,'/2 /0').
et_source_item('et_ocs_023_2024',251,'pagina_39').
et_source_location('et_ocs_023_2024',251,pages([39])).
et_specification('et_ocs_023_2024',251,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','/2 /0').
et_provenance('c023_2024_et_00251','et_ocs_023_2024',paragraphs([251])).
et_provenance_page('c023_2024_et_00251','et_ocs_023_2024',pages([39])).
et_clause_scope('c023_2024_et_00251','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00252','ET 13','13. MATRIZ DE RISCO Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco Período sem Diligência da DE A Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução contratual. penalidades. Fatos retardadores ou impeditivos da Período sem execução do Contrato próprios do certificado digital e Planejamento Contratada I risco ordinário da atividade empresarial ou da execução. aplicação de penalidades. empresarial. S BN P Risco Atinente Cumprimento pelo BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. necessárias a regular execução contratual. CÓ Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade empresarial, Planejamento diminuição do lucro Contratada bem como por erro da Contratada na tributário. da Contratada. avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção cambial serviço. (hedge). Elevaomo dos custos operacionais Risco da para o desenvolvimento da atividade Atividade empresarial em geral e para a Aumento do custo Empresarial Reajuste anual de execuomo do objeto em particular, do produto e/ou do BNDES preço. tais como aumento de preoo de serviço. insumos, prestadores de servioo e mmo de obra. Elevaomo dos custos operacionais definidos na linha anterior, quando Planejamento superior ao tndice de reajuste Aumento do custo Contratada empresarial. previsto na Cliusula de Equiltbrio do produto e/ou do Econ{mico- Financeiro do Contrato. servioo. R :0 Ressarcimento, pela I Geração de custos Contratada, ou ED trabalhistas e/ou Responsabilização do BNDES por retenção de previdenciários para Riscos verbas trabalhistas e previdenciárias pagamento e o BNDES, além de Trabalhista e dos profissionais da Contratada compensação com Contratada eventuais honorários Previdenciário alocados na execução do objeto valores a esta G advocatícios, multas contratual. devidos, da quantia e verbas despendida pelo sucumbenciais. BNDES. /2 /0').
clause_of('c023_2024_et_00252','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',252,'13. MATRIZ DE RISCO Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco Período sem Diligência da DE A Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução contratual. penalidades. Fatos retardadores ou impeditivos da Período sem execução do Contrato próprios do certificado digital e Planejamento Contratada I risco ordinário da atividade empresarial ou da execução. aplicação de penalidades. empresarial. S BN P Risco Atinente Cumprimento pelo BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. necessárias a regular execução contratual. CÓ Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade empresarial, Planejamento diminuição do lucro Contratada bem como por erro da Contratada na tributário. da Contratada. avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção cambial serviço. (hedge). Elevaomo dos custos operacionais Risco da para o desenvolvimento da atividade Atividade empresarial em geral e para a Aumento do custo Empresarial Reajuste anual de execuomo do objeto em particular, do produto e/ou do BNDES preço. tais como aumento de preoo de serviço. insumos, prestadores de servioo e mmo de obra. Elevaomo dos custos operacionais definidos na linha anterior, quando Planejamento superior ao tndice de reajuste Aumento do custo Contratada empresarial. previsto na Cliusula de Equiltbrio do produto e/ou do Econ{mico- Financeiro do Contrato. servioo. R :0 Ressarcimento, pela I Geração de custos Contratada, ou ED trabalhistas e/ou Responsabilização do BNDES por retenção de previdenciários para Riscos verbas trabalhistas e previdenciárias pagamento e o BNDES, além de Trabalhista e dos profissionais da Contratada compensação com Contratada eventuais honorários Previdenciário alocados na execução do objeto valores a esta G advocatícios, multas contratual. devidos, da quantia e verbas despendida pelo sucumbenciais. BNDES. /2 /0').
et_source_item('et_ocs_023_2024',252,'13').
et_source_location('et_ocs_023_2024',252,pages([40])).
et_specification('et_ocs_023_2024',252,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','13. MATRIZ DE RISCO Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco Período sem Diligência da DE A Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução contratual. penalidades. Fatos retardadores ou impeditivos da Período sem execução do Contrato próprios do certificado digital e Planejamento Contratada I risco ordinário da atividade empresarial ou da execução. aplicação de penalidades. empresarial. S BN P Risco Atinente Cumprimento pelo BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. necessárias a regular execução contratual. CÓ Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade empresarial, Planejamento diminuição do lucro Contratada bem como por erro da Contratada na tributário. da Contratada. avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção cambial serviço. (hedge). Elevaomo dos custos operacionais Risco da para o desenvolvimento da atividade Atividade empresarial em geral e para a Aumento do custo Empresarial Reajuste anual de execuomo do objeto em particular, do produto e/ou do BNDES preço. tais como aumento de preoo de serviço. insumos, prestadores de servioo e mmo de obra. Elevaomo dos custos operacionais definidos na linha anterior, quando Planejamento superior ao tndice de reajuste Aumento do custo Contratada empresarial. previsto na Cliusula de Equiltbrio do produto e/ou do Econ{mico- Financeiro do Contrato. servioo. R :0 Ressarcimento, pela I Geração de custos Contratada, ou ED trabalhistas e/ou Responsabilização do BNDES por retenção de previdenciários para Riscos verbas trabalhistas e previdenciárias pagamento e o BNDES, além de Trabalhista e dos profissionais da Contratada compensação com Contratada eventuais honorários Previdenciário alocados na execução do objeto valores a esta G advocatícios, multas contratual. devidos, da quantia e verbas despendida pelo sucumbenciais. BNDES. /2 /0').
et_provenance('c023_2024_et_00252','et_ocs_023_2024',paragraphs([252])).
et_provenance_page('c023_2024_et_00252','et_ocs_023_2024',pages([40])).
et_clause_scope('c023_2024_et_00252','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00253','ET 13','Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de recolhimento indevido em valor Débito ou pagamento e Risco Tributário menor ou maior que o necessário, ou crédito tributário compensação e Fiscal (não Contratada ainda de ausência de recolhimento, ou fiscal (não com valores a tributário).').
clause_of('c023_2024_et_00253','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',253,'Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de recolhimento indevido em valor Débito ou pagamento e Risco Tributário menor ou maior que o necessário, ou crédito tributário compensação e Fiscal (não Contratada ainda de ausência de recolhimento, ou fiscal (não com valores a tributário).').
et_source_item('et_ocs_023_2024',253,'pagina_41').
et_source_location('et_ocs_023_2024',253,pages([41])).
et_specification('et_ocs_023_2024',253,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de recolhimento indevido em valor Débito ou pagamento e Risco Tributário menor ou maior que o necessário, ou crédito tributário compensação e Fiscal (não Contratada ainda de ausência de recolhimento, ou fiscal (não com valores a tributário).').
et_provenance('c023_2024_et_00253','et_ocs_023_2024',paragraphs([253])).
et_provenance_page('c023_2024_et_00253','et_ocs_023_2024',pages([41])).
et_clause_scope('c023_2024_et_00253','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00254','ET 13','DE A quando devido, sem que haja culpa tributário). esta devidos, da do BNDES. quantia despendida pelo BNDES.').
clause_of('c023_2024_et_00254','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',254,'DE A quando devido, sem que haja culpa tributário). esta devidos, da do BNDES. quantia despendida pelo BNDES.').
et_source_item('et_ocs_023_2024',254,'pagina_41').
et_source_location('et_ocs_023_2024',254,pages([41])).
et_specification('et_ocs_023_2024',254,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','DE A quando devido, sem que haja culpa tributário). esta devidos, da do BNDES. quantia despendida pelo BNDES.').
et_provenance('c023_2024_et_00254','et_ocs_023_2024',paragraphs([254])).
et_provenance_page('c023_2024_et_00254','et_ocs_023_2024',pages([41])).
et_clause_scope('c023_2024_et_00254','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00255','ET 13','I').
clause_of('c023_2024_et_00255','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',255,'I').
et_source_item('et_ocs_023_2024',255,'pagina_41').
et_source_location('et_ocs_023_2024',255,pages([41])).
et_specification('et_ocs_023_2024',255,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','I').
et_provenance('c023_2024_et_00255','et_ocs_023_2024',paragraphs([255])).
et_provenance_page('c023_2024_et_00255','et_ocs_023_2024',pages([41])).
et_clause_scope('c023_2024_et_00255','general').
contract_clause('contrato_ocs_023_2024','c023_2024_et_00256','ET 14','14. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS S BN P DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) CÓ Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail R :0 I ED G /2 /0').
clause_of('c023_2024_et_00256','contrato_ocs_023_2024').
et_source_paragraph('et_ocs_023_2024',256,'14. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS S BN P DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) CÓ Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail R :0 I ED G /2 /0').
et_source_item('et_ocs_023_2024',256,'14').
et_source_location('et_ocs_023_2024',256,pages([41])).
et_specification('et_ocs_023_2024',256,'icp_brasil_personal_ecpf_certificates_lot_iii','documented_item','14. MODELO DE DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS S BN P DECLARAÇÃO DE ATENDIMENTO AOS REQUISITOS Referência: (número da Licitação) CÓ Data: __ /__ /20__ Empresa: (nome da Licitante) Declaro, na qualidade de representante legal da empresa _________________________, que a proposta comercial referente ao pregão ____/______ atende a todos os prazos, requisitos e especificações do Termo de Referência (ANEXO I) do edital. ____________ (nome e assinatura) ______________ Nome completo, telefone e e-mail R :0 I ED G /2 /0').
et_provenance('c023_2024_et_00256','et_ocs_023_2024',paragraphs([256])).
et_provenance_page('c023_2024_et_00256','et_ocs_023_2024',pages([41])).
et_clause_scope('c023_2024_et_00256','general').
et_document('et_ocs_023_2024','Contrato_OCS_023_2024.pdf','f046d1ebddec8687040b76936272abc4c348e3197fd3d4e88fbe104a4dd6a17e').
et_document_for_contract('et_ocs_023_2024','contrato_ocs_023_2024').
et_document_pdf_pages('et_ocs_023_2024',[20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41]).
et_document_link('et_ocs_023_2024','contrato_ocs_023_2024','c023_2024_main_00006').
annex_document_status('contrato_ocs_023_2024',2,'contract_annex_document').
annex_source_unit('doc_ocs_023_2024',2,'page_42',[42],'@) BNDES Classificagao: Documento Ostensivo (Lei n° 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTAS COMERCIAIS 42').
annex_source_unit('doc_ocs_023_2024',2,'page_43',[43],'so l U t I LIBERDADE DIGITAL G 50 BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL - BNDES REFERENTE: Pregao Eletrénico N.°: 13-2023 Processo: Modalidade: MENOR PRECO GLOBAL Data da negociacao: 02/01/2024 as 15h Negociacao: 30165 Licitante: SOLUTI —- SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461.647/0001-95 Inscrigao Estadual: 10.427.182-5 _Inserig¢éo Municipal: 247.8234 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 Fone: (62) 4000-1807 E-mail: licitacoes@soluti.com.br Banco: 001-Banco do Brasil S/A. Agéncia n° 3.311-1 Conta Corrente n° 22.500-2 Banco: Caixa Econ6mica Federal Agéncia n° 4520 OP: 003 Conta Corrente: 410-6 Banco: Bradesco Agéncia n°: 3351-0 Conta Corrente n°: 8651-7 Representante Legal: Isabella Cristina Borges de Siqueira, brasileira, casada, Assistente Administrativo, procuradora, CPF: 702.618.291-90 e RG 619256. ESTABELECIMENTOS VINCULADOS A EXECUCAO CONTRATUAL (MATRIZ/FILIAL): Matriz: SOLUTI— SOLUGOES EM NEGOCIOS EM INTELIGENTES S/A. CNPJ: 09.461 .647/0001-95 Enderego: R DONA GERCINA BORGES TEIXEIRA, N° 62, QUADRAF 17 LOTE 27, SETOR SUL, Goiania — GO, CEP 74.083-012 PROPOSTA COMERCIAL DO OBJETO: Contratacéo de servigos continuados para emissao de certificados digitais de clientes e servidores, por menor preco global e modo de disputa aberto e fechado, conforme as especificagées do Edital e anexos. LOTE 03 ane, Valor Item Descricao Quant. Unitario Valor Total 01 Certificado digital e-CPF, modelo A3, com token. 1500 R$ 110,00 R$165.000,00 02 Certificado digital e-CPF em nuvem modelo A3. 2500 R$50,00 R$125.000,00 UBIO 441 BBE Aoriristra FW ee ulice ig lu BD soutrrez soluti.com.br 43').
annex_source_unit('doc_ocs_023_2024',2,'page_44',[44],'Renovagao do certificado digital e-CPF A3. 750 R$65,00 R$48.750,00 04 Visitas 60 R$10,00 R$600,00 Valor total: Trezentos e trinta e nove mil trezentos e cinquenta reais. RS 339.350,00 > Marca da Certificado: AC SOLUTI — ICP-Brasil; > Marca/Modelo Token: Feitian, e-PASS 2003; O Licitante Soluti Solugdes em Negocios Inteligentes S.A declara ter ciéncia e aceitar todas as exigéncias do Edital do Pregao em referéncia, bem como todas as condigdes de execugao do objeto, propondo sua execugao pelo valor global de R$ 339.350,00 (trezentos e trinta e nove mil trezentos e cinquenta reais), observado(s) o(s) valor(es) unitario(s) cotado(s) na(s) planilha(s) acima. Declara ainda, conforme disposto no Anexo I da Instrugéo Normativa SGD/ME n° 01/2019, baseada no Acordao n° 2.569/2018 do Plenario do TCU, a nao ocorréncia de registro de oportunidade, em atengao a garantia dos principios da isonomia e da selegao da proposta mais vantajosa. Declara, outrossim, que 0 valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuicdes, transporte, viagens, seguro e insumos), necessarios ao cumprimento integral do objeto. Por fim, o Licitante Soluti Solugdes em Negocios Inteligentes S.A informa que a validade da presente proposta é de 60 (sessenta) dias. Dados da Autoridade competente que assinara 0 Contrato: Nome: Isabella Cristina Borges de Siqueira Cargo: Procuradora Documento de Identidade: n° 619256 CPF n° 702.618.291-90 Residente e domiciliado em: Goiania~-GO ASINSTURADOCONTRATON Preencher link com as informacoes do fiscal do contrato/financeiro e informagdes de faturamento: > https://soluti.movidesk.com/form/7655/. Link para solicitagao de entrega e envio do anexo do empenho, ordem de fornecimento ou autorizagao de compra: > https://soluti.movidesk.com/form/7653/. UBIO 441 BBE Matriz Aorinistrativa: &y. (20,17 Fy ulice i ta $2108 163.0 “YGS5 2. New Yar''s, © souti-ez Goigns GOCER vos ean soluti.com.br 44').
annex_source_unit('doc_ocs_023_2024',2,'page_45',[45],'TIBERDADE DIGITAL Goiania, 02 de janeiro de 2.024 Atenciosamente, T9.461.647/0001-95 1 SOLUTI SOLUCGES EM NEGOCIOS } INTELIGENTES LTDA Urals, 6 6 : 136 0° 797 QAFA4 L36E Sh 10D3A-@ Unatalic, Cwatixe) Biguda dquo. ek SS CER 4D) -GO Isabella Cristina Borges de Siqueira I GOIANIA-G Procuradora 09.464.647/0001-95 Fl ey ulice: dig tu Dsoutices soluti.com.br 45').
annex_document_status('contrato_ocs_023_2024',3,'contract_annex_document').
annex_source_unit('doc_ocs_023_2024',3,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III ± MATRIZ DE RISCOS Categoria do Alocação Descrição Consequência Medidas Mitigadoras Risco do Risco DE A Período sem Diligência da Atraso na execução do objeto certificado digital e Contratada na Contratada contratual por culpa da Contratada. aplicação de execução contratual. penalidades. I Fatos retardadores ou impeditivos da Período sem S execução do Contrato próprios do certificado digital e Planejamento Contratada BN P risco ordinário da atividade empresarial ou da execução. aplicação de penalidades. empresarial. Cumprimento pelo Risco Atinente BNDES das Ao Tempo da Atraso na execução do objeto Período sem atividades BNDES Execução contratual por culpa do BNDES certificado digital. CÓ necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito Aumento do custo ou de força maior, bem como o do produto e/ou do Revisão de preço. BNDES retardamento determinado pelo serviço. BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do resultado ou Aumento ou de mudança da atividade empresarial, Planejamento diminuição do lucro Contratada bem como por erro da Contratada na tributário. da Contratada. avaliação da hipótese de incidência tributária. Instrumentos Aumento do custo financeiros Variação da taxa de câmbio do produto e/ou do Contratada de proteção cambial serviço. (hedge). Elevaomo dos custos operacionais Risco da para o desenvolvimento da atividade Atividade empresarial em geral e para a Aumento do custo Empresarial Reajuste anual de execuomo do objeto em particular, do produto e/ou do BNDES preço. tais como aumento de preoo de serviço. insumos, prestadores de servioo e mmo de obra. Elevaomo dos custos operacionais definidos na linha anterior, quando Planejamento superior ao tndice de reajuste R Aumento do custo Contratada 4 empresarial. previsto na Cliusula de Equiltbrio do produto e/ou do :0 Econ{mico- Financeiro do Contrato. servioo. I ED 11 Ressarcimento, pela Geração de custos Contratada, ou trabalhistas e/ou Responsabilização do BNDES por retenção de 4 previdenciários para G Riscos verbas trabalhistas e previdenciárias pagamento e 02 o BNDES, além de Trabalhista e dos profissionais da Contratada compensação com Contratada eventuais honorários Previdenciário alocados na execução do objeto valores a esta advocatícios, multas /2 contratual. devidos, da quantia e verbas despendida pelo sucumbenciais. 1 BNDES. /0 22 46').
annex_source_unit('doc_ocs_023_2024',3,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Ressarcimento, pela Contratada, Responsabilização do BNDES por ou retenção de recolhimento indevido em valor Débito ou pagamento e Risco Tributário menor ou maior que o necessário, ou crédito tributário compensação e Fiscal (não Contratada ainda de ausência de recolhimento, ou fiscal (não com valores a tributário). DE A quando devido, sem que haja culpa tributário). esta devidos, da do BNDES. quantia despendida pelo BNDES. I S BN P CÓ R 4 :0 I ED 11 4 G 02 1 /2 /0 22 47').
annex_document_status('contrato_ocs_023_2024',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_023_2024',4,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DE A SOLUTI – SOLUÇÕES EM NEGÓCIOS INTELIGENTES S/A, com sede na Rua Dona Gercina Borges Teixeira, n° 62, Quadra F 17, Lote 27, Setor Sul, Goiânia – GO, CEP 74.083- 012, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 09.461.647/0001-95, por I S intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, BN P se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de CÓ Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 023/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA R 4 :0 I As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito ED 11 das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 4 G 02 I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter /2 acesso; 1 /0 22').
annex_source_unit('doc_ocs_023_2024',4,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; DE A III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; I IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e S BN P jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 023/2024. CÓ CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 023/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 023/2024, para imediata R 4 devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade :0 I ED 11 deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 4 G seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de 02 fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o 1 /2 /0 22').
annex_source_unit('doc_ocs_023_2024',4,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único DE A O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do I Contrato OCS nº 023/2024, a observância do presente Termo, adotando todas as precauções e S BN P medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CÓ CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o R 4 consentimento específico do titular de dados pessoais, quando necessário ao :0 I cumprimento de obrigação legal ou regulatória, à execução de política pública, ao ED 11 exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. 4 G 02 a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo /2 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, 1 /0 22').
annex_source_unit('doc_ocs_023_2024',4,'page_51',[51],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas DE A na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. I S BN P CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou CÓ violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 023/2024. DE ACORDO, R 4 :0 I ED 11 Rio de Janeiro, de de 20 . 4 G 02 1 /2 RESPONSÁVEL /0 22').
annex_document_status('contrato_ocs_023_2024',5,'template_only').
annex_source_unit('doc_ocs_023_2024',5,'page_52',[52],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado DE A simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de I propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas S BN P Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CÓ CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 023/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: R VI. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter 4 :0 acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO I ED 11 SISTEMA BNDES; 4 VII. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de G 02 captações de recursos, de marketing, de clientes e respectivas informações, armazenadas /2 sob qualquer forma, inclusive informatizadas; 1 /0 22').
annex_source_unit('doc_ocs_023_2024',5,'page_53',[53],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VIII. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; DE A IX. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; X. Documentos e informações utilizados na execução dos serviços do contrato OCS nº I 023/2024. S BN P CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste CÓ Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 023/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 023/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob R 4 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa :0 I ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO ED 11 SISTEMA BNDES. 4 G Parágrafo Único 02 O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas 1 /2 do presente instrumento sejam efetivamente observadas. /0 22').
annex_source_unit('doc_ocs_023_2024',5,'page_54',[54],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua DE A ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA I O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do S BN P Contrato OCS nº 023/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados CÓ Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: c) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e d) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, R 4 :0 inclusive sobre o vazamento de dados pessoais. I ED 11 4 G 02 1 /2 /0 22').
annex_source_unit('doc_ocs_023_2024',5,'page_55',[55],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou DE A violação. CLÁUSULA OITAVA I As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação S BN P de serviços objeto do Contrato OCS nº 023/2024, e abrangem as informações presentes e futuras. CÓ DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL R 4 :0 I ED 11 4 G 02 1 /2 /0 22').
document_unit_parent('c023_2024_norm_0001','c023_2024_main_00006').
contract_provenance('c023_2024_norm_0001','doc_ocs_023_2024',paragraphs([6])).
contract_provenance_page('c023_2024_norm_0001','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores (lote III - certificados digitais padrão ICP- Brasil pessoa física), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta R').
clause_of('c023_2024_norm_0001','contrato_ocs_023_2024').
contract_legal_relation('c023_2024_norm_0001','duty_to_act','c023_2024_provider','perform_contracted_service','none','general').
contract_action_target('c023_2024_norm_0001','perform_contracted_service','icp_brasil_personal_ecpf_certificates_lot_iii').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c023_2024_lm_0001','duty_to_act').
instance_of('c023_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0001','c023_2024_norm_0001').
legal_moment_bearer('c023_2024_lm_0001','c023_2024_provider').
legal_moment_action('c023_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c023_2024_lm_0001','none').
legal_moment_part_of_agreement('c023_2024_lm_0001','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0001','duty_to_act','c023_2024_provider','perform_contracted_service').
document_unit_parent('c023_2024_norm_0002','c023_2024_main_00222').
contract_provenance('c023_2024_norm_0002','doc_ocs_023_2024',paragraphs([222])).
contract_provenance_page('c023_2024_norm_0002','doc_ocs_023_2024',pages([14])).
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0002','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','I quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos').
clause_of('c023_2024_norm_0002','contrato_ocs_023_2024').
contract_legal_relation('c023_2024_norm_0002','right_to_action','c023_2024_customer','audit_contract_execution','none','general').
contract_action_target('c023_2024_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c023_2024_lm_0002','right_to_action').
instance_of('c023_2024_lm_0002','sc_entitlement').
legal_moment_source('c023_2024_lm_0002','c023_2024_norm_0002').
legal_moment_bearer('c023_2024_lm_0002','c023_2024_customer').
legal_moment_action('c023_2024_lm_0002','audit_contract_execution').
legal_moment_condition('c023_2024_lm_0002','none').
legal_moment_part_of_agreement('c023_2024_lm_0002','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0002','right_to_action','c023_2024_customer','audit_contract_execution').
document_unit_parent('c023_2024_norm_0003','c023_2024_main_00173').
contract_provenance('c023_2024_norm_0003','doc_ocs_023_2024',paragraphs([173])).
contract_provenance_page('c023_2024_norm_0003','doc_ocs_023_2024',pages([11])).
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0003','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante').
clause_of('c023_2024_norm_0003','contrato_ocs_023_2024').
contract_legal_relation('c023_2024_norm_0003','duty_to_act','c023_2024_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c023_2024_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c023_2024_lm_0003','duty_to_act').
instance_of('c023_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0003','c023_2024_norm_0003').
legal_moment_bearer('c023_2024_lm_0003','c023_2024_provider').
legal_moment_action('c023_2024_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c023_2024_lm_0003','none').
legal_moment_part_of_agreement('c023_2024_lm_0003','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0003','duty_to_act','c023_2024_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c023_2024_norm_0004','c023_2024_main_00006').
contract_provenance('c023_2024_norm_0004','doc_ocs_023_2024',paragraphs([6])).
contract_provenance_page('c023_2024_norm_0004','doc_ocs_023_2024',pages([1])).
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de emissão de certificados digitais de clientes e servidores (lote III - certificados digitais padrão ICP- Brasil pessoa física), conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 013/2023 - BNDES) e da proposta R').
clause_of('c023_2024_norm_0004','contrato_ocs_023_2024').
contract_legal_relation('c023_2024_norm_0004','duty_to_act','c023_2024_provider','issue_icp_brasil_digital_certificates','none','general').
contract_action_target('c023_2024_norm_0004','issue_icp_brasil_digital_certificates','customer_digital_certificates').
action_type('issue_icp_brasil_digital_certificates').
action_label('issue_icp_brasil_digital_certificates','issue icp brasil digital certificates').
instance_of('c023_2024_lm_0004','duty_to_act').
instance_of('c023_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0004','c023_2024_norm_0004').
legal_moment_bearer('c023_2024_lm_0004','c023_2024_provider').
legal_moment_action('c023_2024_lm_0004','issue_icp_brasil_digital_certificates').
legal_moment_condition('c023_2024_lm_0004','none').
legal_moment_part_of_agreement('c023_2024_lm_0004','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0004','duty_to_act','c023_2024_provider','issue_icp_brasil_digital_certificates').
document_unit_parent('c023_2024_norm_0005','c023_2024_et_00140').
et_provenance('c023_2024_norm_0005','et_ocs_023_2024',paragraphs([140])).
et_provenance_page('c023_2024_norm_0005','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_norm_0005','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0005','ET 4.6.1','4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
clause_of('c023_2024_norm_0005','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0005','duty_to_act','c023_2024_provider','validate_certificate_request_documents','none','general').
et_action_target('c023_2024_norm_0005','validate_certificate_request_documents','customer_certificate_request_documents').
action_type('validate_certificate_request_documents').
action_label('validate_certificate_request_documents','validate certificate request documents').
instance_of('c023_2024_lm_0005','duty_to_act').
instance_of('c023_2024_lm_0005','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0005','c023_2024_norm_0005').
legal_moment_bearer('c023_2024_lm_0005','c023_2024_provider').
legal_moment_action('c023_2024_lm_0005','validate_certificate_request_documents').
legal_moment_condition('c023_2024_lm_0005','none').
legal_moment_part_of_agreement('c023_2024_lm_0005','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0005','duty_to_act','c023_2024_provider','validate_certificate_request_documents').
document_unit_parent('c023_2024_norm_0006','c023_2024_et_00139').
et_provenance('c023_2024_norm_0006','et_ocs_023_2024',paragraphs([139])).
et_provenance_page('c023_2024_norm_0006','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_norm_0006','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0006','ET 4.6','4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
clause_of('c023_2024_norm_0006','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0006','duty_to_act','c023_2024_customer','send_certificate_request_documents_to_provider','none','general').
et_action_target('c023_2024_norm_0006','send_certificate_request_documents_to_provider','customer_certificate_request_documents').
action_type('send_certificate_request_documents_to_provider').
action_label('send_certificate_request_documents_to_provider','send certificate request documents to provider').
instance_of('c023_2024_lm_0006','duty_to_act').
instance_of('c023_2024_lm_0006','sc_burden_or_lack').
legal_moment_source('c023_2024_lm_0006','c023_2024_norm_0006').
legal_moment_bearer('c023_2024_lm_0006','c023_2024_customer').
legal_moment_action('c023_2024_lm_0006','send_certificate_request_documents_to_provider').
legal_moment_condition('c023_2024_lm_0006','none').
legal_moment_part_of_agreement('c023_2024_lm_0006','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0006','duty_to_act','c023_2024_customer','send_certificate_request_documents_to_provider').
document_unit_parent('c023_2024_norm_0007','c023_2024_et_00141').
et_provenance('c023_2024_norm_0007','et_ocs_023_2024',paragraphs([141])).
et_provenance_page('c023_2024_norm_0007','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_norm_0007','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0007','ET 4.7','4.7. A Contratada deve disponibilizar procedimento com passo-a-passo para o pedido e a emissão de cada tipo de certificado digital, inclusive com os comandos para gerar os arquivos de pedidos (arquivo com informações de uma requisição de certificado - .csr) quando necessários, em até 5 (cinco) dias úteis após a assinatura do contrato. R').
clause_of('c023_2024_norm_0007','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0007','duty_to_act','c023_2024_provider','deliver_certificate_request_and_issuance_instructions','none','general').
et_action_target('c023_2024_norm_0007','deliver_certificate_request_and_issuance_instructions','customer_certificate_request_procedures').
action_type('deliver_certificate_request_and_issuance_instructions').
action_label('deliver_certificate_request_and_issuance_instructions','deliver certificate request and issuance instructions').
instance_of('c023_2024_lm_0007','duty_to_act').
instance_of('c023_2024_lm_0007','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0007','c023_2024_norm_0007').
legal_moment_bearer('c023_2024_lm_0007','c023_2024_provider').
legal_moment_action('c023_2024_lm_0007','deliver_certificate_request_and_issuance_instructions').
legal_moment_condition('c023_2024_lm_0007','none').
legal_moment_part_of_agreement('c023_2024_lm_0007','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0007','duty_to_act','c023_2024_provider','deliver_certificate_request_and_issuance_instructions').
document_unit_parent('c023_2024_norm_0008','c023_2024_et_00134').
et_provenance('c023_2024_norm_0008','et_ocs_023_2024',paragraphs([134])).
et_provenance_page('c023_2024_norm_0008','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_norm_0008','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0008','ET 4.2','4.2. Ocorrendo eventuais problemas não motivados pelo BNDES, com a Autoridade DE A Certificadora ou com a cadeia de certificação, que provoquem a revogação prevista ou planejada de qualquer certificado emitido para o BNDES, a Contratada deverá comunicar o BNDES antecipadamente e reemitir ou substituir qualquer certificado por outro novo, respeitando o prazo de até 10 (dez) dias corridos antes do evento de revogação, sem ônus adicionais para o BNDES. I S').
clause_of('c023_2024_norm_0008','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0008','duty_to_act','c023_2024_provider','notify_and_reissue_or_replace_revoked_certificates','if_planned_revocation_not_caused_by_customer','general').
et_action_target('c023_2024_norm_0008','notify_and_reissue_or_replace_revoked_certificates','customer_digital_certificates').
action_type('notify_and_reissue_or_replace_revoked_certificates').
action_label('notify_and_reissue_or_replace_revoked_certificates','notify and reissue or replace revoked certificates').
instance_of('c023_2024_lm_0008','duty_to_act').
instance_of('c023_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0008','c023_2024_norm_0008').
legal_moment_bearer('c023_2024_lm_0008','c023_2024_provider').
legal_moment_action('c023_2024_lm_0008','notify_and_reissue_or_replace_revoked_certificates').
legal_moment_condition('c023_2024_lm_0008','if_planned_revocation_not_caused_by_customer').
legal_moment_part_of_agreement('c023_2024_lm_0008','contrato_ocs_023_2024').
document_unit_parent('c023_2024_norm_0009','c023_2024_et_00135').
et_provenance('c023_2024_norm_0009','et_ocs_023_2024',paragraphs([135])).
et_provenance_page('c023_2024_norm_0009','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_norm_0009','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0009','ET 4.3','4.3. Em caso de revogação inesperada, por problemas não motivados pelo BNDES, os BN P certificados atingidos deverão ser reemitidos ou substituídos em um prazo de até 2 (dois) dias corridos, contados a partir data do evento de revogação e antes da data de publicação da LCR (Lista de Certificados Revogados) da respectiva AC.').
clause_of('c023_2024_norm_0009','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0009','duty_to_act','c023_2024_provider','reissue_or_replace_revoked_certificates','if_unexpected_revocation_not_caused_by_customer','general').
et_action_target('c023_2024_norm_0009','reissue_or_replace_revoked_certificates','customer_digital_certificates').
action_type('reissue_or_replace_revoked_certificates').
action_label('reissue_or_replace_revoked_certificates','reissue or replace revoked certificates').
instance_of('c023_2024_lm_0009','duty_to_act').
instance_of('c023_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0009','c023_2024_norm_0009').
legal_moment_bearer('c023_2024_lm_0009','c023_2024_provider').
legal_moment_action('c023_2024_lm_0009','reissue_or_replace_revoked_certificates').
legal_moment_condition('c023_2024_lm_0009','if_unexpected_revocation_not_caused_by_customer').
legal_moment_part_of_agreement('c023_2024_lm_0009','contrato_ocs_023_2024').
document_unit_parent('c023_2024_norm_0010','c023_2024_et_00120').
et_provenance('c023_2024_norm_0010','et_ocs_023_2024',paragraphs([120])).
et_provenance_page('c023_2024_norm_0010','et_ocs_023_2024',pages([29])).
et_clause_scope('c023_2024_norm_0010','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0010','ET 3.9.12','3.9.12.A Contratada deverá prestar efetivo suporte à instalação do software necessário para DE A o funcionamento da solução nas estações de trabalho do BNDES e aos erros encontrados com a solução. A Contratada terá até 1(um) dia útil para iniciar o auxílio do suporte e até 10 (dez) dias úteis para concluir o atendimento.').
clause_of('c023_2024_norm_0010','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0010','duty_to_act','c023_2024_provider','provide_technical_support','none','general').
et_action_target('c023_2024_norm_0010','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c023_2024_lm_0010','duty_to_act').
instance_of('c023_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0010','c023_2024_norm_0010').
legal_moment_bearer('c023_2024_lm_0010','c023_2024_provider').
legal_moment_action('c023_2024_lm_0010','provide_technical_support').
legal_moment_condition('c023_2024_lm_0010','none').
legal_moment_part_of_agreement('c023_2024_lm_0010','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0010','duty_to_act','c023_2024_provider','provide_technical_support').
document_unit_parent('c023_2024_norm_0011','c023_2024_main_00245').
contract_provenance('c023_2024_norm_0011','doc_ocs_023_2024',paragraphs([245])).
contract_provenance_page('c023_2024_norm_0011','doc_ocs_023_2024',pages([15])).
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0011','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. R').
clause_of('c023_2024_norm_0011','contrato_ocs_023_2024').
contract_legal_relation('c023_2024_norm_0011','duty_to_omit','c023_2024_provider','subcontract_contracted_services','none','general').
contract_action_target('c023_2024_norm_0011','subcontract_contracted_services','contracted_services').
action_type('subcontract_contracted_services').
action_label('subcontract_contracted_services','subcontract contracted services').
instance_of('c023_2024_lm_0011','duty_to_omit').
instance_of('c023_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0011','c023_2024_norm_0011').
legal_moment_bearer('c023_2024_lm_0011','c023_2024_provider').
legal_moment_action('c023_2024_lm_0011','subcontract_contracted_services').
legal_moment_condition('c023_2024_lm_0011','none').
legal_moment_part_of_agreement('c023_2024_lm_0011','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0011','duty_to_omit','c023_2024_provider','subcontract_contracted_services').
document_unit_parent('c023_2024_norm_0012','c023_2024_et_00144').
et_provenance('c023_2024_norm_0012','et_ocs_023_2024',paragraphs([144])).
et_provenance_page('c023_2024_norm_0012','et_ocs_023_2024',pages([30])).
et_clause_scope('c023_2024_norm_0012','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0012','ET 4.10','4.10. A Contratada poderá subcontratar, sem prejuízo de suas responsabilidades contratuais e legais e mediante prévia e expressa anuência do Contratante, parcelas acessórias da /0').
clause_of('c023_2024_norm_0012','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0012','permission_to_act','c023_2024_provider','subcontract_accessory_certificate_services','with_prior_express_customer_consent','general').
et_action_target('c023_2024_norm_0012','subcontract_accessory_certificate_services','accessory_certificate_validation_services').
action_type('subcontract_accessory_certificate_services').
action_label('subcontract_accessory_certificate_services','subcontract accessory certificate services').
instance_of('c023_2024_lm_0012','permission_to_act').
instance_of('c023_2024_lm_0012','hsp_entitlement').
legal_moment_source('c023_2024_lm_0012','c023_2024_norm_0012').
legal_moment_bearer('c023_2024_lm_0012','c023_2024_provider').
legal_moment_action('c023_2024_lm_0012','subcontract_accessory_certificate_services').
legal_moment_condition('c023_2024_lm_0012','with_prior_express_customer_consent').
legal_moment_part_of_agreement('c023_2024_lm_0012','contrato_ocs_023_2024').
document_unit_parent('c023_2024_norm_0013','c023_2024_et_00045').
et_provenance('c023_2024_norm_0013','et_ocs_023_2024',paragraphs([45])).
et_provenance_page('c023_2024_norm_0013','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_norm_0013','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0013','ET 3.5.2','3.5.2. A Contratada deverá emitir os certificados digitais tipo A3 em tokens (USB físicos) ou na nuvem, conforme a solicitação do BNDES; I').
clause_of('c023_2024_norm_0013','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0013','duty_to_act','c023_2024_provider','issue_ecpf_certificates_in_token_or_cloud','according_to_customer_request','general').
et_action_target('c023_2024_norm_0013','issue_ecpf_certificates_in_token_or_cloud','customer_end_user_ecpf_certificates').
action_type('issue_ecpf_certificates_in_token_or_cloud').
action_label('issue_ecpf_certificates_in_token_or_cloud','issue ecpf certificates in token or cloud').
instance_of('c023_2024_lm_0013','duty_to_act').
instance_of('c023_2024_lm_0013','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0013','c023_2024_norm_0013').
legal_moment_bearer('c023_2024_lm_0013','c023_2024_provider').
legal_moment_action('c023_2024_lm_0013','issue_ecpf_certificates_in_token_or_cloud').
legal_moment_condition('c023_2024_lm_0013','according_to_customer_request').
legal_moment_part_of_agreement('c023_2024_lm_0013','contrato_ocs_023_2024').
document_unit_parent('c023_2024_norm_0014','c023_2024_et_00043').
document_unit_parent('c023_2024_norm_0014','c023_2024_et_00140').
et_provenance('c023_2024_norm_0014','et_ocs_023_2024',paragraphs([43,140])).
et_provenance_page('c023_2024_norm_0014','et_ocs_023_2024',pages([24,30])).
et_clause_scope('c023_2024_norm_0014','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0014','ET 3.5 / 4.6.1 – validação documental de e-CPF de pessoas físicas','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF) 4.6.1. A Contratada deve validar os documentos enviados pelo BNDES previamente à emissão dos certificados e garantir que não há pendência documental ou de entendimento processual ou documental junto à Autoridade de Registro (AR) evitando embaraços administrativos para o BNDES no momento da emissão dos certificados.').
clause_of('c023_2024_norm_0014','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0014','duty_to_act','c023_2024_provider','process_personal_data','none','general').
et_action_target('c023_2024_norm_0014','process_personal_data','customer_personal_data').
action_type('process_personal_data').
action_label('process_personal_data','process personal data').
instance_of('c023_2024_lm_0014','duty_to_act').
instance_of('c023_2024_lm_0014','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0014','c023_2024_norm_0014').
legal_moment_bearer('c023_2024_lm_0014','c023_2024_provider').
legal_moment_action('c023_2024_lm_0014','process_personal_data').
legal_moment_condition('c023_2024_lm_0014','none').
legal_moment_part_of_agreement('c023_2024_lm_0014','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0014','duty_to_act','c023_2024_provider','process_personal_data').
document_unit_parent('c023_2024_norm_0015','c023_2024_et_00043').
document_unit_parent('c023_2024_norm_0015','c023_2024_et_00139').
et_provenance('c023_2024_norm_0015','et_ocs_023_2024',paragraphs([43,139])).
et_provenance_page('c023_2024_norm_0015','et_ocs_023_2024',pages([24,30])).
et_clause_scope('c023_2024_norm_0015','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0015','ET 3.5 / 4.6 – documentação de emissão do e-CPF','3.5. Lote III: Certificados digitais padrão ICP-Brasil pessoa física (e-CPF) 4.6. O BNDES irá enviar previamente à Contratada cópia eletrônica da documentação necessária para emissão dos certificados digitais e a Contratada terá prazo de até 5 (cinco) dias úteis para análise da documentação e agendamento da validação para emissão dos certificados;').
clause_of('c023_2024_norm_0015','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0015','duty_to_act','c023_2024_customer','share_personal_data_with_provider','none','general').
et_action_target('c023_2024_norm_0015','share_personal_data_with_provider','customer_personal_data').
action_type('share_personal_data_with_provider').
action_label('share_personal_data_with_provider','share personal data with provider').
instance_of('c023_2024_lm_0015','duty_to_act').
instance_of('c023_2024_lm_0015','sc_burden_or_lack').
legal_moment_source('c023_2024_lm_0015','c023_2024_norm_0015').
legal_moment_bearer('c023_2024_lm_0015','c023_2024_customer').
legal_moment_action('c023_2024_lm_0015','share_personal_data_with_provider').
legal_moment_condition('c023_2024_lm_0015','none').
legal_moment_part_of_agreement('c023_2024_lm_0015','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0015','duty_to_act','c023_2024_customer','share_personal_data_with_provider').
document_unit_parent('c023_2024_norm_0016','c023_2024_et_00049').
et_provenance('c023_2024_norm_0016','et_ocs_023_2024',paragraphs([49])).
et_provenance_page('c023_2024_norm_0016','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_norm_0016','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0016','ET 3.5.6','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
clause_of('c023_2024_norm_0016','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0016','duty_to_act','c023_2024_provider','supply_ecpf_cloud_service_by_credentialed_trust_service_provider','none','general').
et_action_target('c023_2024_norm_0016','supply_ecpf_cloud_service_by_credentialed_trust_service_provider','customer_end_user_ecpf_certificates').
action_type('supply_ecpf_cloud_service_by_credentialed_trust_service_provider').
action_label('supply_ecpf_cloud_service_by_credentialed_trust_service_provider','supply ecpf cloud service by credentialed trust service provider').
instance_of('c023_2024_lm_0016','duty_to_act').
instance_of('c023_2024_lm_0016','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0016','c023_2024_norm_0016').
legal_moment_bearer('c023_2024_lm_0016','c023_2024_provider').
legal_moment_action('c023_2024_lm_0016','supply_ecpf_cloud_service_by_credentialed_trust_service_provider').
legal_moment_condition('c023_2024_lm_0016','none').
legal_moment_part_of_agreement('c023_2024_lm_0016','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0016','duty_to_act','c023_2024_provider','supply_ecpf_cloud_service_by_credentialed_trust_service_provider').
document_unit_parent('c023_2024_norm_0017','c023_2024_et_00049').
et_provenance('c023_2024_norm_0017','et_ocs_023_2024',paragraphs([49])).
et_provenance_page('c023_2024_norm_0017','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_norm_0017','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0017','ET 3.5.6','3.5.6. Os certificados digitais e-CPF em nuvem (A3) devem ser fornecido por empresa credenciada como Prestadora de Serviço de Confiança ± PSC, nos termos da Resolução nº 132/2017 da ICP-Brasil, para armazenamento de chaves privadas de usuários finais e serviços de assinatura digital;').
clause_of('c023_2024_norm_0017','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0017','duty_to_act','c023_2024_provider','store_end_user_private_keys','none','general').
et_action_target('c023_2024_norm_0017','store_end_user_private_keys','end_user_private_cryptographic_keys').
action_type('store_end_user_private_keys').
action_label('store_end_user_private_keys','store end user private keys').
instance_of('c023_2024_lm_0017','duty_to_act').
instance_of('c023_2024_lm_0017','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0017','c023_2024_norm_0017').
legal_moment_bearer('c023_2024_lm_0017','c023_2024_provider').
legal_moment_action('c023_2024_lm_0017','store_end_user_private_keys').
legal_moment_condition('c023_2024_lm_0017','none').
legal_moment_part_of_agreement('c023_2024_lm_0017','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0017','duty_to_act','c023_2024_provider','store_end_user_private_keys').
document_unit_parent('c023_2024_norm_0018','c023_2024_et_00050').
et_provenance('c023_2024_norm_0018','et_ocs_023_2024',paragraphs([50])).
et_provenance_page('c023_2024_norm_0018','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_norm_0018','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0018','ET 3.5.6.1','3.5.6.1. O serviço contratado deve incluir solicitação e emissão de certificados digitais, armazenamento de certificados digitais em Hardware Security Module (HSM) e gestão dos certificados digitais;').
clause_of('c023_2024_norm_0018','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0018','duty_to_act','c023_2024_provider','store_and_manage_ecpf_certificates_in_hsm','none','general').
et_action_target('c023_2024_norm_0018','store_and_manage_ecpf_certificates_in_hsm','customer_end_user_ecpf_certificates').
action_type('store_and_manage_ecpf_certificates_in_hsm').
action_label('store_and_manage_ecpf_certificates_in_hsm','store and manage ecpf certificates in hsm').
instance_of('c023_2024_lm_0018','duty_to_act').
instance_of('c023_2024_lm_0018','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0018','c023_2024_norm_0018').
legal_moment_bearer('c023_2024_lm_0018','c023_2024_provider').
legal_moment_action('c023_2024_lm_0018','store_and_manage_ecpf_certificates_in_hsm').
legal_moment_condition('c023_2024_lm_0018','none').
legal_moment_part_of_agreement('c023_2024_lm_0018','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0018','duty_to_act','c023_2024_provider','store_and_manage_ecpf_certificates_in_hsm').
document_unit_parent('c023_2024_norm_0019','c023_2024_et_00051').
et_provenance('c023_2024_norm_0019','et_ocs_023_2024',paragraphs([51])).
et_provenance_page('c023_2024_norm_0019','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_norm_0019','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0019','ET 3.5.6.2','3.5.6.2. O serviço em nuvem deve ser acessado com uso de identificação do usuário por login, senha e 2º fator de autenticação;').
clause_of('c023_2024_norm_0019','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0019','duty_to_act','c023_2024_provider','require_two_factor_user_authentication','none','general').
et_action_target('c023_2024_norm_0019','require_two_factor_user_authentication','customer_ecpf_cloud_service').
action_type('require_two_factor_user_authentication').
action_label('require_two_factor_user_authentication','require two factor user authentication').
instance_of('c023_2024_lm_0019','duty_to_act').
instance_of('c023_2024_lm_0019','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0019','c023_2024_norm_0019').
legal_moment_bearer('c023_2024_lm_0019','c023_2024_provider').
legal_moment_action('c023_2024_lm_0019','require_two_factor_user_authentication').
legal_moment_condition('c023_2024_lm_0019','none').
legal_moment_part_of_agreement('c023_2024_lm_0019','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0019','duty_to_act','c023_2024_provider','require_two_factor_user_authentication').
document_unit_parent('c023_2024_norm_0020','c023_2024_et_00054').
et_provenance('c023_2024_norm_0020','et_ocs_023_2024',paragraphs([54])).
et_provenance_page('c023_2024_norm_0020','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_norm_0020','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0020','ET 3.5.7','3.5.7. A Contratada deverá prestar suporte técnico completo para a resolução de problemas da emissão de certificados, incluindo questões de drivers e de tokens.').
clause_of('c023_2024_norm_0020','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0020','duty_to_act','c023_2024_provider','provide_technical_support','none','general').
et_action_target('c023_2024_norm_0020','provide_technical_support','customer_digital_certificate_service').
instance_of('c023_2024_lm_0020','duty_to_act').
instance_of('c023_2024_lm_0020','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0020','c023_2024_norm_0020').
legal_moment_bearer('c023_2024_lm_0020','c023_2024_provider').
legal_moment_action('c023_2024_lm_0020','provide_technical_support').
legal_moment_condition('c023_2024_lm_0020','none').
legal_moment_part_of_agreement('c023_2024_lm_0020','contrato_ocs_023_2024').
legal_relation_instance('c023_2024_norm_0020','duty_to_act','c023_2024_provider','provide_technical_support').
document_unit_parent('c023_2024_norm_0021','c023_2024_et_00056').
et_provenance('c023_2024_norm_0021','et_ocs_023_2024',paragraphs([56])).
et_provenance_page('c023_2024_norm_0021','et_ocs_023_2024',pages([24])).
et_clause_scope('c023_2024_norm_0021','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0021','ET 3.5.9','3.5.9. Na impossibilidade de emissão do certificado por site web ou videoconferência, a ED Contratada deverá garantir a execução do serviço de emissão no prazo contratado, disponibilizando postos de atendimento físicos nas cidades do Rio de Janeiro, São Paulo, Brasília e Recife, ou realizando visitas técnicas presenciais aos usuários do serviço em G qualquer uma das unidades funcionais do BNDES listadas no item 2.').
clause_of('c023_2024_norm_0021','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0021','duty_to_act','c023_2024_provider','provide_physical_certificate_validation_or_on_site_visit','if_remote_issuance_impossible','general').
et_action_target('c023_2024_norm_0021','provide_physical_certificate_validation_or_on_site_visit','customer_end_user_ecpf_certificates').
action_type('provide_physical_certificate_validation_or_on_site_visit').
action_label('provide_physical_certificate_validation_or_on_site_visit','provide physical certificate validation or on site visit').
instance_of('c023_2024_lm_0021','duty_to_act').
instance_of('c023_2024_lm_0021','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0021','c023_2024_norm_0021').
legal_moment_bearer('c023_2024_lm_0021','c023_2024_provider').
legal_moment_action('c023_2024_lm_0021','provide_physical_certificate_validation_or_on_site_visit').
legal_moment_condition('c023_2024_lm_0021','if_remote_issuance_impossible').
legal_moment_part_of_agreement('c023_2024_lm_0021','contrato_ocs_023_2024').
document_unit_parent('c023_2024_norm_0022','c023_2024_et_00063').
et_provenance('c023_2024_norm_0022','et_ocs_023_2024',paragraphs([63])).
et_provenance_page('c023_2024_norm_0022','et_ocs_023_2024',pages([25])).
et_clause_scope('c023_2024_norm_0022','general').
contract_clause('contrato_ocs_023_2024','c023_2024_norm_0022','ET 3.5.10.4','3.5.10.4. A renovação dos certificados digitais deverá ser realizada online, pelo site da entidade emissora do certificado digital, respeitando a validade do contrato e dentro da validade do certificado original.').
clause_of('c023_2024_norm_0022','contrato_ocs_023_2024').
et_legal_relation('c023_2024_norm_0022','duty_to_act','c023_2024_provider','renew_ecpf_certificate_online','within_contract_and_original_certificate_validity','general').
et_action_target('c023_2024_norm_0022','renew_ecpf_certificate_online','customer_end_user_ecpf_certificates').
action_type('renew_ecpf_certificate_online').
action_label('renew_ecpf_certificate_online','renew ecpf certificate online').
instance_of('c023_2024_lm_0022','duty_to_act').
instance_of('c023_2024_lm_0022','hsp_burden_or_lack').
legal_moment_source('c023_2024_lm_0022','c023_2024_norm_0022').
legal_moment_bearer('c023_2024_lm_0022','c023_2024_provider').
legal_moment_action('c023_2024_lm_0022','renew_ecpf_certificate_online').
legal_moment_condition('c023_2024_lm_0022','within_contract_and_original_certificate_validity').
legal_moment_part_of_agreement('c023_2024_lm_0022','contrato_ocs_023_2024').
