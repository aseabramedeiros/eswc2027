% KOA | FKM documental autocontido | OCS 334/2026
% TBox congelada: KOA_Service_Contract_TBox.pl. ABox: somente fonte PDF do contrato.
% Escopo: teams_rooms_equipment_item_I; item_I; documentos compartilhados preservados como contexto, posições limitadas ao objeto.
% OCR em páginas de proposta: [41]; OCR auxiliar de página 20 para OCS 338/2022; extração nativa das unidades normativas; caracteres de controle eliminados.
% Posições jurídicas selecionadas, não exaustivas; condições preservadas; não afirma execução de deveres.
% Matriz de riscos: linha = 100*ordinal da tabela + ordinal da linha.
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
onboarding_source('doc_ocs_334_2026','Contrato_OCS_334_2026.pdf','f1759441cf47a15d0d511cbc5f2616a773850e627f7c99c4efa892c4b9741aab',59).
fkm_document_for_contract('doc_ocs_334_2026','contrato_ocs_334_2026').
source_page('doc_ocs_334_2026',1,'CONTRATO OCS Nº 334/2026 CONTRATO SAP Nº 4400007189 CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E PHONOWAY SISTEMAS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e PHONOWAY SISTEMAS LTDA., com sede na Avenida Piraíba, nº 352, Sala Phonoway, Centro Comercial Jubran, Barueri/SP, CEP 06460-121, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0001-14; E FILIAL na Rua Samuel Meira Brasil, nº 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, Serra/RS, CEP 29167-650, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0004-67, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 016/2026 - BNDES, autorizado em 11/05/2026, conforme previsão orçamentária sob as rubricas n° 1750100051, 3101700020 e 1750100051, centro de custo nº BN30005000, BN00004000 e BN30005000, código SAP 40000346, 3010501 e 40000243, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto o fornecimento de solução Microsoft Teams Room, abrangendo o fornecimento de kits de videoconferência certificados e serviços correlatos de instalação, configuração e garantia estendida, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 016/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura. 1 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',2,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS E SERVIÇOS ACESSÓRIOS A garantia será de 60 (sessenta) meses, contados do recebimento provisório dos bens em questão e serviços acessórios, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato. Parágrafo Primeiro A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia. Parágrafo Segundo O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, decorrentes ou não dos serviços acessórios, dentro do período de garantia, no prazo de até 05 (cinco) dias úteis a contar da data de solicitação do Gestor (por e-mail), podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto. 2 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',3,'CLÁUSULA SÉTIMA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.500.000,00 (dois milhões e quinhentos mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA OITAVA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Segundo Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal 3 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',4,'exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá emitir o documento fiscal ou equivalente em meio digital e, se necessário, protocolar em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato. Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato; II. número do pedido SAP, a ser informado pelo Gestor do Contrato; III. descrição detalhada do objeto executado e dos respectivos valores; IV. período de referência da execução do objeto; V. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Estadual; VI. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; VII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; VIII. CNPJ do tomador do serviço: 33.657.248/0001-89; IX. local de entrega do objeto; X. código do produto ou material, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XI. Código Fiscal de Operações e Prestações (CFOP), levando em consideração a condição de não contribuinte do BNDES; e XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sexto Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver. 4 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',5,'Parágrafo Sétimo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Oitavo Ao documento fiscal ou equivalente legal deverão ser anexados: I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso; II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Nono Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Primeiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. 5 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',6,'Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 30/06/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada (IPEA), ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; 6 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',7,'II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA DÉCIMA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. 7 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',8,'Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 125.000,00 (cento e vinte e cinco mil reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. 8 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',9,'Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no 9 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',10,'prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; 10 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',11,'X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is). XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, a fim de que o objeto contratado não seja interrompido; XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; XVI. fornecer bens novos, sem uso prévio, e entregá-los em suas embalagens originais de fábrica, devidamente lacradas, acompanhados de seus manuais de uso e instalação, estando acondicionados em meio adequado, de forma a permitir completa segurança durante o transporte e a impedir seu uso ou deterioração até a entrega; CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: 11 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',12,'I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. 12 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',13,'Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações 13 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',14,'sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; 14 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',15,'VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no 15 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',16,'sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 16 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',17,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, José Nogueira D’Almeida Junior, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gustavo Medeiros Soares, que atualmente exerce a função de coordenador de serviço da ATI/DESET/GEAT; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença 17 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',18,'condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. 18 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',19,'CLÁUSULA DÉCIMA NONA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). 19 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',20,'Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de 20 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',21,'prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: 21 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',22,'Anexo I - Termo de Referência do Pregão Eletrônico nº 016/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA TERCEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ PHONOWAY SISTEMAS LTDA. Testemunhas: _________________________________ _________________________________ 22 Contrato OCS nº 334/2026 Contratante: BNDES Contratado: PHONOWAY SISTEMAS LTDA.').
source_page('doc_ocs_334_2026',23,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 23 ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO 1.1. A presente licitação tem por objeto a aquisição de solução de videoconferência para salas médias com sistema Microsoft Teams Room (MTR), abrangendo o fornecimento de equipamentos, acessórios e manuais técnicos, bem como serviços de instalação, configuração e garantia estendida, conforme as especificações deste documento e de seus Anexos, visando a otimização da comunicação e colaboração em ambientes de trabalho. 1.2. O objeto da contratação está dividido em dois itens, conforme a tabela abaixo: Quantidade Itens Descrição (unidades) a) a Solução MTR Completa incluindo instalação, garantia 85 e treinamento Item I b) Microfone de expansão 32 Item II c) Licença Microsoft Teams Rooms Pro (12 meses) 87 1.3. A tabela a seguir mostra a previsão de distribuição dos equipamentos da "Solução MTR Completa" (subitem ‘a’) pelas localidades do BNDES. Localidade Quantidade Rio de Janeiro 67 Brasília 8 São Paulo 7 Recife 3 TOTAL 85 2. CONDIÇÕES GERAIS DA CONTRATAÇÃO 2.1. Todos os equipamentos e componentes ofertados deverão ser novos, idênticos e sem uso anterior, e o modelo ofertado deverá estar em linha de produção, sem previsão de encerramento na data de entrega da proposta. 2.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelos licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas Especificações Técnicas. Caberá à equipe técnica a análise e o parecer final quanto à equivalência ou superioridade do desempenho ofertado, bem como sua compatibilidade com os requisitos definidos. 2.3. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. Os equipamentos e fontes devem ser do tipo bivolt com seleção automática de tensão (na faixa de 100 a 240 V) e frequência (de 50/60 Hz). Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',24,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 24 2.4. O número de série de cada equipamento deve ser único, afixado em local visível, na parte externa do equipamento. 2.5. Os dispositivos fornecidos deverão ser certificados pela Microsoft para uso com sistema Microsoft Teams Room (MTR). Essa certificação deve permanecer válida durante toda a vigência do contrato e do período de garantia estendida. A confirmação da certificação será feita através do catálogo oficial da Microsoft: https://learn.microsoft.com/pt- br/microsoftteams/rooms/certified-hardware?tabs=Windows. 3. DESCRIÇÃO DA SOLUÇÃO 3.1. A solução será composta por 2 (dois) itens, sendo o Item I composto por 2 (dois) componentes essenciais e indissociáveis: Hardware (Kit MTR e microfones de expansão), e Serviços Agregados (Implantação e garantia), e o Item II correspondente às licenças necessárias para o funcionamento da solução. 3.2. Item I – Componente de Hardware (Kit MTR e microfones de expansão): 3.2.1. Refere-se ao conjunto de equipamentos que viabiliza a realização de videoconferências para Microsoft Teams Rooms. 3.2.2. O Kit é formado, no mínimo, por uma Unidade de Processamento (Mini-PC), um Console de Controle, uma Câmera Inteligente e um Sistema de Áudio. 3.2.3. A finalidade deste componente é fornecer a infraestrutura física para as funcionalidades da solução. 3.2.4. O microfone de expansão tem o objetivo de melhorar a captação de áudio e alcance do sistema de autofalantes para salas maiores que a média observada. 3.3. Item I – Componente de Serviços Agregados (Implantação e Garantia): 3.3.1. Refere-se a todo o esforço necessário para que a solução seja entregue em pleno funcionamento. 3.3.2. A finalidade deste componente é garantir que os 85 (oitenta e cinco) kits sejam profissionalmente instalados, configurados e testados, e que o BNDES tenha a garantia exigida no item 6.3. 3.3.3. Este componente inclui, no mínimo: (i) serviços de instalação física (in loco) e configuração da solução no tenant do Microsoft 365 do BNDES; e (ii) serviços de garantia on- site de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório. 3.4. Item 2 – Componente de Software (Licenciamento): 3.4.1. Refere-se à subscrição do software Microsoft Teams Rooms Pro que ativa as funcionalidades técnicas do hardware requeridas. 3.4.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365. 4. PROPOSTAS DE PREÇOS 4.1. A Licitante deverá cotar, em valores unitários e globais, o(s) subitem(ns) (‘a’ e ‘b’ ou ‘c’) incluído(s) no Item para o qual está ofertando sua proposta, observando as seguintes premissas para a formação do preço: 4.1.1. Subitens ''a'' e ''b'' (Hardware e Serviços): Devem considerar o fornecimento integral da solução, incluindo instalação, treinamento e a garantia técnica de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',25,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 25 4.1.2. Subitem ''c'' (Licenciamento): Deve considerar o valor total para a subscrição com vigência inicial de 12 (doze) meses a partir da data de emissão do Termo de Recebimento Definitivo do licenciamento. 4.2. Nos preços cotados, deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 4.3. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 4.4. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas. 4.5. Cada contrato terá vigência de 12 (doze) meses. 4.5.1. As licenças do subitem ‘c’ deverão ser disponibilizadas com subscrição válida por 12 (doze) meses, contados da emissão do Termo de Recebimento Definitivo do licenciamento. O contrato correspondente terá vigência de 12 (doze) meses contados da data de assinatura, podendo ser prorrogado, mediante aditivo, observado o limite total de 24 (vinte e quatro) meses. 4.5.2. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato. 5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA E HABILITAÇÃO TÉCNICA 5.1. Para o Item I (Hardware e Serviços) 5.1.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de, pelo menos, 50% (cinquenta por cento) do total dos kits MTR a serem fornecidos no respectivo item, independentemente do porte, incluindo os respectivos consoles de controles de operações por Touch Screen, serviço de instalação e garantia. 5.1.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido. 5.1.3. O BNDES poderá realizar análise e avaliação da conformidade da proposta, mediante homologação de amostras ou prova de conceito, entre outros testes de interesse do BNDES, de modo a comprovar sua aderência às especificações definidas. 5.1.4. A Licitante deverá apresentar declaração própria de que contratará, junto ao(s) fabricante(s) dos equipamentos a serem fornecidos, a garantia, nas condições definidas nestas Especificações Técnicas, conforme modelo disponível no Anexo V do Edital (Erro! Fonte de referência não encontrada.). 5.1.5. Em vista do disposto no artigo 71, § único, inciso II do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES), cabe observar que a licitante vencedora deverá apresentar em sua proposta certificado de que os equipamentos foram produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte. 5.1.6. Dentre as certificações que podem ser apresentadas estão EPEAT, RoHS, Rótulo Ecológico da ABNT, ou ainda certificação emitida por instituição pública oficial, instituição Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',26,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 26 acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com estas exigências. 5.2. Para o Item II (Licenciamento) 5.2.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de pelo menos 50% (cinquenta por cento) do total de licenças Microsoft Teams Rooms Pro a serem fornecidas no respectivo item. 5.2.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido. 5.2.2.1. A Licitante deverá ser parceira Microsoft do tipo LSP (Licensing Solution Partner). Este requisito visa conformidade com as regras para participação em licitações públicas da fabricante Microsoft, que estabelece que “para os contratos de licenciamento em volume Enterprise Agreement, Enterprise Agreement Subscription e Select Plus a participação nos certames públicos é feita unicamente pelos LSP (Licensing Solution Providers)”1. 6. REQUISITOS DE OPERAÇÃO E SERVIÇOS TÉCNICOS 6.1. Requisitos de Certificação e Padrões Obrigatórios (Requisitos Legais) 6.1.1. Todos os equipamentos e acessórios que operem com frequência de rádio (Wi-Fi, Bluetooth ou sem fio) devem possuir, na data da entrega da proposta, homologação junto à ANATEL com certificado disponível publicamente, conforme a Resolução número 715 de 23 de outubro de 2019. 6.1.2. O modelo ofertado deverá estar em linha de produção/comercialização normal do fabricante no Brasil na data de entrega da proposta, sem previsão de encerramento de produção (End-of-Life - EoL ou End-of-Sale - EoS). 6.2. Requisitos de Implantação (Requisitos de Implantação e Metodologia de Trabalho) 6.2.1. A aquisição dos kits MTR deverá ser acompanhada pelo respectivo serviço de instalação física (in loco) em cada sala. 6.2.2. O escopo da instalação inclui: a conexão física e organização de todos os equipamentos e itens do sistema, a montagem dos acessórios necessários (suportes, bases) e a limpeza (descarte de caixas e embalagens) da sala referente à atividade executada. A passagem de cabos pelas divisórias, forros e pisos elevados será realizada pelo BNDES. 6.2.3. A Contratada para o Item I deverá prestar serviço de consultoria para a configuração do sistema no portal de administração do Microsoft 365, realizando todos os testes de funcionalidade necessários. 6.2.4. O sistema será considerado efetivamente instalado apenas quando estiver plenamente disponível para uso e configurado. 6.2.5. O prazo máximo de entrega dos produtos (Item I) e manuais técnicos é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES. 6.2.6. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES. 6.2.7. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades. 1 https://partner.microsoft.com/pt-br/licensing/parceiros%20lsp Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',27,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 27 6.3. Requisitos de Garantia 6.3.1. Todos os equipamentos (hardware e acessórios) e peças deverão possuir garantia on- site com duração mínima de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório. 6.3.2. O serviço de garantia (RMA - Return Merchandise Authorization) deverá ser prestado no Brasil. Em caso de quebra ou defeito do equipamento, a recuperação deverá ser realizada pela substituição do item por um novo ou equivalente, em perfeito estado de funcionamento. 6.3.3. Em caso de quebra, a Contratada para o Item I deverá enviar o equipamento de substituição (RMA) de forma que ele seja entregue no local em até 5 (cinco) dias úteis após o acionamento, e posteriormente deverá retirar o equipamento com defeito. As despesas de frete e seguro são por conta da Contratada. 6.4. Requisitos de Documentação 6.4.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa, contendo todas as informações sobre os produtos com as instruções para instalação, configuração, operação e administração. 6.4.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha contendo informações quanto ao atendimento ponto a ponto de todas as especificações técnicas, incluindo nome do fabricante, marca, modelo, número de referência (Part Number), e links ou páginas do catálogo que comprovem o atendimento. 7. ESPECIFICAÇÕES DOS EQUIPAMENTOS 7.1. As especificações a seguir detalham os requisitos técnicos mínimos obrigatórios para os componentes de hardware que compõem cada um dos 85 (oitenta e cinco) Kits de Videoconferência Microsoft Teams Room (MTR). 7.2. Requisitos Gerais e de Conformidade da Solução 7.2.1. Certificação Mandatória: O conjunto integrado da solução ou a câmera e o conjunto Mini-PC e console de controle deverá(ão) constar na lista oficial de dispositivos certificados pela Microsoft para "Microsoft Teams Rooms on Windows"2. A comprovação da certificação deverá ser apresentada na proposta da licitante. 7.2.2. Origem e Condição: Todos os equipamentos deverão ser novos, de primeiro uso, não recondicionados e pertencer à linha de produção corrente do fabricante. 7.2.3. Padrões Elétricos: Todas as fontes de alimentação e cabos de conexão à rede elétrica deverão ser bivolt com seleção automática de tensão (100-240V, 50/60Hz) e seguir o padrão brasileiro de plugues e tomadas (NBR 14136). 7.2.4. Homologação ANATEL: Todos os componentes que operem com radiofrequência (ex: Wi-Fi, Bluetooth, controles ou microfones sem fio) deverão possuir a devida homologação junto à Agência Nacional de Telecomunicações (ANATEL). 2 A lista de equipamentos certificados para Microsoft Teams Rooms on Windows pode ser consultada no portal oficial da Microsoft, em: https://learn.microsoft.com/pt-br/microsoftteams/rooms/certified- hardware. Acesso em: 15 de outubro de 2025. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',28,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 28 7.2.5. Interoperabilidade: A solução como um todo deverá permitir que a sala de reunião ingresse em videoconferências de outras plataformas de mercado, como Zoom, Google Meet e Webex, garantindo a comunicação com entidades que utilizam soluções de colaboração diversas. 7.3. Requisitos Funcionais e de Performance por Componente 7.3.1. Unidade de Processamento (Mini-PC) 7.3.1.1. Desempenho: Deverá possuir capacidade de processamento, memória e armazenamento suficientes para executar, com desempenho fluido e estável, a versão mais recente do aplicativo Microsoft Teams Rooms e todas as suas funcionalidades, incluindo a recepção de vídeo em 4K, o compartilhamento de conteúdo em alta definição (1080p) e a operação simultânea de duas telas. 7.3.1.2. Conectividade: Deverá possuir, no mínimo: • 2 (duas) saídas de vídeo (padrão HDMI ou DisplayPort) com suporte a duplo monitor; • 3 (três) portas USB 3.0 ou superior; • 1 (uma) porta de rede Ethernet RJ-45 (10/100/1000 Mbps); • Conectividade sem fio padrão Wi-Fi 5 (802.11ac) ou superior e Bluetooth. 7.3.1.3. Sistema Operacional: Deverá ser fornecido com sistema operacional Windows IoT Enterprise, ou outra edição do Microsoft Windows oficialmente suportada para Microsoft Teams Rooms, devidamente pré-instalada e licenciada pelo fabricante para operação com a aplicação Microsoft Teams Rooms para Windows. A solução deverá permitir integração plena com os serviços de gerenciamento, identidade e segurança do ambiente Microsoft 365, incluindo compatibilidade com as políticas corporativas de administração de dispositivos. 7.3.1.4. Segurança Física: Deverá possuir 1 (um) slot para trava de segurança (padrão Kensington ou similar). 7.3.2. Câmera 7.3.2.1. Configuração de Lentes: Deverá possuir um sistema de câmera dupla (no mínimo). 7.3.2.2. Zoom: Deverá possuir recurso de zoom (ótico ou digital de alta qualidade) de no mínimo 5x (cinco vezes). 7.3.2.3. Campo de Visão (FOV): Deverá possuir um ângulo de visão (FOV) de no mínimo 120° (diagonal). 7.3.2.4. Qualidade de Imagem: Deverá possuir sensor de imagem capaz de capturar vídeo com resolução nativa mínima de 1080p (Full HD) a 30 (trinta) quadros por segundo. 7.3.2.5. Inteligência de Vídeo: Deverá possuir, de forma nativa e integrada, as seguintes funcionalidades baseadas em inteligência artificial: 7.3.2.5.1. Enquadramento Automático de Grupo: Capacidade de detectar todos os participantes na sala e ajustar automaticamente o enquadramento para que todos fiquem visíveis. 7.3.2.5.2. Identificação Individual (Multi-Stream): Capacidade de identificar individualmente múltiplos participantes na sala e enviá-los em feeds de vídeo separados (dividindo a tela) para os participantes remotos, proporcionando uma experiência de galeria imersiva. 7.3.2.5.3. Rastreamento de Orador (Speaker Tracking): Capacidade de identificar o participante que está falando e realizar um movimento suave de câmera para destacá-lo. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',29,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 29 7.3.3. Sistema de Áudio (Microfones e Alto-Falantes) 7.3.3.1. Qualidade de Áudio: Deverá possuir tecnologias integradas de processamento de áudio para cancelamento de eco acústico e supressão de ruídos de fundo (como digitação, ar-condicionado, etc.). 7.3.3.2. Performance de Reprodução: O(s) alto-falante(s) deverá(ão) ser capaz(es) de reproduzir o áudio dos participantes remotos com clareza e volume suficiente para toda a sala com alcance mínimo de 6 (seis) metros sem distorções. 7.3.3.3. Performance de Captação: O conjunto de microfones (integrado ou com módulos de expansão) deverá garantir a captação de voz clara com alcance efetivo de no mínimo 6 (seis) metros. 7.3.4. Microfones de Expansão 7.3.4.1. Deverão ser fornecidos o total de 32 (trinta e dois) microfones de expansão para garantir a cobertura total do ambiente de salas maiores. 7.3.4.2. Compatibilidade: Deverá ser original, do mesmo fabricante e compatível com o Kit MTR ofertado, funcionando de forma integrada (Plug-and-Play). 7.3.4.3. Alcance: Deverá possuir captação de voz em 360 (trezentos e sessenta) graus com alcance de, no mínimo, 4 (quatro) metros adicionais por unidade. 7.3.4.4. Funcionalidade: Deverá possuir botão de "Mute" físico integrado, com indicação visual de status (LED). 7.3.4.5. Conectividade: A conexão deverá ser via cabo (padrão RJ-45, USB ou proprietário), com comprimento suficiente para o posicionamento adequado na mesa e conectores firmes que evitem desconexões acidentais. 7.3.5. Console de Controle 7.3.5.1. Características Físicas: Deverá possuir tela sensível ao toque com tecnologia capacitiva, com tamanho de tela mínimo de 8 (oito) polegadas e resolução suficiente para uma interface nítida e de fácil leitura. 7.3.5.2. Funcionalidade: Deverá servir como o centro de controle da sala, permitindo iniciar reuniões agendadas com um único toque, realizar chamadas, ajustar volume, silenciar microfones, controlar as funções da câmera, compartilhar e gerenciar o compartilhamento de conteúdo. 7.3.5.3. Os cabos necessários para o compartilhamento de conteúdo deverão ser entregues com conexão USB-C ou HDMI. 7.4. Software de Gerenciamento do Fabricante 7.4.1. A solução deverá incluir acesso a um software (portal de nuvem) do próprio fabricante do hardware, que permita à equipe de TI do BNDES realizar o gerenciamento centralizado, monitoramento de status, diagnóstico remoto e atualização de firmware de todos os kits MTR. 7.4.2. Caso este software exija licenciamento adicional, ele deverá estar incluído e válido pelo mesmo prazo de garantia dos equipamentos, 60 (sessenta) meses. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',30,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 30 8. ESPECIFICAÇÕES DOS SERVIÇOS ASSOCIADOS 8.1. Serviços de Instalação e Configuração: 8.1.1. A Contratada para o Item I será responsável pela instalação física (in loco) dos kits MTR, incluindo conexão, montagem de acessórios e organização dos cabos. 8.1.2. A Contratada para o Item II deverá prestar consultoria para a configuração das licenças no tenant do BNDES. 8.1.3. Os equipamentos destinados a reserva técnica, estimado em oito equipamentos, não precisarão ser instalados no prazo máximo de 45 (quarenta e cinco) dias, assim como as respectivas licenças serão solicitadas quando houver efetiva utilização dos equipamentos. 8.1.4. Responsabilidade por Danos: A Contratada para o item I será responsável por reparar, às suas expensas, quaisquer danos causados ao ambiente (forro, paredes, mobiliário) durante a instalação, restaurando as condições originais. 8.1.5. A passagem dos cabos necessários para a conexão entre os componentes da solução pelas divisórias, forros e piso elevado das salas de reunião será realizada pelo BNDES. 8.1.6. Plano de Retorno (Rollback): A Contratada deverá apresentar um plano de retorno que garanta o restabelecimento dos serviços da sala em caso de falha crítica durante a instalação. 8.2. Documentação: 8.2.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa. 8.2.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha de atendimento ponto a ponto das especificações ("de-para"), incluindo fabricante, modelo e Part Number. 8.2.3. Ao final da implantação, a Contratada para o Item I deverá entregar um "Relatório Final de Instalação (As-Built)", contendo, para cada sala: lista de equipamentos instalados, números de série e diagrama simplificado de conexões. 9. TREINAMENTO 9.1. A Contratada para o Item I deverá ministrar, remotamente, treinamentos distintos para a equipe técnica do BNDES (Administradores) e para os usuários finais, conforme o escopo detalhado abaixo. 9.2. Treinamento de Administração da Solução (Público: Equipe de TI) 9.2.1. Deverá ser ministrada 1 (uma) turma de treinamento técnico para a equipe indicada pelo BNDES, com carga horária mínima de 8 (oito) horas, para até 5 (cinco) profissionais. 9.2.2. O treinamento deverá ocorrer em até 15 (quinze) dias após solicitação do BNDES, em datas a serem acordadas com o gestor do Contrato. 9.2.3. O conteúdo programático deverá abordar, no mínimo: 9.2.3.1. Características da solução de hardware e software; 9.2.3.2. Administração dos dispositivos no Portal de Gerenciamento do Microsoft Teams; 9.2.3.3. Procedimentos para provisionamento (criação) de novas salas; 9.2.3.4. Procedimentos para monitoramento de saúde e diagnóstico de falhas (troubleshooting); 9.2.3.5. Processo de atualização de firmware e software dos equipamentos. 9.3. Treinamento Operacional (Público: Usuários Finais) 9.3.1. Deverá ser ministrado um treinamento focado no uso da solução. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',31,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 31 9.3.2. Pós-implantação: 2 (duas) turmas, em horários a definir, após a conclusão da implantação; 9.3.3. A carga horária estimada para cada turma operacional será de 1 (uma) hora. 9.3.4. O conteúdo programático deverá abordar, no mínimo: 9.3.4.1. Apresentação dos equipamentos e da interface de uso do console; 9.3.4.2. Como agendar reuniões em salas (via Outlook); 9.3.4.3. Como ingressar em reuniões agendadas ("um toque") e não agendadas; 9.3.4.4. Funcionalidades em reunião (compartilhamento de tela, modo BYOD, controle de câmera e microfone). 9.4. Condições Gerais do Treinamento 9.4.1. Os treinamentos serão ministrados de forma remota (online), em plataforma a ser disponibilizada pela Contratada. 9.4.2. Previamente à ministração, a Contratada deverá submeter, para análise e aprovação do BNDES, o material didático (em formato digital, em português) e a relação dos instrutores. 9.4.3. O BNDES avaliará o material em até 10 (dez) dias corridos e, caso julgue necessário, solicitará as adequações. 9.4.4. A Contratada deverá fornecer a todos os participantes o material didático aprovado. 9.4.5. Todo o material de treinamento (apresentações, apostilas, etc.) será concedido ao BNDES com direito de uso e de reprodução irrestrita para sua aplicação em outros treinamentos internos. 9.4.6. Será facultado ao BNDES proceder com a gravação das aulas em vídeo, de forma a possibilitar o treinamento futuro de seus profissionais. 9.4.7. Ao término de cada turma, a Contratada deverá emitir um relatório contendo: datas, lista de presença dos participantes e conteúdo ministrado. 9.4.8. Caso o BNDES considere o treinamento insatisfatório, poderá solicitar que seja ministrado novamente, sem ônus adicional. 10. VISTORIA TÉCNICA (FACULTATIVA) 10.1. Será facultado às licitantes a realização de vistoria técnica nas instalações do BNDES no Rio de Janeiro, visando o perfeito conhecimento das condições locais (infraestrutura, acesso, mobiliário) para a execução dos serviços de instalação. 10.2. O agendamento da vistoria deverá ser solicitado com antecedência mínima de 24 (vinte e quatro) horas, por meio do e-mail contratacoes-geat@bndes.gov.br, devendo ocorrer até o último dia útil anterior à data fixada para a abertura da sessão pública. 10.3. A licitante que optar por não realizar a vistoria não poderá alegar, em nenhuma hipótese, desconhecimento das condições locais para a execução do contrato. 11. GARANTIA DOS PRODUTOS 11.1. A Contratada, para o Item I, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia, nos termos desta Especificação Técnica, junto ao(s) fabricante(s) pelo prazo de 60 (sessenta) meses, a contar da data de emissão do Termo de Recebimento Provisório, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',32,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 32 11.2. A garantia será prestada sob responsabilidade da Contratada, sem custo adicional para o BNDES, pelo período de 60 (sessenta) meses para todos os componentes e acessórios, contados a partir da data de emissão do Termo de Recebimento Provisório, abrangendo a reposição total de componentes e equipamentos em caso de defeito. 11.3. O serviço de garantia deve incluir cobertura a danos acidentais como quedas, colisões, derramamento de líquidos e sobrecarga elétrica. Esta cobertura a danos acidentais estará limitada a 5% (cinco por cento) do total de kits de videoconferência adquiridos. 11.4. O serviço de garantia será prestado nas instalações do BNDES (“on site”) situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes, estes deverão ser substituídos por soluções compatíveis que não prejudiquem o desempenho dos equipamentos, sem custo adicional para o BNDES e mediante sua prévia aprovação. 11.5. O atendimento deverá ser realizado de segunda a sexta-feira, no horário das 9h às 18h. 11.6. Deverá ser disponibilizado, pelo menos, um dos seguintes meios para registro de chamados: 11.6.1. Telefone com ligação gratuita (do tipo 0800) ou telefone local para os municípios do Rio de Janeiro, São Paulo, Brasília e Recife; 11.6.2. Endereço de correio eletrônico (e-mail); 11.6.3. Portal web. 11.7. O tempo de resolução de problemas, que para este contrato se dará pela substituição do componente ou do kit defeituoso, não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado. 11.8. A entrega do equipamento de substituição deverá ocorrer no prazo definido no item 11.7, antes da retirada do equipamento com defeito das dependências do BNDES. 11.9. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada. 11.10. A cada abertura de chamado técnico, deverá ser apresentado ao BNDES um Relatório de Atendimento Técnico (RAT), com numeração para cada atendimento, constando número de série do equipamento, data e hora de abertura e de conclusão, descrevendo os problemas apresentados e os procedimentos efetuados para a resolução. 12. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO 12.1. Local e Comprovação de Procedência: A Contratada para o Item I deverá entregar os equipamentos nas instalações do BNDES conforme o quantitativo solicitado. Na ocasião da entrega, deverá ser feita prova de procedência dos equipamentos por intermédio da apresentação de nota fiscal (nacionais) ou comprovante de importação e quitação de tributo estadual (importados) 12.2. Todas as despesas de transporte, seguros e embalagens, referentes à disponibilização e à devolução do equipamento, ocorrerão por conta da Contratada. 12.3. Prazos de Entrega e Instalação: 12.3.1. O prazo máximo de entrega dos produtos (Item I) é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES. 12.3.2. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',33,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 33 12.3.3. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades. 12.4. Processo de Recebimento e Aceite: 12.4.1. Recebimento Provisório (apenas para o Item I): Será emitido no ato da entrega física dos equipamentos no BNDES, para fins de conferência quantitativa dos volumes e verificação de avarias nas embalagens. 12.4.2. Instalação e Testes de Aceite: Após o Recebimento Provisório, a Contratada deverá seguir o cronograma de implantação para instalar, configurar e realizar os testes funcionais em cada um dos kits. 12.4.3. Tratamento de Não Conformidades: Caso sejam verificadas não conformidades (falhas funcionais, danos físicos ou divergência de especificação) durante a instalação ou os testes, a Contratada terá o prazo de 5 (cinco) dias úteis para sanar o problema ou substituir o equipamento defeituoso, a contar da notificação pelo BNDES, sem ônus adicional. 12.4.4. O recebimento definitivo dos bens e serviços se dará mediante termo detalhado que comprove o atendimento das exigências contratuais, após testes e inspeções. 12.4.5. Recebimento Definitivo para o Item I (Aceite da Implantação): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES por lotes de unidades instaladas, somente após a fiscalização verificar e atestar o perfeito funcionamento do equipamento nas salas correspondentes, o que inclui, no mínimo: 12.4.6. comprovar que o kit MTR está online e reportando corretamente no Portal de Administração do Microsoft Teams (Teams Admin Center) do BNDES; e • realizar uma videochamada de teste bem-sucedida (interna e externa) a partir do console da sala para validar o funcionamento da câmera, microfones e alto-falantes. 12.4.7. Recebimento Definitivo para o Item II (Licenciamento): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES após a Contratada efetivar o provisionamento e a ativação das subscrições no tenant do BNDES, e a equipe técnica confirmar a quantidade e vigência das licenças. 12.4.8. Cada Termo de Recebimento Definitivo atesta que o respectivo objeto foi entregue em conformidade com as especificações do Edital e é condição necessária para o pagamento (conforme Seção 13). 13. FORMA E CONDIÇÕES DE PAGAMENTO 13.1. Pagamento de Hardware e Serviços (Item I): O pagamento referente aos componentes de hardware (Kits MTR e Microfones de Expansão) e serviços de instalação será realizado após a emissão do Termo de Recebimento Definitivo de cada lote efetivamente entregue, instalado, testado e aceito pela fiscalização do BNDES. O valor a ser pago corresponderá aos equipamentos efetivamente instalados e será realizado em parcela única. 13.2. Pagamento de Licenciamento (Item II): O pagamento referente aos componentes de software (Licenças MTR Pro) ocorrerá mensalmente após a emissão do Termo de Recebimento Definitivo específico de software, mediante a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal. 13.3. Processamento e Prazos: A Equipe de Fiscalização do BNDES analisará os Relatórios em até 10 (dez) dias úteis e solicitará retificação para glosas/incorreções. Após conferência, comunicará os valores aprovados e autorizará a emissão da nota fiscal/fatura. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',34,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 34 reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada. 14. AJUSTE DE PAGAMENTO 14.1. Nos casos de atraso na entrega dos equipamentos (Item I) ou licenças (Item II), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos ou licenças não entregues. 14.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos (Item I) ou licenças (Item II) não entregues, limitada a 30% (trinta por cento) do valor global do contrato. 14.3. Nos casos de atraso na instalação dos equipamentos (Item I), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não instalados. 14.4. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos não instalados, limitada a 30% (trinta por cento) do valor global do contrato. 15. PENALIDADES 15.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades: 15.1.1. Advertência; 15.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais; 15.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos. 15.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato; 15.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa. 15.4. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual. 16. PRAZO DE VIGÊNCIA DOS CONTRATOS 16.1. O prazo de vigência do contrato observará a natureza específica de cada item e será definido da seguinte forma: 16.1.1. Para o Item I (Equipamentos e Serviços): 16.1.1.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura. Este prazo destina-se à entrega, instalação, configuração, e aceite de todos os equipamentos, bem como ao processamento dos pagamentos devidos. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',35,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 35 16.1.2. Para o Item II (Licenciamento de Software): 16.1.2.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura. 16.1.2.2. O contrato poderá ser prorrogado, para este item, por até 24 (vinte e quatro) meses, a critério do BNDES. 16.2. Da Garantia Técnica: 16.2.1. O encerramento da vigência estipulada no item 16.1 não exime a Contratada para o Item I da obrigação de prestar a Garantia Técnica "on-site" pelo período integral de 60 (sessenta) meses, a partir do Termo de Recebimento Provisório, devendo a Contratada manter os canais de atendimento e os níveis de serviço (SLA) ativos durante todo esse período. 17. GARANTIA CONTRATUAL 17.1. Para o Item I, será exigida garantia contratual em 5% (cinco por cento) sobre o valor global do contrato, nos moldes do art. 70 da Lei nº 13.303/2016. Esta garantia visa assegurar o cumprimento de todas as obrigações contratuais, inclusive eventuais multas e indenizações. 17.2. Para o Item II, considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES). 18. VALOR ESTIMADO 18.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON. Prazo Valor Qtd Subtotal (meses) Unitário Item I a. Solução MTR Completa (Kit), incluindo instalação, 85 R$ 43.416,49 R$ 3.690.401,65 garantia e treinamento b. Microfone de expansão 32 R$ 2.625,23 R$ 84.007,36 Item II c. Licenças MTR Pro (12 meses) 87 12 R$ 238,42 R$ 248.910,48 Total Geral R$ 4.023.319,49 19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 19.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por: 19.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES. 19.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',36,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 36 contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria. 19.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada. 19.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada. 19.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão. 19.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades. 19.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 19.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato. 19.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas. 19.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato. 19.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato. 19.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso. 19.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço. 19.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES. 19.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato. 19.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',37,'Classificação: Documento Controlado – Sigilo: Empresarial até a publicação do edital Restrição de Acesso: Empresas do Sistema BNDES Página Unidade Gestora: ATI/DESET. 37 19.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal. 19.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato. 19.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. 19.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES. 19.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
source_page('doc_ocs_334_2026',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 38').
source_page('doc_ocs_334_2026',39,'PROPOSTA COMERCIAL DADOS DA EMPRESA Razão Social: PHONOWAY SISTEMAS LTDA ES CNPJ (MF) Nº: 65.414.476/0004-67 Inscrição Estadual nº: 32.900.528.571 - Inscrição Municipal nº: 4689591 Endereço: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES Telefone: (11) 3874-7100 Banco: Banco Bradesco - Agência: 00549 Conta Corrente: 0324066-5 DADOS DO REPRESENTANTE LEGAL PARA O FIM DE APRESENTAÇÃO DA PROPOSTA E ASSINATURA DA ATA E/OU CONTRATO. Nome: Reinaldo Augusto Pires CPF: Cargo ou Função: Sócio Administrador Carteira de Identidade: Expedido por: Nacionalidade: Brasileiro Estado Civil: Telefone: (11) 3874 e-mail: governo@phonoway.com.br São Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Sócio Administrador governo@phonoway.com.br www.phonoway.com.br').
source_page('doc_ocs_334_2026',40,'PREGÃO ELETRÔNICO Nº 016/2026 – BNDES ANEXO II –PROPOSTA LICITANTE: PHONOWAY SISTEMAS LTDA ES CNPJ: n° 65.414.476/0004-67 ENDEREÇO: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES TELEFONE: (11) 3874 - E-MAIL: governo@phonoway.com.br REPRESENTANTE LEGAL: REINALDO AUGUSTO PIRES NACIONALIDADE: ESTADO CIVIL: PROFISSÃO: EMPRESÁRIO FUNÇÃO NA SOCIEDADE: SÓCIO ADMINISTRADOR RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: PHONOWAY SISTEMAS LTDA ES (Filial) - CNPJ: n° 65.414.476/0004-67 ENDEREÇO: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES DESCRIÇÃO DO OBJETO OFERTADO: Contratação de solução Microsoft Teams Room (ITEM I do Pregão Eletrônico nº 016/2026 – BNDES) O Licitante PHONOWAY SISTEMAS LTDA ES (Filial), inscrita sob CNPJ CNPJ: n° 65.414.476/0004-67, declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 2.500.000,00 (DOIS MILHÕES E QUINHENTOS MIL REAIS), observados os valores unitários cotados na tabela de preços a seguir: governo@phonoway.com.br www.phonoway.com.br').
source_page('doc_ocs_334_2026',41,'(y Phonoway Marca Od Modelo _| Valor Unitério | _ SUPtets! Item | a. Solu¢do MTR Completa (Kit), incluindo | 35 Mvc s40 RS 28.470,08 | R$ 2.419.956,80 instalaco, garantia e treinamento b. Microfone de expanséo 32 VeM35 RS2.501,35 | RS 80.043,20 Total Geral R$ 2.500.000,00 Declara, ainda, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuicdes, transporte, viagens, seguro e insumos), necessdérios ao cumprimento integral do objeto. Por fim, o Licitante PHONOWAY SISTEMAS LTDA ES informa que a validade da presente proposta é de 60 (sessenta) dias. SAo Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Socio Administrador governo@phonoway.com.br phonoway.com.br').
source_page('doc_ocs_334_2026',42,'PREGÃO ELETRÔNICO Nº 016/2026 - BNDES ANEXO V – DECLARAÇÃO MODELO A DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO PHONOWAY SISTEMAS LTDA ES, CNPJ nº 65.414.476/0004-67, sediada em Endereço: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES, por intermédio de seu Representante Legal, o(a) Sr(a). Reinaldo Augusto Pires inscrito no CPF sob o nº , DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à contratação com o BNDES ou suas subsidiárias1, declarando ainda que: I. em relação ao art. 38 da Lei n.º 13.303/2016: a) não possui administrador ou sócio detentor de mais de 5% (cinco por cento) do capital social que seja diretor ou empregado do BNDES ou de suas subsidiárias; b) não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o BNDES ou com suas subsidiárias; c) não foi declarada inidônea pela União, por Estado ou pelo Distrito Federal, enquanto perdurarem os efeitos da sanção; d) não possui sócio ou administrador que seja sócio de outra empresa que está suspensa, impedida ou declarada inidônea; e) não possui sócio ou administrador que tenha sido sócio ou administrador de outra empresa suspensa, impedida ou declarada inidônea, no período dos fatos que deram ensejo à sanção; governo@phonoway.com.br www.phonoway.com.br').
source_page('doc_ocs_334_2026',43,'f) que não tem, nos seus quadros de diretoria, pessoa que participou, em razão de vínculo de mesma natureza, de empresa declarada inidônea; g) que não possui sócio que tenha terminado seu prazo de gestão ou rompido seu vínculo com o BNDES ou suas subsidiárias há menos de 6 (seis) meses; e h) não possui administrador ou sócio com poder de direção que seja familiar, até o terceiro grau civil, de detentor de cargo em comissão ou função de confiança que atue na área responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior no âmbito do BNDES. II. não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; III. em relação ao art. 48 da Lei n.º 13.303/2016, quando se tratar de obras e serviços de engenharia: a) não elaborou o anteprojeto ou o projeto básico da licitação e/ou contratação, isoladamente ou por meio de consórcio; e b) não possui administrador, controlador, gerente, responsável técnico, subcontratado ou sócio, neste último caso quando a participação superar 5% (cinco por cento) do capital votante, que tenha sido autor do anteprojeto ou do projeto básico da licitação e/ou da contratação. IV. em relação à Política de Equidade de Gênero e Valorização da Diversidade do Sistema BNDES (Res. CA nº 04/2024 - BNDES)3 , inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em governo@phonoway.com.br www.phonoway.com.br').
source_page('doc_ocs_334_2026',44,'condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência, ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição; V. em relação à Política para Transações com Partes Relacionadas (Res. CA nº 17/2023 – BNDES): a) não é controlada por Superintendente, Diretor ou membro de Órgão previsto no estatuto social das empresas do Sistema BNDES; b) não é controlada por cônjuge, companheiro ou parentes, consanguíneos ou afins, até o 2º grau, de qualquer pessoa referida no inciso (i) acima; VI. em relação à Política Corporativa de Prevenção à Lavagem de Dinheiro e ao Financiamento do Terrorismo do Sistema BNDES (Res. CA nº 102/2024 – BNDES), que: a) atua em estrita conformidade com a Política Corporativa de Prevenção à Lavagem de Dinheiro e ao Financiamento do Terrorismo do Sistema BNDES (PPLDT); b) não está envolvido, direta ou indiretamente, em quaisquer atividades ilícitas, incluindo, mas não se limitando a lavagem de dinheiro, financiamento ao terrorismo ou proliferação de armas de destruição em massa; c) não é alvo de sanções internacionais, especialmente aquelas previstas pela Lei nº 13.810/2019 e monitoradas em conformidade com normativos vigentes; d) compromete-se a colaborar com quaisquer diligências solicitadas pelo BNDES para fins de PLDFT, mantendo total transparência e fornecendo informações ou documentos adicionais sempre que necessário. governo@phonoway.com.br www.phonoway.com.br').
source_page('doc_ocs_334_2026',45,'VII. não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos; VIII. compromete-se a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; IX. está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la; X. não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES. São Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Sócio Administrador governo@phonoway.com.br www.phonoway.com.br').
source_page('doc_ocs_334_2026',46,'MODELO C DECLARAÇÃO DE ATENDIMENTO À GARANTIA Referência: 0016/2026 Data: 30/06/2026 Empresa: PHONOWAY SISTEMAS LTDA Declaro, na qualidade de representante legal da empresa PHONOWAY SISTEMAS LTDA, que está contratará, junto ao(s) fabricante(s) dos equipamentos a serem fornecidos, a garantia, nas condições definidas no Anexo I ao Edital, a serem prestados através da rede de assistência técnica autorizada pelo(s) fabricante(s) em território nacional, descrita abaixo, para todo o material e equipamentos fornecidos. PHONOWAY SISTEMAS LTDA Os chamados deverão ser abertos através dos telefones: (11) 3874 Ou através dos e- mails: ticket@phonoway.com.br Já contemplado a garantia técnica 60 (sessenta) meses a partir da data de missão do Termo de Recebimento Provisório São Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Sócio Administrador governo@phonoway.com.br www.phonoway.com.br').
source_page('doc_ocs_334_2026',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Anexo III - Matriz de Riscos Categoria Descrição Consequência Medidas Mitigadoras Alocação do Risco do Risco Atraso na entrega dos 85 kits Atraso no cronograma de Exigência de cronograma detalhado; Contratado (importação/logística) ou na instalação física modernização das salas e Aplicação de Glosa (0,5% ao dia) e nas salas por culpa do Contratado. indisponibilidade do serviço para os Multas contratuais; Acompanhamento Risco usuários. fiscalizatório rigoroso. Fatos retardadores ou impeditivos da Atraso na entrega e aumento do Planejamento de estoque e logística pela Contratado Atinente Ao execução próprios do risco ordinário (ex: falta custo operacional da contratada. Contratada; Previsão de prazos realistas Tempo da de componentes no mercado, greve de no Edital (60 dias). Execução alfândega). Atraso na liberação das salas pelo BNDES ou Aumento do custo do serviço Realização de Vistoria Técnica BNDES infraestrutura inadequada (falta de ponto de (equipe parada) e prorrogação de (facultativa) pela licitante; Garantia de rede/elétrica) que impeça a instalação. prazos. infraestrutura pronta pela Área Demandante antes da ordem de serviço. Alteração de enquadramento tributário ou Aumento ou diminuição do lucro do Planejamento tributário da empresa; Contratado erro na avaliação da hipótese de incidência Contratado. Exigência de regularidade fiscal para tributária (especialmente na importação de pagamentos. TI). Variação da taxa de câmbio (Dólar) afetando Diminuição da margem de lucro do Instrumentos financeiros de proteção Contratado o custo de importação dos equipamentos e o Contratado (pois o preço é fixo em cambial (hedge) por parte da Contratada; Risco da custo das licenças Microsoft. Reais). Atividade Elevação dos custos operacionais (mão de Redução da margem de lucro da Planejamento empresarial e adequada Contratado Empresarial obra técnica, deslocamento, insumos) para a contratada. formação de preços pela contratada. execução dos serviços de instalação e garantia on-site. Descontinuidade do modelo de equipamento Impossibilidade de substituição por Exigência de que o produto esteja em Contratado ofertado pelo fabricante durante a vigência do item idêntico em caso de garantia. linha de produção na data da proposta; contrato (End-of-Life). Obrigação de substituir por modelo equivalente ou superior em caso de descontinuidade. Falha na ativação ou mau funcionamento das Inoperância das salas de reunião e Penalidades rigorosas por interrupção de Contratado Risco licenças Microsoft Teams Rooms. prejuízo à atividade fim do BNDES. serviço. Técnico e Danos acidentais aos equipamentos (quedas, Custo inesperado de reposição de Inclusão de cobertura de seguro para Contratado (até o Operacional líquidos) durante o uso pelo BNDES. hardware. danos acidentais na Garantia (limitada a limite de 5%) / 5% do parque). BNDES (excedente) Risco Responsabilização do BNDES por Débito ou crédito tributário ou Retenção de pagamento e compensação Contratado Tributário e recolhimento indevido ou ausência de fiscal. com valores devidos; Verificação rigorosa Fiscal recolhimento tributário. das Notas Fiscais. 47').
source_page('doc_ocs_334_2026',48,'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL PHONOWAY SISTEMAS LTDA., com sede na Avenida Piraíba, nº 352, Sala Phonoway, Centro Comercial Jubran, Barueri/SP, CEP 06460-121, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0001-14; E FILIAL na Rua Samuel Meira Brasil, nº 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, Serra/RS, CEP 29167-650, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0004-67, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 334/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 48').
source_page('doc_ocs_334_2026',49,'I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 334/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 334/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 334/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, 49').
source_page('doc_ocs_334_2026',50,'prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 334/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. 50').
source_page('doc_ocs_334_2026',51,'a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 334/2026. DE ACORDO, RESPONSÁVEL 51').
source_page('doc_ocs_334_2026',52,'ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 334/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 52').
source_page('doc_ocs_334_2026',53,'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 334/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 334/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 334/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 53').
source_page('doc_ocs_334_2026',54,'Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 334/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 54').
source_page('doc_ocs_334_2026',55,'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 334/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 55').
source_page('doc_ocs_334_2026',56,'ANEXO VI - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _____, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade _____ para a prestação de parcela(s) dos serviços do Contrato OCS nº 334/2026 (SRM 4400007189) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 334/2026. 56').
source_page('doc_ocs_334_2026',57,'CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 334/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 334/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 334/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 57').
source_page('doc_ocs_334_2026',58,'CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade _____ e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ 58').
source_page('doc_ocs_334_2026',59,'Lista de Assinaturas Sistema SMD / Trâmite: 228705').
instance_of('contrato_ocs_334_2026','legal_service_agreement').
instance_of('c334_2026_provider','agent').
instance_of('c334_2026_customer','agent').
contract('contrato_ocs_334_2026').
plays_role('c334_2026_provider','hired_service_provider_role','contrato_ocs_334_2026').
plays_role('c334_2026_customer','service_customer_role','contrato_ocs_334_2026').
contract_metadata('contrato_ocs_334_2026','numero_ocs','334/2026').
contract_metadata_source('contrato_ocs_334_2026','numero_ocs','doc_ocs_334_2026',1).
contract_metadata('contrato_ocs_334_2026','numero_sap','4400007189').
contract_metadata_source('contrato_ocs_334_2026','numero_sap','doc_ocs_334_2026',1).
contract_metadata('contrato_ocs_334_2026','contratado','PHONOWAY SISTEMAS LTDA.').
contract_metadata_source('contrato_ocs_334_2026','contratado','doc_ocs_334_2026',1).
contract_metadata('contrato_ocs_334_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_334_2026','contratante','doc_ocs_334_2026',1).
contract_metadata('contrato_ocs_334_2026','tipo_contrato','CONTRATO DE FORNECIMENTO DE BENS').
contract_metadata_source('contrato_ocs_334_2026','tipo_contrato','doc_ocs_334_2026',1).
contract_metadata('contrato_ocs_334_2026','escopo','teams_rooms_equipment_item_I').
contract_metadata_source('contrato_ocs_334_2026','escopo','doc_ocs_334_2026',1).
onboarding_scope('doc_ocs_334_2026',pages(1,22),'contract_body').
onboarding_scope('doc_ocs_334_2026',pages(23,37),'technical_specification').
onboarding_scope('doc_ocs_334_2026',pages(38,46),'proposal').
onboarding_scope('doc_ocs_334_2026',pages(47,47),'risk_matrix').
et_document('et_ocs_334_2026','Contrato_OCS_334_2026.pdf','f1759441cf47a15d0d511cbc5f2616a773850e627f7c99c4efa892c4b9741aab').
et_document_title('et_ocs_334_2026','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_334_2026','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_334_2026','contrato_ocs_334_2026').
et_document_pdf_pages('et_ocs_334_2026',[23,24,25,26,27,28,29,30,31,32,33,34,35,36,37]).
contract_source_unit('doc_ocs_334_2026',1,'preamble','CONTRATO SAP Nº 4400007189').
contract_source_location('doc_ocs_334_2026',1,[1]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0001','preamble','CONTRATO SAP Nº 4400007189').
clause_of('c334_2026_main_0001','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0001','doc_ocs_334_2026',paragraphs([1])).
contract_provenance_page('c334_2026_main_0001','doc_ocs_334_2026',pages([1])).
contract_source_unit('doc_ocs_334_2026',2,'preamble','CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E PHONOWAY SISTEMAS LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_334_2026',2,[1]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0002','preamble','CONTRATO DE FORNECIMENTO DE BENS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E PHONOWAY SISTEMAS LTDA., NA FORMA ABAIXO:').
clause_of('c334_2026_main_0002','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0002','doc_ocs_334_2026',paragraphs([2])).
contract_provenance_page('c334_2026_main_0002','doc_ocs_334_2026',pages([1])).
contract_source_unit('doc_ocs_334_2026',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e PHONOWAY SISTEMAS LTDA., com sede na Avenida Piraíba, nº 352, Sala Phonoway, Centro Comercial Jubran, Barueri/SP, CEP 06460-121, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0001-14; E FILIAL na Rua Samuel Meira Brasil, nº 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, Serra/RS, CEP 29167-650, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0004-67, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 016/2026 - BNDES, autorizado em 11/05/2026, conforme previsão orçamentária sob as rubricas n° 1750100051, 3101700020 e 1750100051, centro de custo nº BN30005000, BN00004000 e BN30005000, código SAP 40000346, 3010501 e 40000243, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_334_2026',3,[1]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e PHONOWAY SISTEMAS LTDA., com sede na Avenida Piraíba, nº 352, Sala Phonoway, Centro Comercial Jubran, Barueri/SP, CEP 06460-121, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0001-14; E FILIAL na Rua Samuel Meira Brasil, nº 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, Serra/RS, CEP 29167-650, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0004-67, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 016/2026 - BNDES, autorizado em 11/05/2026, conforme previsão orçamentária sob as rubricas n° 1750100051, 3101700020 e 1750100051, centro de custo nº BN30005000, BN00004000 e BN30005000, código SAP 40000346, 3010501 e 40000243, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c334_2026_main_0003','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0003','doc_ocs_334_2026',paragraphs([3])).
contract_provenance_page('c334_2026_main_0003','doc_ocs_334_2026',pages([1])).
contract_source_unit('doc_ocs_334_2026',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de solução Microsoft Teams Room, abrangendo o fornecimento de kits de videoconferência certificados e serviços correlatos de instalação, configuração e garantia estendida, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 016/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_334_2026',4,[1]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de solução Microsoft Teams Room, abrangendo o fornecimento de kits de videoconferência certificados e serviços correlatos de instalação, configuração e garantia estendida, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 016/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c334_2026_main_0004','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0004','doc_ocs_334_2026',paragraphs([4])).
contract_provenance_page('c334_2026_main_0004','doc_ocs_334_2026',pages([1])).
contract_source_unit('doc_ocs_334_2026',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_334_2026',5,[1]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura.').
clause_of('c334_2026_main_0005','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0005','doc_ocs_334_2026',paragraphs([5])).
contract_provenance_page('c334_2026_main_0005','doc_ocs_334_2026',pages([1])).
contract_source_unit('doc_ocs_334_2026',6,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_334_2026',6,[2]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0006','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes das Especificações Técnicas (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c334_2026_main_0006','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0006','doc_ocs_334_2026',paragraphs([6])).
contract_provenance_page('c334_2026_main_0006','doc_ocs_334_2026',pages([2])).
contract_source_unit('doc_ocs_334_2026',7,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_334_2026',7,[2]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0007','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c334_2026_main_0007','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0007','doc_ocs_334_2026',paragraphs([7])).
contract_provenance_page('c334_2026_main_0007','doc_ocs_334_2026',pages([2])).
contract_source_unit('doc_ocs_334_2026',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_334_2026',8,[2]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c334_2026_main_0008','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0008','doc_ocs_334_2026',paragraphs([8])).
contract_provenance_page('c334_2026_main_0008','doc_ocs_334_2026',pages([2])).
contract_source_unit('doc_ocs_334_2026',9,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_334_2026',9,[2]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0009','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, mencionada na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c334_2026_main_0009','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0009','doc_ocs_334_2026',paragraphs([9])).
contract_provenance_page('c334_2026_main_0009','doc_ocs_334_2026',pages([2])).
contract_source_unit('doc_ocs_334_2026',10,'CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS E SERVIÇOS','ACESSÓRIOS A garantia será de 60 (sessenta) meses, contados do recebimento provisório dos bens em questão e serviços acessórios, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_334_2026',10,[2]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0010','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS E SERVIÇOS','ACESSÓRIOS A garantia será de 60 (sessenta) meses, contados do recebimento provisório dos bens em questão e serviços acessórios, salvo se a proposta (Anexo II deste Contrato) previr prazo maior, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c334_2026_main_0010','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0010','doc_ocs_334_2026',paragraphs([10])).
contract_provenance_page('c334_2026_main_0010','doc_ocs_334_2026',pages([2])).
contract_source_unit('doc_ocs_334_2026',11,'CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS E SERVIÇOS / Parágrafo Primeiro','A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
contract_source_location('doc_ocs_334_2026',11,[2]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0011','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS E SERVIÇOS / Parágrafo Primeiro','A garantia ocorrerá sem nenhum ônus para o BNDES e será prestada sob responsabilidade do CONTRATADO, inclusive quando for necessário o transporte dos bens ou ainda o traslado e a hospedagem de técnicos do CONTRATADO ou qualquer outro tipo de serviço necessário para o cumprimento da garantia.').
clause_of('c334_2026_main_0011','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0011','doc_ocs_334_2026',paragraphs([11])).
contract_provenance_page('c334_2026_main_0011','doc_ocs_334_2026',pages([2])).
contract_source_unit('doc_ocs_334_2026',12,'CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS E SERVIÇOS / Parágrafo Segundo','O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, decorrentes ou não dos serviços acessórios, dentro do período de garantia, no prazo de até 05 (cinco) dias úteis a contar da data de solicitação do Gestor (por e-mail), podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
contract_source_location('doc_ocs_334_2026',12,[2]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0012','CLÁUSULA SEXTA – GARANTIA DOS BENS FORNECIDOS E SERVIÇOS / Parágrafo Segundo','O CONTRATADO deverá solucionar todos os vícios e defeitos apresentados pelos bens, decorrentes ou não dos serviços acessórios, dentro do período de garantia, no prazo de até 05 (cinco) dias úteis a contar da data de solicitação do Gestor (por e-mail), podendo substitui-los por outros bens, novos e perfeitos, que atendam às mesmas especificações estipuladas neste Contrato e em seus Anexos, no mesmo prazo para o conserto.').
clause_of('c334_2026_main_0012','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0012','doc_ocs_334_2026',paragraphs([12])).
contract_provenance_page('c334_2026_main_0012','doc_ocs_334_2026',pages([2])).
contract_source_unit('doc_ocs_334_2026',13,'CLÁUSULA SÉTIMA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.500.000,00 (dois milhões e quinhentos mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_334_2026',13,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0013','CLÁUSULA SÉTIMA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.500.000,00 (dois milhões e quinhentos mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c334_2026_main_0013','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0013','doc_ocs_334_2026',paragraphs([13])).
contract_provenance_page('c334_2026_main_0013','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',14,'CLÁUSULA SÉTIMA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_334_2026',14,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0014','CLÁUSULA SÉTIMA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c334_2026_main_0014','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0014','doc_ocs_334_2026',paragraphs([14])).
contract_provenance_page('c334_2026_main_0014','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',15,'CLÁUSULA SÉTIMA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_334_2026',15,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0015','CLÁUSULA SÉTIMA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c334_2026_main_0015','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0015','doc_ocs_334_2026',paragraphs([15])).
contract_provenance_page('c334_2026_main_0015','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',16,'CLÁUSULA SÉTIMA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_334_2026',16,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0016','CLÁUSULA SÉTIMA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c334_2026_main_0016','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0016','doc_ocs_334_2026',paragraphs([16])).
contract_provenance_page('c334_2026_main_0016','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',17,'CLÁUSULA SÉTIMA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_334_2026',17,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0017','CLÁUSULA SÉTIMA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c334_2026_main_0017','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0017','doc_ocs_334_2026',paragraphs([17])).
contract_provenance_page('c334_2026_main_0017','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',18,'CLÁUSULA OITAVA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_334_2026',18,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0018','CLÁUSULA OITAVA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c334_2026_main_0018','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0018','doc_ocs_334_2026',paragraphs([18])).
contract_provenance_page('c334_2026_main_0018','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',19,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Primeiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_334_2026',19,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0019','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Primeiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c334_2026_main_0019','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0019','doc_ocs_334_2026',paragraphs([19])).
contract_provenance_page('c334_2026_main_0019','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',20,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Segundo','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal').
contract_source_location('doc_ocs_334_2026',20,[3]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0020','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Segundo','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal').
clause_of('c334_2026_main_0020','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0020','doc_ocs_334_2026',paragraphs([20])).
contract_provenance_page('c334_2026_main_0020','doc_ocs_334_2026',pages([3])).
contract_source_unit('doc_ocs_334_2026',21,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Segundo','exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_334_2026',21,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0021','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Segundo','exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c334_2026_main_0021','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0021','doc_ocs_334_2026',paragraphs([21])).
contract_provenance_page('c334_2026_main_0021','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',22,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Terceiro','Para toda efetivação de pagamento, o Contratado deverá emitir o documento fiscal ou equivalente em meio digital e, se necessário, protocolar em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
contract_source_location('doc_ocs_334_2026',22,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0022','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Terceiro','Para toda efetivação de pagamento, o Contratado deverá emitir o documento fiscal ou equivalente em meio digital e, se necessário, protocolar em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
clause_of('c334_2026_main_0022','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0022','doc_ocs_334_2026',paragraphs([22])).
contract_provenance_page('c334_2026_main_0022','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',23,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_334_2026',23,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0023','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c334_2026_main_0023','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0023','doc_ocs_334_2026',paragraphs([23])).
contract_provenance_page('c334_2026_main_0023','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',24,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / I.','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
contract_source_location('doc_ocs_334_2026',24,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0024','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / I.','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
clause_of('c334_2026_main_0024','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0024','doc_ocs_334_2026',paragraphs([24])).
contract_provenance_page('c334_2026_main_0024','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',25,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / II.','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_334_2026',25,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0025','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / II.','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c334_2026_main_0025','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0025','doc_ocs_334_2026',paragraphs([25])).
contract_provenance_page('c334_2026_main_0025','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',26,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / III.','III. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_334_2026',26,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0026','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / III.','III. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c334_2026_main_0026','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0026','doc_ocs_334_2026',paragraphs([26])).
contract_provenance_page('c334_2026_main_0026','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',27,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / IV.','IV. período de referência da execução do objeto;').
contract_source_location('doc_ocs_334_2026',27,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0027','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / IV.','IV. período de referência da execução do objeto;').
clause_of('c334_2026_main_0027','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0027','doc_ocs_334_2026',paragraphs([27])).
contract_provenance_page('c334_2026_main_0027','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',28,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / V.','V. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Estadual;').
contract_source_location('doc_ocs_334_2026',28,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0028','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / V.','V. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Estadual;').
clause_of('c334_2026_main_0028','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0028','doc_ocs_334_2026',paragraphs([28])).
contract_provenance_page('c334_2026_main_0028','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',29,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / VI.','VI. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_334_2026',29,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0029','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / VI.','VI. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c334_2026_main_0029','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0029','doc_ocs_334_2026',paragraphs([29])).
contract_provenance_page('c334_2026_main_0029','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',30,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / VII.','VII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_334_2026',30,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0030','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / VII.','VII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c334_2026_main_0030','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0030','doc_ocs_334_2026',paragraphs([30])).
contract_provenance_page('c334_2026_main_0030','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',31,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / VIII.','VIII. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_334_2026',31,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0031','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / VIII.','VIII. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c334_2026_main_0031','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0031','doc_ocs_334_2026',paragraphs([31])).
contract_provenance_page('c334_2026_main_0031','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',32,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / IX.','IX. local de entrega do objeto;').
contract_source_location('doc_ocs_334_2026',32,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0032','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / IX.','IX. local de entrega do objeto;').
clause_of('c334_2026_main_0032','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0032','doc_ocs_334_2026',paragraphs([32])).
contract_provenance_page('c334_2026_main_0032','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',33,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / X.','X. código do produto ou material, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_334_2026',33,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0033','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / X.','X. código do produto ou material, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c334_2026_main_0033','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0033','doc_ocs_334_2026',paragraphs([33])).
contract_provenance_page('c334_2026_main_0033','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',34,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / XI.','XI. Código Fiscal de Operações e Prestações (CFOP), levando em consideração a condição de não contribuinte do BNDES; e').
contract_source_location('doc_ocs_334_2026',34,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0034','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / XI.','XI. Código Fiscal de Operações e Prestações (CFOP), levando em consideração a condição de não contribuinte do BNDES; e').
clause_of('c334_2026_main_0034','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0034','doc_ocs_334_2026',paragraphs([34])).
contract_provenance_page('c334_2026_main_0034','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',35,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / XII.','XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_334_2026',35,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0035','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quarto / XII.','XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c334_2026_main_0035','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0035','doc_ocs_334_2026',paragraphs([35])).
contract_provenance_page('c334_2026_main_0035','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',36,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quinto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_334_2026',36,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0036','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Quinto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c334_2026_main_0036','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0036','doc_ocs_334_2026',paragraphs([36])).
contract_provenance_page('c334_2026_main_0036','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',37,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Sexto','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
contract_source_location('doc_ocs_334_2026',37,[4]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0037','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Sexto','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Estado diferente daquele onde se localiza o estabelecimento do BNDES adquirente do bem e destinatário da cobrança, deverá considerar a condição de não contribuinte do BNDES na emissão da nota fiscal e no recolhimento do diferencial de alíquota do ICMS, se houver.').
clause_of('c334_2026_main_0037','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0037','doc_ocs_334_2026',paragraphs([37])).
contract_provenance_page('c334_2026_main_0037','doc_ocs_334_2026',pages([4])).
contract_source_unit('doc_ocs_334_2026',38,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Sétimo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_334_2026',38,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0038','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Sétimo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c334_2026_main_0038','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0038','doc_ocs_334_2026',paragraphs([38])).
contract_provenance_page('c334_2026_main_0038','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',39,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_334_2026',39,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0039','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c334_2026_main_0039','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0039','doc_ocs_334_2026',paragraphs([39])).
contract_provenance_page('c334_2026_main_0039','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',40,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo / I.','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_334_2026',40,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0040','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo / I.','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c334_2026_main_0040','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0040','doc_ocs_334_2026',paragraphs([40])).
contract_provenance_page('c334_2026_main_0040','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',41,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo / II.','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_334_2026',41,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0041','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo / II.','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c334_2026_main_0041','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0041','doc_ocs_334_2026',paragraphs([41])).
contract_provenance_page('c334_2026_main_0041','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',42,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo / III.','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_334_2026',42,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0042','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Oitavo / III.','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c334_2026_main_0042','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0042','doc_ocs_334_2026',paragraphs([42])).
contract_provenance_page('c334_2026_main_0042','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',43,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Nono','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_334_2026',43,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0043','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Nono','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c334_2026_main_0043','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0043','doc_ocs_334_2026',paragraphs([43])).
contract_provenance_page('c334_2026_main_0043','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',44,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Décimo','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_334_2026',44,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0044','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Décimo','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c334_2026_main_0044','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0044','doc_ocs_334_2026',paragraphs([44])).
contract_provenance_page('c334_2026_main_0044','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',45,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Décimo Primeiro','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_334_2026',45,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0045','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Décimo Primeiro','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c334_2026_main_0045','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0045','doc_ocs_334_2026',paragraphs([45])).
contract_provenance_page('c334_2026_main_0045','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',46,'CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Décimo Segundo','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_334_2026',46,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0046','CLÁUSULA OITAVA – PAGAMENTO / Parágrafo Décimo Segundo','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c334_2026_main_0046','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0046','doc_ocs_334_2026',paragraphs([46])).
contract_provenance_page('c334_2026_main_0046','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',47,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_334_2026',47,[5]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0047','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c334_2026_main_0047','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0047','doc_ocs_334_2026',paragraphs([47])).
contract_provenance_page('c334_2026_main_0047','doc_ocs_334_2026',pages([5])).
contract_source_unit('doc_ocs_334_2026',48,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 30/06/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada (IPEA), ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_334_2026',48,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0048','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 30/06/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação (ICTI), divulgado pelo Instituto de Pesquisa Econômica Aplicada (IPEA), ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c334_2026_main_0048','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0048','doc_ocs_334_2026',paragraphs([48])).
contract_provenance_page('c334_2026_main_0048','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',49,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_334_2026',49,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0049','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c334_2026_main_0049','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0049','doc_ocs_334_2026',paragraphs([49])).
contract_provenance_page('c334_2026_main_0049','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',50,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_334_2026',50,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0050','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c334_2026_main_0050','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0050','doc_ocs_334_2026',paragraphs([50])).
contract_provenance_page('c334_2026_main_0050','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',51,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_334_2026',51,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0051','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c334_2026_main_0051','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0051','doc_ocs_334_2026',paragraphs([51])).
contract_provenance_page('c334_2026_main_0051','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',52,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_334_2026',52,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0052','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c334_2026_main_0052','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0052','doc_ocs_334_2026',paragraphs([52])).
contract_provenance_page('c334_2026_main_0052','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',53,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_334_2026',53,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0053','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c334_2026_main_0053','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0053','doc_ocs_334_2026',paragraphs([53])).
contract_provenance_page('c334_2026_main_0053','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',54,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_334_2026',54,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0054','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c334_2026_main_0054','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0054','doc_ocs_334_2026',paragraphs([54])).
contract_provenance_page('c334_2026_main_0054','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',55,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_334_2026',55,[6]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0055','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c334_2026_main_0055','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0055','doc_ocs_334_2026',paragraphs([55])).
contract_provenance_page('c334_2026_main_0055','doc_ocs_334_2026',pages([6])).
contract_source_unit('doc_ocs_334_2026',56,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_334_2026',56,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0056','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c334_2026_main_0056','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0056','doc_ocs_334_2026',paragraphs([56])).
contract_provenance_page('c334_2026_main_0056','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',57,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_334_2026',57,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0057','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c334_2026_main_0057','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0057','doc_ocs_334_2026',paragraphs([57])).
contract_provenance_page('c334_2026_main_0057','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',58,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_334_2026',58,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0058','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c334_2026_main_0058','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0058','doc_ocs_334_2026',paragraphs([58])).
contract_provenance_page('c334_2026_main_0058','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',59,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_334_2026',59,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0059','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c334_2026_main_0059','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0059','doc_ocs_334_2026',paragraphs([59])).
contract_provenance_page('c334_2026_main_0059','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',60,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_334_2026',60,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0060','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c334_2026_main_0060','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0060','doc_ocs_334_2026',paragraphs([60])).
contract_provenance_page('c334_2026_main_0060','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',61,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_334_2026',61,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0061','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c334_2026_main_0061','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0061','doc_ocs_334_2026',paragraphs([61])).
contract_provenance_page('c334_2026_main_0061','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',62,'CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_334_2026',62,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0062','CLÁUSULA NONA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c334_2026_main_0062','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0062','doc_ocs_334_2026',paragraphs([62])).
contract_provenance_page('c334_2026_main_0062','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',63,'CLÁUSULA DÉCIMA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_334_2026',63,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0063','CLÁUSULA DÉCIMA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c334_2026_main_0063','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0063','doc_ocs_334_2026',paragraphs([63])).
contract_provenance_page('c334_2026_main_0063','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',64,'CLÁUSULA DÉCIMA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_334_2026',64,[7]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0064','CLÁUSULA DÉCIMA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c334_2026_main_0064','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0064','doc_ocs_334_2026',paragraphs([64])).
contract_provenance_page('c334_2026_main_0064','doc_ocs_334_2026',pages([7])).
contract_source_unit('doc_ocs_334_2026',65,'CLÁUSULA DÉCIMA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_334_2026',65,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0065','CLÁUSULA DÉCIMA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c334_2026_main_0065','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0065','doc_ocs_334_2026',paragraphs([65])).
contract_provenance_page('c334_2026_main_0065','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',66,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 125.000,00 (cento e vinte e cinco mil reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_334_2026',66,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0066','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 125.000,00 (cento e vinte e cinco mil reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c334_2026_main_0066','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0066','doc_ocs_334_2026',paragraphs([66])).
contract_provenance_page('c334_2026_main_0066','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',67,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_334_2026',67,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0067','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c334_2026_main_0067','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0067','doc_ocs_334_2026',paragraphs([67])).
contract_provenance_page('c334_2026_main_0067','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',68,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_334_2026',68,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0068','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c334_2026_main_0068','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0068','doc_ocs_334_2026',paragraphs([68])).
contract_provenance_page('c334_2026_main_0068','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',69,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_334_2026',69,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0069','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of('c334_2026_main_0069','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0069','doc_ocs_334_2026',paragraphs([69])).
contract_provenance_page('c334_2026_main_0069','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',70,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_334_2026',70,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0070','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of('c334_2026_main_0070','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0070','doc_ocs_334_2026',paragraphs([70])).
contract_provenance_page('c334_2026_main_0070','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',71,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_334_2026',71,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0071','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c334_2026_main_0071','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0071','doc_ocs_334_2026',paragraphs([71])).
contract_provenance_page('c334_2026_main_0071','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',72,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_334_2026',72,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0072','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c334_2026_main_0072','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0072','doc_ocs_334_2026',paragraphs([72])).
contract_provenance_page('c334_2026_main_0072','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',73,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_334_2026',73,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0073','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c334_2026_main_0073','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0073','doc_ocs_334_2026',paragraphs([73])).
contract_provenance_page('c334_2026_main_0073','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',74,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location('doc_ocs_334_2026',74,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0074','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente:').
clause_of('c334_2026_main_0074','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0074','doc_ocs_334_2026',paragraphs([74])).
contract_provenance_page('c334_2026_main_0074','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',75,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
contract_source_location('doc_ocs_334_2026',75,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0075','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
clause_of('c334_2026_main_0075','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0075','doc_ocs_334_2026',paragraphs([75])).
contract_provenance_page('c334_2026_main_0075','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',76,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_334_2026',76,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0076','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c334_2026_main_0076','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0076','doc_ocs_334_2026',paragraphs([76])).
contract_provenance_page('c334_2026_main_0076','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',77,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_334_2026',77,[8]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0077','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c334_2026_main_0077','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0077','doc_ocs_334_2026',paragraphs([77])).
contract_provenance_page('c334_2026_main_0077','doc_ocs_334_2026',pages([8])).
contract_source_unit('doc_ocs_334_2026',78,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_334_2026',78,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0078','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c334_2026_main_0078','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0078','doc_ocs_334_2026',paragraphs([78])).
contract_provenance_page('c334_2026_main_0078','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',79,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_334_2026',79,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0079','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c334_2026_main_0079','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0079','doc_ocs_334_2026',paragraphs([79])).
contract_provenance_page('c334_2026_main_0079','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',80,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_334_2026',80,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0080','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c334_2026_main_0080','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0080','doc_ocs_334_2026',paragraphs([80])).
contract_provenance_page('c334_2026_main_0080','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',81,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_334_2026',81,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0081','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c334_2026_main_0081','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0081','doc_ocs_334_2026',paragraphs([81])).
contract_provenance_page('c334_2026_main_0081','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',82,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_334_2026',82,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0082','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
clause_of('c334_2026_main_0082','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0082','doc_ocs_334_2026',paragraphs([82])).
contract_provenance_page('c334_2026_main_0082','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',83,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_334_2026',83,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0083','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c334_2026_main_0083','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0083','doc_ocs_334_2026',paragraphs([83])).
contract_provenance_page('c334_2026_main_0083','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',84,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_334_2026',84,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0084','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c334_2026_main_0084','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0084','doc_ocs_334_2026',paragraphs([84])).
contract_provenance_page('c334_2026_main_0084','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',85,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_334_2026',85,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0085','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c334_2026_main_0085','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0085','doc_ocs_334_2026',paragraphs([85])).
contract_provenance_page('c334_2026_main_0085','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',86,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_334_2026',86,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0086','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c334_2026_main_0086','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0086','doc_ocs_334_2026',paragraphs([86])).
contract_provenance_page('c334_2026_main_0086','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',87,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_334_2026',87,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0087','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c334_2026_main_0087','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0087','doc_ocs_334_2026',paragraphs([87])).
contract_provenance_page('c334_2026_main_0087','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',88,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_334_2026',88,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0088','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c334_2026_main_0088','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0088','doc_ocs_334_2026',paragraphs([88])).
contract_provenance_page('c334_2026_main_0088','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',89,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no').
contract_source_location('doc_ocs_334_2026',89,[9]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0089','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no').
clause_of('c334_2026_main_0089','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0089','doc_ocs_334_2026',paragraphs([89])).
contract_provenance_page('c334_2026_main_0089','doc_ocs_334_2026',pages([9])).
contract_source_unit('doc_ocs_334_2026',90,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Sexto','prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_334_2026',90,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0090','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Sexto','prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c334_2026_main_0090','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0090','doc_ocs_334_2026',paragraphs([90])).
contract_provenance_page('c334_2026_main_0090','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',91,'CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_334_2026',91,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0091','CLÁUSULA DÉCIMA PRIMEIRA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c334_2026_main_0091','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0091','doc_ocs_334_2026',paragraphs([91])).
contract_provenance_page('c334_2026_main_0091','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',92,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_334_2026',92,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0092','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c334_2026_main_0092','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0092','doc_ocs_334_2026',paragraphs([92])).
contract_provenance_page('c334_2026_main_0092','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',93,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_334_2026',93,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0093','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c334_2026_main_0093','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0093','doc_ocs_334_2026',paragraphs([93])).
contract_provenance_page('c334_2026_main_0093','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',94,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_334_2026',94,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0094','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c334_2026_main_0094','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0094','doc_ocs_334_2026',paragraphs([94])).
contract_provenance_page('c334_2026_main_0094','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',95,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_334_2026',95,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0095','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c334_2026_main_0095','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0095','doc_ocs_334_2026',paragraphs([95])).
contract_provenance_page('c334_2026_main_0095','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',96,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_334_2026',96,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0096','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c334_2026_main_0096','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0096','doc_ocs_334_2026',paragraphs([96])).
contract_provenance_page('c334_2026_main_0096','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',97,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_334_2026',97,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0097','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c334_2026_main_0097','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0097','doc_ocs_334_2026',paragraphs([97])).
contract_provenance_page('c334_2026_main_0097','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',98,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_334_2026',98,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0098','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c334_2026_main_0098','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0098','doc_ocs_334_2026',paragraphs([98])).
contract_provenance_page('c334_2026_main_0098','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',99,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_334_2026',99,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0099','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c334_2026_main_0099','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0099','doc_ocs_334_2026',paragraphs([99])).
contract_provenance_page('c334_2026_main_0099','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',100,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_334_2026',100,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0100','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c334_2026_main_0100','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0100','doc_ocs_334_2026',paragraphs([100])).
contract_provenance_page('c334_2026_main_0100','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',101,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_334_2026',101,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0101','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c334_2026_main_0101','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0101','doc_ocs_334_2026',paragraphs([101])).
contract_provenance_page('c334_2026_main_0101','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',102,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_334_2026',102,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0102','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c334_2026_main_0102','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0102','doc_ocs_334_2026',paragraphs([102])).
contract_provenance_page('c334_2026_main_0102','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',103,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_334_2026',103,[10]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0103','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c334_2026_main_0103','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0103','doc_ocs_334_2026',paragraphs([103])).
contract_provenance_page('c334_2026_main_0103','doc_ocs_334_2026',pages([10])).
contract_source_unit('doc_ocs_334_2026',104,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_334_2026',104,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0104','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c334_2026_main_0104','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0104','doc_ocs_334_2026',paragraphs([104])).
contract_provenance_page('c334_2026_main_0104','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',105,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_334_2026',105,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0105','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c334_2026_main_0105','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0105','doc_ocs_334_2026',paragraphs([105])).
contract_provenance_page('c334_2026_main_0105','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',106,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_334_2026',106,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0106','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c334_2026_main_0106','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0106','doc_ocs_334_2026',paragraphs([106])).
contract_provenance_page('c334_2026_main_0106','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',107,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / b)','b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
contract_source_location('doc_ocs_334_2026',107,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0107','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / b)','b) no caso de subcontratação, o CONTRATADO deverá apresentar, ainda, uma DIF para cada subcontratado, devidamente preenchida(s) com os respectivos dados e assinada(s) pelo(s) respectivo(s) representante(s) legal(is).').
clause_of('c334_2026_main_0107','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0107','doc_ocs_334_2026',paragraphs([107])).
contract_provenance_page('c334_2026_main_0107','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',108,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, a fim de que o objeto contratado não seja interrompido;').
contract_source_location('doc_ocs_334_2026',108,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0108','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. atender às solicitações do BNDES relativas à transição contratual entre o CONTRATADO e o seu sucessor na execução dos serviços, prestando todo o suporte, a fim de que o objeto contratado não seja interrompido;').
clause_of('c334_2026_main_0108','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0108','doc_ocs_334_2026',paragraphs([108])).
contract_provenance_page('c334_2026_main_0108','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',109,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_334_2026',109,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0109','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c334_2026_main_0109','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0109','doc_ocs_334_2026',paragraphs([109])).
contract_provenance_page('c334_2026_main_0109','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',110,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_334_2026',110,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0110','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c334_2026_main_0110','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0110','doc_ocs_334_2026',paragraphs([110])).
contract_provenance_page('c334_2026_main_0110','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',111,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_334_2026',111,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0111','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c334_2026_main_0111','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0111','doc_ocs_334_2026',paragraphs([111])).
contract_provenance_page('c334_2026_main_0111','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',112,'CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. fornecer bens novos, sem uso prévio, e entregá-los em suas embalagens originais de fábrica, devidamente lacradas, acompanhados de seus manuais de uso e instalação, estando acondicionados em meio adequado, de forma a permitir completa segurança durante o transporte e a impedir seu uso ou deterioração até a entrega;').
contract_source_location('doc_ocs_334_2026',112,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0112','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. fornecer bens novos, sem uso prévio, e entregá-los em suas embalagens originais de fábrica, devidamente lacradas, acompanhados de seus manuais de uso e instalação, estando acondicionados em meio adequado, de forma a permitir completa segurança durante o transporte e a impedir seu uso ou deterioração até a entrega;').
clause_of('c334_2026_main_0112','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0112','doc_ocs_334_2026',paragraphs([112])).
contract_provenance_page('c334_2026_main_0112','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',113,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_334_2026',113,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0113','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c334_2026_main_0113','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0113','doc_ocs_334_2026',paragraphs([113])).
contract_provenance_page('c334_2026_main_0113','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',114,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_334_2026',114,[11]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0114','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c334_2026_main_0114','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0114','doc_ocs_334_2026',paragraphs([114])).
contract_provenance_page('c334_2026_main_0114','doc_ocs_334_2026',pages([11])).
contract_source_unit('doc_ocs_334_2026',115,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_334_2026',115,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0115','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c334_2026_main_0115','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0115','doc_ocs_334_2026',paragraphs([115])).
contract_provenance_page('c334_2026_main_0115','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',116,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_334_2026',116,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0116','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c334_2026_main_0116','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0116','doc_ocs_334_2026',paragraphs([116])).
contract_provenance_page('c334_2026_main_0116','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',117,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_334_2026',117,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0117','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c334_2026_main_0117','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0117','doc_ocs_334_2026',paragraphs([117])).
contract_provenance_page('c334_2026_main_0117','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',118,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_334_2026',118,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0118','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c334_2026_main_0118','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0118','doc_ocs_334_2026',paragraphs([118])).
contract_provenance_page('c334_2026_main_0118','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',119,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_334_2026',119,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0119','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c334_2026_main_0119','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0119','doc_ocs_334_2026',paragraphs([119])).
contract_provenance_page('c334_2026_main_0119','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',120,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_334_2026',120,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0120','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c334_2026_main_0120','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0120','doc_ocs_334_2026',paragraphs([120])).
contract_provenance_page('c334_2026_main_0120','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',121,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_334_2026',121,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0121','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c334_2026_main_0121','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0121','doc_ocs_334_2026',paragraphs([121])).
contract_provenance_page('c334_2026_main_0121','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',122,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_334_2026',122,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0122','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c334_2026_main_0122','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0122','doc_ocs_334_2026',paragraphs([122])).
contract_provenance_page('c334_2026_main_0122','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',123,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_334_2026',123,[12]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0123','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c334_2026_main_0123','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0123','doc_ocs_334_2026',paragraphs([123])).
contract_provenance_page('c334_2026_main_0123','doc_ocs_334_2026',pages([12])).
contract_source_unit('doc_ocs_334_2026',124,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_334_2026',124,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0124','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c334_2026_main_0124','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0124','doc_ocs_334_2026',paragraphs([124])).
contract_provenance_page('c334_2026_main_0124','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',125,'CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_334_2026',125,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0125','CLÁUSULA DÉCIMA TERCEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c334_2026_main_0125','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0125','doc_ocs_334_2026',paragraphs([125])).
contract_provenance_page('c334_2026_main_0125','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',126,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_334_2026',126,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0126','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c334_2026_main_0126','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0126','doc_ocs_334_2026',paragraphs([126])).
contract_provenance_page('c334_2026_main_0126','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',127,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_334_2026',127,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0127','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c334_2026_main_0127','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0127','doc_ocs_334_2026',paragraphs([127])).
contract_provenance_page('c334_2026_main_0127','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',128,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_334_2026',128,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0128','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c334_2026_main_0128','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0128','doc_ocs_334_2026',paragraphs([128])).
contract_provenance_page('c334_2026_main_0128','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',129,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_334_2026',129,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0129','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c334_2026_main_0129','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0129','doc_ocs_334_2026',paragraphs([129])).
contract_provenance_page('c334_2026_main_0129','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',130,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_334_2026',130,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0130','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c334_2026_main_0130','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0130','doc_ocs_334_2026',paragraphs([130])).
contract_provenance_page('c334_2026_main_0130','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',131,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_334_2026',131,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0131','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c334_2026_main_0131','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0131','doc_ocs_334_2026',paragraphs([131])).
contract_provenance_page('c334_2026_main_0131','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',132,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_334_2026',132,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0132','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c334_2026_main_0132','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0132','doc_ocs_334_2026',paragraphs([132])).
contract_provenance_page('c334_2026_main_0132','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',133,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_334_2026',133,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0133','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c334_2026_main_0133','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0133','doc_ocs_334_2026',paragraphs([133])).
contract_provenance_page('c334_2026_main_0133','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',134,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações').
contract_source_location('doc_ocs_334_2026',134,[13]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0134','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações').
clause_of('c334_2026_main_0134','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0134','doc_ocs_334_2026',paragraphs([134])).
contract_provenance_page('c334_2026_main_0134','doc_ocs_334_2026',pages([13])).
contract_source_unit('doc_ocs_334_2026',135,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / V.','sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_334_2026',135,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0135','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / V.','sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c334_2026_main_0135','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0135','doc_ocs_334_2026',paragraphs([135])).
contract_provenance_page('c334_2026_main_0135','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',136,'CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_334_2026',136,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0136','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c334_2026_main_0136','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0136','doc_ocs_334_2026',paragraphs([136])).
contract_provenance_page('c334_2026_main_0136','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',137,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_334_2026',137,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0137','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c334_2026_main_0137','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0137','doc_ocs_334_2026',paragraphs([137])).
contract_provenance_page('c334_2026_main_0137','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',138,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / I.Eventual','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_334_2026',138,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0138','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / I.Eventual','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c334_2026_main_0138','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0138','doc_ocs_334_2026',paragraphs([138])).
contract_provenance_page('c334_2026_main_0138','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',139,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / II.O','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_334_2026',139,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0139','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / II.O','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c334_2026_main_0139','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0139','doc_ocs_334_2026',paragraphs([139])).
contract_provenance_page('c334_2026_main_0139','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',140,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / III.O','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_334_2026',140,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0140','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / III.O','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c334_2026_main_0140','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0140','doc_ocs_334_2026',paragraphs([140])).
contract_provenance_page('c334_2026_main_0140','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',141,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IV.No','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_334_2026',141,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0141','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IV.No','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c334_2026_main_0141','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0141','doc_ocs_334_2026',paragraphs([141])).
contract_provenance_page('c334_2026_main_0141','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',142,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / V.Os','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_334_2026',142,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0142','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / V.Os','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c334_2026_main_0142','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0142','doc_ocs_334_2026',paragraphs([142])).
contract_provenance_page('c334_2026_main_0142','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',143,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VI.O','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_334_2026',143,[14]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0143','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VI.O','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c334_2026_main_0143','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0143','doc_ocs_334_2026',paragraphs([143])).
contract_provenance_page('c334_2026_main_0143','doc_ocs_334_2026',pages([14])).
contract_source_unit('doc_ocs_334_2026',144,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VII.Os','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_334_2026',144,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0144','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VII.Os','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c334_2026_main_0144','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0144','doc_ocs_334_2026',paragraphs([144])).
contract_provenance_page('c334_2026_main_0144','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',145,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VIII.O','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_334_2026',145,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0145','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VIII.O','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c334_2026_main_0145','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0145','doc_ocs_334_2026',paragraphs([145])).
contract_provenance_page('c334_2026_main_0145','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',146,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IX.O','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_334_2026',146,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0146','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IX.O','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c334_2026_main_0146','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0146','doc_ocs_334_2026',paragraphs([146])).
contract_provenance_page('c334_2026_main_0146','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',147,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / X.O','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_334_2026',147,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0147','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / X.O','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c334_2026_main_0147','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0147','doc_ocs_334_2026',paragraphs([147])).
contract_provenance_page('c334_2026_main_0147','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',148,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XI.O','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_334_2026',148,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0148','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XI.O','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c334_2026_main_0148','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0148','doc_ocs_334_2026',paragraphs([148])).
contract_provenance_page('c334_2026_main_0148','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',149,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XII.O','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_334_2026',149,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0149','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XII.O','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c334_2026_main_0149','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0149','doc_ocs_334_2026',paragraphs([149])).
contract_provenance_page('c334_2026_main_0149','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',150,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIII.Qualquer','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_334_2026',150,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0150','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIII.Qualquer','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c334_2026_main_0150','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0150','doc_ocs_334_2026',paragraphs([150])).
contract_provenance_page('c334_2026_main_0150','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',151,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIV.Ao','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_334_2026',151,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0151','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIV.Ao','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c334_2026_main_0151','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0151','doc_ocs_334_2026',paragraphs([151])).
contract_provenance_page('c334_2026_main_0151','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',152,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no').
contract_source_location('doc_ocs_334_2026',152,[15]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0152','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no').
clause_of('c334_2026_main_0152','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0152','doc_ocs_334_2026',paragraphs([152])).
contract_provenance_page('c334_2026_main_0152','doc_ocs_334_2026',pages([15])).
contract_source_unit('doc_ocs_334_2026',153,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_334_2026',153,[16]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0153','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c334_2026_main_0153','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0153','doc_ocs_334_2026',paragraphs([153])).
contract_provenance_page('c334_2026_main_0153','doc_ocs_334_2026',pages([16])).
contract_source_unit('doc_ocs_334_2026',154,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_334_2026',154,[16]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0154','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c334_2026_main_0154','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0154','doc_ocs_334_2026',paragraphs([154])).
contract_provenance_page('c334_2026_main_0154','doc_ocs_334_2026',pages([16])).
contract_source_unit('doc_ocs_334_2026',155,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_334_2026',155,[16]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0155','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c334_2026_main_0155','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0155','doc_ocs_334_2026',paragraphs([155])).
contract_provenance_page('c334_2026_main_0155','doc_ocs_334_2026',pages([16])).
contract_source_unit('doc_ocs_334_2026',156,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_334_2026',156,[16]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0156','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c334_2026_main_0156','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0156','doc_ocs_334_2026',paragraphs([156])).
contract_provenance_page('c334_2026_main_0156','doc_ocs_334_2026',pages([16])).
contract_source_unit('doc_ocs_334_2026',157,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_334_2026',157,[16]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0157','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c334_2026_main_0157','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0157','doc_ocs_334_2026',paragraphs([157])).
contract_provenance_page('c334_2026_main_0157','doc_ocs_334_2026',pages([16])).
contract_source_unit('doc_ocs_334_2026',158,'CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_334_2026',158,[16]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0158','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c334_2026_main_0158','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0158','doc_ocs_334_2026',paragraphs([158])).
contract_provenance_page('c334_2026_main_0158','doc_ocs_334_2026',pages([16])).
contract_source_unit('doc_ocs_334_2026',159,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_334_2026',159,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0159','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c334_2026_main_0159','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0159','doc_ocs_334_2026',paragraphs([159])).
contract_provenance_page('c334_2026_main_0159','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',160,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_334_2026',160,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0160','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c334_2026_main_0160','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0160','doc_ocs_334_2026',paragraphs([160])).
contract_provenance_page('c334_2026_main_0160','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',161,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, José Nogueira D’Almeida Junior, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_334_2026',161,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0161','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, José Nogueira D’Almeida Junior, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c334_2026_main_0161','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0161','doc_ocs_334_2026',paragraphs([161])).
contract_provenance_page('c334_2026_main_0161','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',162,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gustavo Medeiros Soares, que atualmente exerce a função de coordenador de serviço da ATI/DESET/GEAT;').
contract_source_location('doc_ocs_334_2026',162,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0162','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Gustavo Medeiros Soares, que atualmente exerce a função de coordenador de serviço da ATI/DESET/GEAT;').
clause_of('c334_2026_main_0162','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0162','doc_ocs_334_2026',paragraphs([162])).
contract_provenance_page('c334_2026_main_0162','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',163,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_334_2026',163,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0163','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c334_2026_main_0163','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0163','doc_ocs_334_2026',paragraphs([163])).
contract_provenance_page('c334_2026_main_0163','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',164,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_334_2026',164,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0164','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c334_2026_main_0164','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0164','doc_ocs_334_2026',paragraphs([164])).
contract_provenance_page('c334_2026_main_0164','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',165,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_334_2026',165,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0165','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c334_2026_main_0165','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0165','doc_ocs_334_2026',paragraphs([165])).
contract_provenance_page('c334_2026_main_0165','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',166,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_334_2026',166,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0166','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c334_2026_main_0166','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0166','doc_ocs_334_2026',paragraphs([166])).
contract_provenance_page('c334_2026_main_0166','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',167,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_334_2026',167,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0167','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c334_2026_main_0167','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0167','doc_ocs_334_2026',paragraphs([167])).
contract_provenance_page('c334_2026_main_0167','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',168,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_334_2026',168,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0168','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
clause_of('c334_2026_main_0168','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0168','doc_ocs_334_2026',paragraphs([168])).
contract_provenance_page('c334_2026_main_0168','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',169,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_334_2026',169,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0169','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c334_2026_main_0169','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0169','doc_ocs_334_2026',paragraphs([169])).
contract_provenance_page('c334_2026_main_0169','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',170,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_334_2026',170,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0170','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c334_2026_main_0170','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0170','doc_ocs_334_2026',paragraphs([170])).
contract_provenance_page('c334_2026_main_0170','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',171,'CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_334_2026',171,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0171','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c334_2026_main_0171','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0171','doc_ocs_334_2026',paragraphs([171])).
contract_provenance_page('c334_2026_main_0171','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',172,'CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença').
contract_source_location('doc_ocs_334_2026',172,[17]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0172','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença').
clause_of('c334_2026_main_0172','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0172','doc_ocs_334_2026',paragraphs([172])).
contract_provenance_page('c334_2026_main_0172','doc_ocs_334_2026',pages([17])).
contract_source_unit('doc_ocs_334_2026',173,'CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location('doc_ocs_334_2026',173,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0173','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of('c334_2026_main_0173','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0173','doc_ocs_334_2026',paragraphs([173])).
contract_provenance_page('c334_2026_main_0173','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',174,'CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_334_2026',174,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0174','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c334_2026_main_0174','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0174','doc_ocs_334_2026',paragraphs([174])).
contract_provenance_page('c334_2026_main_0174','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',175,'CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_334_2026',175,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0175','CLÁUSULA DÉCIMA SÉTIMA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c334_2026_main_0175','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0175','doc_ocs_334_2026',paragraphs([175])).
contract_provenance_page('c334_2026_main_0175','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',176,'CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_334_2026',176,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0176','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c334_2026_main_0176','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0176','doc_ocs_334_2026',paragraphs([176])).
contract_provenance_page('c334_2026_main_0176','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',177,'CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_334_2026',177,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0177','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c334_2026_main_0177','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0177','doc_ocs_334_2026',paragraphs([177])).
contract_provenance_page('c334_2026_main_0177','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',178,'CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_334_2026',178,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0178','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c334_2026_main_0178','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0178','doc_ocs_334_2026',paragraphs([178])).
contract_provenance_page('c334_2026_main_0178','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',179,'CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_334_2026',179,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0179','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c334_2026_main_0179','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0179','doc_ocs_334_2026',paragraphs([179])).
contract_provenance_page('c334_2026_main_0179','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',180,'CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_334_2026',180,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0180','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo, por conseguinte, jus ao recebimento dos créditos dele decorrentes.').
clause_of('c334_2026_main_0180','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0180','doc_ocs_334_2026',paragraphs([180])).
contract_provenance_page('c334_2026_main_0180','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',181,'CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_334_2026',181,[18]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0181','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c334_2026_main_0181','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0181','doc_ocs_334_2026',paragraphs([181])).
contract_provenance_page('c334_2026_main_0181','doc_ocs_334_2026',pages([18])).
contract_source_unit('doc_ocs_334_2026',182,'CLÁUSULA DÉCIMA NONA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_334_2026',182,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0182','CLÁUSULA DÉCIMA NONA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c334_2026_main_0182','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0182','doc_ocs_334_2026',paragraphs([182])).
contract_provenance_page('c334_2026_main_0182','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',183,'CLÁUSULA DÉCIMA NONA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_334_2026',183,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0183','CLÁUSULA DÉCIMA NONA – PENALIDADES / I.','I. advertência;').
clause_of('c334_2026_main_0183','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0183','doc_ocs_334_2026',paragraphs([183])).
contract_provenance_page('c334_2026_main_0183','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',184,'CLÁUSULA DÉCIMA NONA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_334_2026',184,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0184','CLÁUSULA DÉCIMA NONA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c334_2026_main_0184','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0184','doc_ocs_334_2026',paragraphs([184])).
contract_provenance_page('c334_2026_main_0184','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',185,'CLÁUSULA DÉCIMA NONA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_334_2026',185,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0185','CLÁUSULA DÉCIMA NONA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c334_2026_main_0185','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0185','doc_ocs_334_2026',paragraphs([185])).
contract_provenance_page('c334_2026_main_0185','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',186,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_334_2026',186,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0186','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c334_2026_main_0186','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0186','doc_ocs_334_2026',paragraphs([186])).
contract_provenance_page('c334_2026_main_0186','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',187,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_334_2026',187,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0187','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c334_2026_main_0187','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0187','doc_ocs_334_2026',paragraphs([187])).
contract_provenance_page('c334_2026_main_0187','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',188,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_334_2026',188,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0188','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c334_2026_main_0188','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0188','doc_ocs_334_2026',paragraphs([188])).
contract_provenance_page('c334_2026_main_0188','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',189,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_334_2026',189,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0189','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c334_2026_main_0189','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0189','doc_ocs_334_2026',paragraphs([189])).
contract_provenance_page('c334_2026_main_0189','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',190,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_334_2026',190,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0190','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c334_2026_main_0190','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0190','doc_ocs_334_2026',paragraphs([190])).
contract_provenance_page('c334_2026_main_0190','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',191,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_334_2026',191,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0191','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c334_2026_main_0191','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0191','doc_ocs_334_2026',paragraphs([191])).
contract_provenance_page('c334_2026_main_0191','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',192,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_334_2026',192,[19]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0192','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c334_2026_main_0192','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0192','doc_ocs_334_2026',paragraphs([192])).
contract_provenance_page('c334_2026_main_0192','doc_ocs_334_2026',pages([19])).
contract_source_unit('doc_ocs_334_2026',193,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_334_2026',193,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0193','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c334_2026_main_0193','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0193','doc_ocs_334_2026',paragraphs([193])).
contract_provenance_page('c334_2026_main_0193','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',194,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_334_2026',194,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0194','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c334_2026_main_0194','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0194','doc_ocs_334_2026',paragraphs([194])).
contract_provenance_page('c334_2026_main_0194','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',195,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_334_2026',195,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0195','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c334_2026_main_0195','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0195','doc_ocs_334_2026',paragraphs([195])).
contract_provenance_page('c334_2026_main_0195','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',196,'CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_334_2026',196,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0196','CLÁUSULA DÉCIMA NONA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c334_2026_main_0196','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0196','doc_ocs_334_2026',paragraphs([196])).
contract_provenance_page('c334_2026_main_0196','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',197,'CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_334_2026',197,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0197','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c334_2026_main_0197','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0197','doc_ocs_334_2026',paragraphs([197])).
contract_provenance_page('c334_2026_main_0197','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',198,'CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_334_2026',198,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0198','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c334_2026_main_0198','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0198','doc_ocs_334_2026',paragraphs([198])).
contract_provenance_page('c334_2026_main_0198','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',199,'CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_334_2026',199,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0199','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c334_2026_main_0199','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0199','doc_ocs_334_2026',paragraphs([199])).
contract_provenance_page('c334_2026_main_0199','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',200,'CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_334_2026',200,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0200','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c334_2026_main_0200','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0200','doc_ocs_334_2026',paragraphs([200])).
contract_provenance_page('c334_2026_main_0200','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',201,'CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_334_2026',201,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0201','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c334_2026_main_0201','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0201','doc_ocs_334_2026',paragraphs([201])).
contract_provenance_page('c334_2026_main_0201','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',202,'CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_334_2026',202,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0202','CLÁUSULA VIGÉSIMA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c334_2026_main_0202','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0202','doc_ocs_334_2026',paragraphs([202])).
contract_provenance_page('c334_2026_main_0202','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',203,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_334_2026',203,[20]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0203','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c334_2026_main_0203','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0203','doc_ocs_334_2026',paragraphs([203])).
contract_provenance_page('c334_2026_main_0203','doc_ocs_334_2026',pages([20])).
contract_source_unit('doc_ocs_334_2026',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_334_2026',204,[20,21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0204','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c334_2026_main_0204','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0204','doc_ocs_334_2026',paragraphs([204])).
contract_provenance_page('c334_2026_main_0204','doc_ocs_334_2026',pages([20,21])).
contract_source_unit('doc_ocs_334_2026',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_334_2026',205,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0205','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c334_2026_main_0205','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0205','doc_ocs_334_2026',paragraphs([205])).
contract_provenance_page('c334_2026_main_0205','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_334_2026',206,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0206','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c334_2026_main_0206','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0206','doc_ocs_334_2026',paragraphs([206])).
contract_provenance_page('c334_2026_main_0206','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',207,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_334_2026',207,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0207','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c334_2026_main_0207','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0207','doc_ocs_334_2026',paragraphs([207])).
contract_provenance_page('c334_2026_main_0207','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',208,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_334_2026',208,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0208','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
clause_of('c334_2026_main_0208','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0208','doc_ocs_334_2026',paragraphs([208])).
contract_provenance_page('c334_2026_main_0208','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',209,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_334_2026',209,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0209','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c334_2026_main_0209','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0209','doc_ocs_334_2026',paragraphs([209])).
contract_provenance_page('c334_2026_main_0209','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',210,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_334_2026',210,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0210','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c334_2026_main_0210','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0210','doc_ocs_334_2026',paragraphs([210])).
contract_provenance_page('c334_2026_main_0210','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',211,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_334_2026',211,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0211','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c334_2026_main_0211','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0211','doc_ocs_334_2026',paragraphs([211])).
contract_provenance_page('c334_2026_main_0211','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',212,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_334_2026',212,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0212','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c334_2026_main_0212','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0212','doc_ocs_334_2026',paragraphs([212])).
contract_provenance_page('c334_2026_main_0212','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',213,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_334_2026',213,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0213','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c334_2026_main_0213','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0213','doc_ocs_334_2026',paragraphs([213])).
contract_provenance_page('c334_2026_main_0213','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',214,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_334_2026',214,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0214','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
clause_of('c334_2026_main_0214','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0214','doc_ocs_334_2026',paragraphs([214])).
contract_provenance_page('c334_2026_main_0214','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',215,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_334_2026',215,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0215','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c334_2026_main_0215','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0215','doc_ocs_334_2026',paragraphs([215])).
contract_provenance_page('c334_2026_main_0215','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',216,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_334_2026',216,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0216','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c334_2026_main_0216','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0216','doc_ocs_334_2026',paragraphs([216])).
contract_provenance_page('c334_2026_main_0216','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',217,'CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_334_2026',217,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0217','CLÁUSULA VIGÉSIMA PRIMEIRA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c334_2026_main_0217','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0217','doc_ocs_334_2026',paragraphs([217])).
contract_provenance_page('c334_2026_main_0217','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',218,'CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_334_2026',218,[21]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0218','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c334_2026_main_0218','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0218','doc_ocs_334_2026',paragraphs([218])).
contract_provenance_page('c334_2026_main_0218','doc_ocs_334_2026',pages([21])).
contract_source_unit('doc_ocs_334_2026',219,'CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 016/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
contract_source_location('doc_ocs_334_2026',219,[21,22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0219','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 016/2026 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Anexo VI - Minuta de Termo de Confidencialidade para Subcontratação').
clause_of('c334_2026_main_0219','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0219','doc_ocs_334_2026',paragraphs([219])).
contract_provenance_page('c334_2026_main_0219','doc_ocs_334_2026',pages([21,22])).
contract_source_unit('doc_ocs_334_2026',220,'CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_334_2026',220,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0220','CLÁUSULA VIGÉSIMA SEGUNDA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c334_2026_main_0220','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0220','doc_ocs_334_2026',paragraphs([220])).
contract_provenance_page('c334_2026_main_0220','doc_ocs_334_2026',pages([22])).
contract_source_unit('doc_ocs_334_2026',221,'CLÁUSULA VIGÉSIMA TERCEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_334_2026',221,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0221','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c334_2026_main_0221','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0221','doc_ocs_334_2026',paragraphs([221])).
contract_provenance_page('c334_2026_main_0221','doc_ocs_334_2026',pages([22])).
contract_source_unit('doc_ocs_334_2026',222,'CLÁUSULA VIGÉSIMA TERCEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_334_2026',222,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0222','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c334_2026_main_0222','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0222','doc_ocs_334_2026',paragraphs([222])).
contract_provenance_page('c334_2026_main_0222','doc_ocs_334_2026',pages([22])).
contract_source_unit('doc_ocs_334_2026',223,'CLÁUSULA VIGÉSIMA TERCEIRA – FORO','As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_334_2026',223,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0223','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c334_2026_main_0223','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0223','doc_ocs_334_2026',paragraphs([223])).
contract_provenance_page('c334_2026_main_0223','doc_ocs_334_2026',pages([22])).
contract_source_unit('doc_ocs_334_2026',224,'CLÁUSULA VIGÉSIMA TERCEIRA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_334_2026',224,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0224','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c334_2026_main_0224','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0224','doc_ocs_334_2026',paragraphs([224])).
contract_provenance_page('c334_2026_main_0224','doc_ocs_334_2026',pages([22])).
contract_source_unit('doc_ocs_334_2026',225,'CLÁUSULA VIGÉSIMA TERCEIRA – FORO','_____________________________________________________________________ PHONOWAY SISTEMAS LTDA.').
contract_source_location('doc_ocs_334_2026',225,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0225','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','_____________________________________________________________________ PHONOWAY SISTEMAS LTDA.').
clause_of('c334_2026_main_0225','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0225','doc_ocs_334_2026',paragraphs([225])).
contract_provenance_page('c334_2026_main_0225','doc_ocs_334_2026',pages([22])).
contract_source_unit('doc_ocs_334_2026',226,'CLÁUSULA VIGÉSIMA TERCEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_334_2026',226,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0226','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','Testemunhas:').
clause_of('c334_2026_main_0226','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0226','doc_ocs_334_2026',paragraphs([226])).
contract_provenance_page('c334_2026_main_0226','doc_ocs_334_2026',pages([22])).
contract_source_unit('doc_ocs_334_2026',227,'CLÁUSULA VIGÉSIMA TERCEIRA – FORO','_________________________________ _________________________________').
contract_source_location('doc_ocs_334_2026',227,[22]).
contract_clause('contrato_ocs_334_2026','c334_2026_main_0227','CLÁUSULA VIGÉSIMA TERCEIRA – FORO','_________________________________ _________________________________').
clause_of('c334_2026_main_0227','contrato_ocs_334_2026').
contract_provenance('c334_2026_main_0227','doc_ocs_334_2026',paragraphs([227])).
contract_provenance_page('c334_2026_main_0227','doc_ocs_334_2026',pages([22])).
et_source_paragraph('et_ocs_334_2026',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_334_2026',1,'preamble').
et_source_location('et_ocs_334_2026',1,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0001','Anexo I – item preamble','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c334_2026_et_0001','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0001','et_ocs_334_2026',paragraphs([1])).
et_provenance_page('c334_2026_et_0001','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',1,'teams_rooms_equipment_item_I','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
et_source_paragraph('et_ocs_334_2026',2,'1. OBJETO').
et_source_item('et_ocs_334_2026',2,'1').
et_source_location('et_ocs_334_2026',2,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0002','Anexo I – item 1','1. OBJETO').
clause_of('c334_2026_et_0002','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0002','et_ocs_334_2026',paragraphs([2])).
et_provenance_page('c334_2026_et_0002','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',2,'teams_rooms_equipment_item_I','documented_item','1. OBJETO').
et_source_paragraph('et_ocs_334_2026',3,'1.1. A presente licitação tem por objeto a aquisição de solução de videoconferência para salas médias com sistema Microsoft Teams Room (MTR), abrangendo o fornecimento de equipamentos, acessórios e manuais técnicos, bem como serviços de instalação, configuração e garantia estendida, conforme as especificações deste documento e de seus Anexos, visando a otimização da comunicação e colaboração em ambientes de trabalho.').
et_source_item('et_ocs_334_2026',3,'1.1').
et_source_location('et_ocs_334_2026',3,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0003','Anexo I – item 1.1','1.1. A presente licitação tem por objeto a aquisição de solução de videoconferência para salas médias com sistema Microsoft Teams Room (MTR), abrangendo o fornecimento de equipamentos, acessórios e manuais técnicos, bem como serviços de instalação, configuração e garantia estendida, conforme as especificações deste documento e de seus Anexos, visando a otimização da comunicação e colaboração em ambientes de trabalho.').
clause_of('c334_2026_et_0003','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0003','et_ocs_334_2026',paragraphs([3])).
et_provenance_page('c334_2026_et_0003','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',3,'teams_rooms_equipment_item_I','documented_item','1.1. A presente licitação tem por objeto a aquisição de solução de videoconferência para salas médias com sistema Microsoft Teams Room (MTR), abrangendo o fornecimento de equipamentos, acessórios e manuais técnicos, bem como serviços de instalação, configuração e garantia estendida, conforme as especificações deste documento e de seus Anexos, visando a otimização da comunicação e colaboração em ambientes de trabalho.').
et_source_paragraph('et_ocs_334_2026',4,'1.2. O objeto da contratação está dividido em dois itens, conforme a tabela abaixo: Quantidade Itens Descrição (unidades) a) a Solução MTR Completa incluindo instalação, garantia e treinamento Item I b) Microfone de expansão 32 Item II c) Licença Microsoft Teams Rooms Pro (12 meses) 87').
et_source_item('et_ocs_334_2026',4,'1.2').
et_source_location('et_ocs_334_2026',4,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0004','Anexo I – item 1.2','1.2. O objeto da contratação está dividido em dois itens, conforme a tabela abaixo: Quantidade Itens Descrição (unidades) a) a Solução MTR Completa incluindo instalação, garantia e treinamento Item I b) Microfone de expansão 32 Item II c) Licença Microsoft Teams Rooms Pro (12 meses) 87').
clause_of('c334_2026_et_0004','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0004','et_ocs_334_2026',paragraphs([4])).
et_provenance_page('c334_2026_et_0004','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',4,'teams_rooms_equipment_item_I','documented_item','1.2. O objeto da contratação está dividido em dois itens, conforme a tabela abaixo: Quantidade Itens Descrição (unidades) a) a Solução MTR Completa incluindo instalação, garantia e treinamento Item I b) Microfone de expansão 32 Item II c) Licença Microsoft Teams Rooms Pro (12 meses) 87').
et_source_paragraph('et_ocs_334_2026',5,'1.3. A tabela a seguir mostra a previsão de distribuição dos equipamentos da "Solução MTR Completa" (subitem ‘a’) pelas localidades do BNDES. Localidade Quantidade Rio de Janeiro 67 Brasília 8 São Paulo 7 Recife 3 TOTAL 85').
et_source_item('et_ocs_334_2026',5,'1.3').
et_source_location('et_ocs_334_2026',5,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0005','Anexo I – item 1.3','1.3. A tabela a seguir mostra a previsão de distribuição dos equipamentos da "Solução MTR Completa" (subitem ‘a’) pelas localidades do BNDES. Localidade Quantidade Rio de Janeiro 67 Brasília 8 São Paulo 7 Recife 3 TOTAL 85').
clause_of('c334_2026_et_0005','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0005','et_ocs_334_2026',paragraphs([5])).
et_provenance_page('c334_2026_et_0005','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',5,'teams_rooms_equipment_item_I','documented_item','1.3. A tabela a seguir mostra a previsão de distribuição dos equipamentos da "Solução MTR Completa" (subitem ‘a’) pelas localidades do BNDES. Localidade Quantidade Rio de Janeiro 67 Brasília 8 São Paulo 7 Recife 3 TOTAL 85').
et_source_paragraph('et_ocs_334_2026',6,'2. CONDIÇÕES GERAIS DA CONTRATAÇÃO').
et_source_item('et_ocs_334_2026',6,'2').
et_source_location('et_ocs_334_2026',6,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0006','Anexo I – item 2','2. CONDIÇÕES GERAIS DA CONTRATAÇÃO').
clause_of('c334_2026_et_0006','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0006','et_ocs_334_2026',paragraphs([6])).
et_provenance_page('c334_2026_et_0006','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',6,'teams_rooms_equipment_item_I','documented_item','2. CONDIÇÕES GERAIS DA CONTRATAÇÃO').
et_source_paragraph('et_ocs_334_2026',7,'2.1. Todos os equipamentos e componentes ofertados deverão ser novos, idênticos e sem uso anterior, e o modelo ofertado deverá estar em linha de produção, sem previsão de encerramento na data de entrega da proposta.').
et_source_item('et_ocs_334_2026',7,'2.1').
et_source_location('et_ocs_334_2026',7,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0007','Anexo I – item 2.1','2.1. Todos os equipamentos e componentes ofertados deverão ser novos, idênticos e sem uso anterior, e o modelo ofertado deverá estar em linha de produção, sem previsão de encerramento na data de entrega da proposta.').
clause_of('c334_2026_et_0007','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0007','et_ocs_334_2026',paragraphs([7])).
et_provenance_page('c334_2026_et_0007','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',7,'teams_rooms_equipment_item_I','documented_item','2.1. Todos os equipamentos e componentes ofertados deverão ser novos, idênticos e sem uso anterior, e o modelo ofertado deverá estar em linha de produção, sem previsão de encerramento na data de entrega da proposta.').
et_source_paragraph('et_ocs_334_2026',8,'2.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelos licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas Especificações Técnicas. Caberá à equipe técnica a análise e o parecer final quanto à equivalência ou superioridade do desempenho ofertado, bem como sua compatibilidade com os requisitos definidos.').
et_source_item('et_ocs_334_2026',8,'2.2').
et_source_location('et_ocs_334_2026',8,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0008','Anexo I – item 2.2','2.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelos licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas Especificações Técnicas. Caberá à equipe técnica a análise e o parecer final quanto à equivalência ou superioridade do desempenho ofertado, bem como sua compatibilidade com os requisitos definidos.').
clause_of('c334_2026_et_0008','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0008','et_ocs_334_2026',paragraphs([8])).
et_provenance_page('c334_2026_et_0008','et_ocs_334_2026',pages([23])).
et_tender_requirement('et_ocs_334_2026',8,'2.2. As características técnicas descritas para todos os equipamentos, dispositivos, materiais e softwares solicitados neste documento são as mínimas que devem ser atendidas pelos licitantes. Assim sendo, podem ser oferecidos quaisquer outros de desempenho equivalentes ou superiores, desde que compatíveis com os requisitos destas Especificações Técnicas. Caberá à equipe técnica a análise e o parecer final quanto à equivalência ou superioridade do desempenho ofertado, bem como sua compatibilidade com os requisitos definidos.').
et_source_paragraph('et_ocs_334_2026',9,'2.3. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. Os equipamentos e fontes devem ser do tipo bivolt com seleção automática de tensão (na faixa de 100 a 240 V) e frequência (de 50/60 Hz). Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',9,'2.3').
et_source_location('et_ocs_334_2026',9,pages([23])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0009','Anexo I – item 2.3','2.3. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. Os equipamentos e fontes devem ser do tipo bivolt com seleção automática de tensão (na faixa de 100 a 240 V) e frequência (de 50/60 Hz). Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0009','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0009','et_ocs_334_2026',paragraphs([9])).
et_provenance_page('c334_2026_et_0009','et_ocs_334_2026',pages([23])).
et_specification('et_ocs_334_2026',9,'teams_rooms_equipment_item_I','documented_item','2.3. Todos os cabos de conexão à rede elétrica deverão seguir o padrão NBR 14136:2002. Os equipamentos e fontes devem ser do tipo bivolt com seleção automática de tensão (na faixa de 100 a 240 V) e frequência (de 50/60 Hz). Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',10,'2.4. O número de série de cada equipamento deve ser único, afixado em local visível, na parte externa do equipamento.').
et_source_item('et_ocs_334_2026',10,'2.4').
et_source_location('et_ocs_334_2026',10,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0010','Anexo I – item 2.4','2.4. O número de série de cada equipamento deve ser único, afixado em local visível, na parte externa do equipamento.').
clause_of('c334_2026_et_0010','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0010','et_ocs_334_2026',paragraphs([10])).
et_provenance_page('c334_2026_et_0010','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',10,'teams_rooms_equipment_item_I','documented_item','2.4. O número de série de cada equipamento deve ser único, afixado em local visível, na parte externa do equipamento.').
et_source_paragraph('et_ocs_334_2026',11,'2.5. Os dispositivos fornecidos deverão ser certificados pela Microsoft para uso com sistema Microsoft Teams Room (MTR). Essa certificação deve permanecer válida durante toda a vigência do contrato e do período de garantia estendida. A confirmação da certificação será feita através do catálogo oficial da Microsoft: https://learn.microsoft.com/pt- br/microsoftteams/rooms/certified-hardware?tabs=Windows.').
et_source_item('et_ocs_334_2026',11,'2.5').
et_source_location('et_ocs_334_2026',11,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0011','Anexo I – item 2.5','2.5. Os dispositivos fornecidos deverão ser certificados pela Microsoft para uso com sistema Microsoft Teams Room (MTR). Essa certificação deve permanecer válida durante toda a vigência do contrato e do período de garantia estendida. A confirmação da certificação será feita através do catálogo oficial da Microsoft: https://learn.microsoft.com/pt- br/microsoftteams/rooms/certified-hardware?tabs=Windows.').
clause_of('c334_2026_et_0011','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0011','et_ocs_334_2026',paragraphs([11])).
et_provenance_page('c334_2026_et_0011','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',11,'teams_rooms_equipment_item_I','documented_item','2.5. Os dispositivos fornecidos deverão ser certificados pela Microsoft para uso com sistema Microsoft Teams Room (MTR). Essa certificação deve permanecer válida durante toda a vigência do contrato e do período de garantia estendida. A confirmação da certificação será feita através do catálogo oficial da Microsoft: https://learn.microsoft.com/pt- br/microsoftteams/rooms/certified-hardware?tabs=Windows.').
et_source_paragraph('et_ocs_334_2026',12,'3. DESCRIÇÃO DA SOLUÇÃO').
et_source_item('et_ocs_334_2026',12,'3').
et_source_location('et_ocs_334_2026',12,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0012','Anexo I – item 3','3. DESCRIÇÃO DA SOLUÇÃO').
clause_of('c334_2026_et_0012','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0012','et_ocs_334_2026',paragraphs([12])).
et_provenance_page('c334_2026_et_0012','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',12,'teams_rooms_equipment_item_I','documented_item','3. DESCRIÇÃO DA SOLUÇÃO').
et_source_paragraph('et_ocs_334_2026',13,'3.1. A solução será composta por 2 (dois) itens, sendo o Item I composto por 2 (dois) componentes essenciais e indissociáveis: Hardware (Kit MTR e microfones de expansão), e Serviços Agregados (Implantação e garantia), e o Item II correspondente às licenças necessárias para o funcionamento da solução.').
et_source_item('et_ocs_334_2026',13,'3.1').
et_source_location('et_ocs_334_2026',13,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0013','Anexo I – item 3.1','3.1. A solução será composta por 2 (dois) itens, sendo o Item I composto por 2 (dois) componentes essenciais e indissociáveis: Hardware (Kit MTR e microfones de expansão), e Serviços Agregados (Implantação e garantia), e o Item II correspondente às licenças necessárias para o funcionamento da solução.').
clause_of('c334_2026_et_0013','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0013','et_ocs_334_2026',paragraphs([13])).
et_provenance_page('c334_2026_et_0013','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',13,'teams_rooms_equipment_item_I','documented_item','3.1. A solução será composta por 2 (dois) itens, sendo o Item I composto por 2 (dois) componentes essenciais e indissociáveis: Hardware (Kit MTR e microfones de expansão), e Serviços Agregados (Implantação e garantia), e o Item II correspondente às licenças necessárias para o funcionamento da solução.').
et_source_paragraph('et_ocs_334_2026',14,'3.2. Item I – Componente de Hardware (Kit MTR e microfones de expansão):').
et_source_item('et_ocs_334_2026',14,'3.2').
et_source_location('et_ocs_334_2026',14,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0014','Anexo I – item 3.2','3.2. Item I – Componente de Hardware (Kit MTR e microfones de expansão):').
clause_of('c334_2026_et_0014','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0014','et_ocs_334_2026',paragraphs([14])).
et_provenance_page('c334_2026_et_0014','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',14,'teams_rooms_equipment_item_I','documented_item','3.2. Item I – Componente de Hardware (Kit MTR e microfones de expansão):').
et_source_paragraph('et_ocs_334_2026',15,'3.2.1. Refere-se ao conjunto de equipamentos que viabiliza a realização de videoconferências para Microsoft Teams Rooms.').
et_source_item('et_ocs_334_2026',15,'3.2.1').
et_source_location('et_ocs_334_2026',15,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0015','Anexo I – item 3.2.1','3.2.1. Refere-se ao conjunto de equipamentos que viabiliza a realização de videoconferências para Microsoft Teams Rooms.').
clause_of('c334_2026_et_0015','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0015','et_ocs_334_2026',paragraphs([15])).
et_provenance_page('c334_2026_et_0015','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',15,'teams_rooms_equipment_item_I','documented_item','3.2.1. Refere-se ao conjunto de equipamentos que viabiliza a realização de videoconferências para Microsoft Teams Rooms.').
et_source_paragraph('et_ocs_334_2026',16,'3.2.2. O Kit é formado, no mínimo, por uma Unidade de Processamento (Mini-PC), um Console de Controle, uma Câmera Inteligente e um Sistema de Áudio.').
et_source_item('et_ocs_334_2026',16,'3.2.2').
et_source_location('et_ocs_334_2026',16,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0016','Anexo I – item 3.2.2','3.2.2. O Kit é formado, no mínimo, por uma Unidade de Processamento (Mini-PC), um Console de Controle, uma Câmera Inteligente e um Sistema de Áudio.').
clause_of('c334_2026_et_0016','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0016','et_ocs_334_2026',paragraphs([16])).
et_provenance_page('c334_2026_et_0016','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',16,'teams_rooms_equipment_item_I','documented_item','3.2.2. O Kit é formado, no mínimo, por uma Unidade de Processamento (Mini-PC), um Console de Controle, uma Câmera Inteligente e um Sistema de Áudio.').
et_source_paragraph('et_ocs_334_2026',17,'3.2.3. A finalidade deste componente é fornecer a infraestrutura física para as funcionalidades da solução.').
et_source_item('et_ocs_334_2026',17,'3.2.3').
et_source_location('et_ocs_334_2026',17,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0017','Anexo I – item 3.2.3','3.2.3. A finalidade deste componente é fornecer a infraestrutura física para as funcionalidades da solução.').
clause_of('c334_2026_et_0017','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0017','et_ocs_334_2026',paragraphs([17])).
et_provenance_page('c334_2026_et_0017','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',17,'teams_rooms_equipment_item_I','documented_item','3.2.3. A finalidade deste componente é fornecer a infraestrutura física para as funcionalidades da solução.').
et_source_paragraph('et_ocs_334_2026',18,'3.2.4. O microfone de expansão tem o objetivo de melhorar a captação de áudio e alcance do sistema de autofalantes para salas maiores que a média observada.').
et_source_item('et_ocs_334_2026',18,'3.2.4').
et_source_location('et_ocs_334_2026',18,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0018','Anexo I – item 3.2.4','3.2.4. O microfone de expansão tem o objetivo de melhorar a captação de áudio e alcance do sistema de autofalantes para salas maiores que a média observada.').
clause_of('c334_2026_et_0018','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0018','et_ocs_334_2026',paragraphs([18])).
et_provenance_page('c334_2026_et_0018','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',18,'teams_rooms_equipment_item_I','documented_item','3.2.4. O microfone de expansão tem o objetivo de melhorar a captação de áudio e alcance do sistema de autofalantes para salas maiores que a média observada.').
et_source_paragraph('et_ocs_334_2026',19,'3.3. Item I – Componente de Serviços Agregados (Implantação e Garantia):').
et_source_item('et_ocs_334_2026',19,'3.3').
et_source_location('et_ocs_334_2026',19,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0019','Anexo I – item 3.3','3.3. Item I – Componente de Serviços Agregados (Implantação e Garantia):').
clause_of('c334_2026_et_0019','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0019','et_ocs_334_2026',paragraphs([19])).
et_provenance_page('c334_2026_et_0019','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',19,'teams_rooms_equipment_item_I','documented_item','3.3. Item I – Componente de Serviços Agregados (Implantação e Garantia):').
et_source_paragraph('et_ocs_334_2026',20,'3.3.1. Refere-se a todo o esforço necessário para que a solução seja entregue em pleno funcionamento.').
et_source_item('et_ocs_334_2026',20,'3.3.1').
et_source_location('et_ocs_334_2026',20,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0020','Anexo I – item 3.3.1','3.3.1. Refere-se a todo o esforço necessário para que a solução seja entregue em pleno funcionamento.').
clause_of('c334_2026_et_0020','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0020','et_ocs_334_2026',paragraphs([20])).
et_provenance_page('c334_2026_et_0020','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',20,'teams_rooms_equipment_item_I','documented_item','3.3.1. Refere-se a todo o esforço necessário para que a solução seja entregue em pleno funcionamento.').
et_source_paragraph('et_ocs_334_2026',21,'3.3.2. A finalidade deste componente é garantir que os 85 (oitenta e cinco) kits sejam profissionalmente instalados, configurados e testados, e que o BNDES tenha a garantia exigida no item 6.3.').
et_source_item('et_ocs_334_2026',21,'3.3.2').
et_source_location('et_ocs_334_2026',21,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0021','Anexo I – item 3.3.2','3.3.2. A finalidade deste componente é garantir que os 85 (oitenta e cinco) kits sejam profissionalmente instalados, configurados e testados, e que o BNDES tenha a garantia exigida no item 6.3.').
clause_of('c334_2026_et_0021','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0021','et_ocs_334_2026',paragraphs([21])).
et_provenance_page('c334_2026_et_0021','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',21,'teams_rooms_equipment_item_I','documented_item','3.3.2. A finalidade deste componente é garantir que os 85 (oitenta e cinco) kits sejam profissionalmente instalados, configurados e testados, e que o BNDES tenha a garantia exigida no item 6.3.').
et_source_paragraph('et_ocs_334_2026',22,'3.3.3. Este componente inclui, no mínimo: (i) serviços de instalação física (in loco) e configuração da solução no tenant do Microsoft 365 do BNDES; e (ii) serviços de garantia on- site de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
et_source_item('et_ocs_334_2026',22,'3.3.3').
et_source_location('et_ocs_334_2026',22,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0022','Anexo I – item 3.3.3','3.3.3. Este componente inclui, no mínimo: (i) serviços de instalação física (in loco) e configuração da solução no tenant do Microsoft 365 do BNDES; e (ii) serviços de garantia on- site de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
clause_of('c334_2026_et_0022','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0022','et_ocs_334_2026',paragraphs([22])).
et_provenance_page('c334_2026_et_0022','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',22,'teams_rooms_equipment_item_I','documented_item','3.3.3. Este componente inclui, no mínimo: (i) serviços de instalação física (in loco) e configuração da solução no tenant do Microsoft 365 do BNDES; e (ii) serviços de garantia on- site de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
et_source_paragraph('et_ocs_334_2026',23,'3.4. Item 2 – Componente de Software (Licenciamento):').
et_source_item('et_ocs_334_2026',23,'3.4').
et_source_location('et_ocs_334_2026',23,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0023','Anexo I – item 3.4','3.4. Item 2 – Componente de Software (Licenciamento):').
clause_of('c334_2026_et_0023','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0023','et_ocs_334_2026',paragraphs([23])).
et_provenance_page('c334_2026_et_0023','et_ocs_334_2026',pages([24])).
et_tender_requirement('et_ocs_334_2026',23,'3.4. Item 2 – Componente de Software (Licenciamento):').
et_source_paragraph('et_ocs_334_2026',24,'3.4.1. Refere-se à subscrição do software Microsoft Teams Rooms Pro que ativa as funcionalidades técnicas do hardware requeridas.').
et_source_item('et_ocs_334_2026',24,'3.4.1').
et_source_location('et_ocs_334_2026',24,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0024','Anexo I – item 3.4.1','3.4.1. Refere-se à subscrição do software Microsoft Teams Rooms Pro que ativa as funcionalidades técnicas do hardware requeridas.').
clause_of('c334_2026_et_0024','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0024','et_ocs_334_2026',paragraphs([24])).
et_provenance_page('c334_2026_et_0024','et_ocs_334_2026',pages([24])).
et_tender_requirement('et_ocs_334_2026',24,'3.4.1. Refere-se à subscrição do software Microsoft Teams Rooms Pro que ativa as funcionalidades técnicas do hardware requeridas.').
et_source_paragraph('et_ocs_334_2026',25,'3.4.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365.').
et_source_item('et_ocs_334_2026',25,'3.4.2').
et_source_location('et_ocs_334_2026',25,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0025','Anexo I – item 3.4.2','3.4.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365.').
clause_of('c334_2026_et_0025','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0025','et_ocs_334_2026',paragraphs([25])).
et_provenance_page('c334_2026_et_0025','et_ocs_334_2026',pages([24])).
et_tender_requirement('et_ocs_334_2026',25,'3.4.2. A finalidade deste componente é garantir que os equipamentos estejam licenciados, seguros, gerenciáveis e operacionais dentro do ecossistema Microsoft 365.').
et_source_paragraph('et_ocs_334_2026',26,'4. PROPOSTAS DE PREÇOS').
et_source_item('et_ocs_334_2026',26,'4').
et_source_location('et_ocs_334_2026',26,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0026','Anexo I – item 4','4. PROPOSTAS DE PREÇOS').
clause_of('c334_2026_et_0026','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0026','et_ocs_334_2026',paragraphs([26])).
et_provenance_page('c334_2026_et_0026','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',26,'teams_rooms_equipment_item_I','documented_item','4. PROPOSTAS DE PREÇOS').
et_source_paragraph('et_ocs_334_2026',27,'4.1. A Licitante deverá cotar, em valores unitários e globais, o(s) subitem(ns) (‘a’ e ‘b’ ou ‘c’) incluído(s) no Item para o qual está ofertando sua proposta, observando as seguintes premissas para a formação do preço:').
et_source_item('et_ocs_334_2026',27,'4.1').
et_source_location('et_ocs_334_2026',27,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0027','Anexo I – item 4.1','4.1. A Licitante deverá cotar, em valores unitários e globais, o(s) subitem(ns) (‘a’ e ‘b’ ou ‘c’) incluído(s) no Item para o qual está ofertando sua proposta, observando as seguintes premissas para a formação do preço:').
clause_of('c334_2026_et_0027','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0027','et_ocs_334_2026',paragraphs([27])).
et_provenance_page('c334_2026_et_0027','et_ocs_334_2026',pages([24])).
et_tender_requirement('et_ocs_334_2026',27,'4.1. A Licitante deverá cotar, em valores unitários e globais, o(s) subitem(ns) (‘a’ e ‘b’ ou ‘c’) incluído(s) no Item para o qual está ofertando sua proposta, observando as seguintes premissas para a formação do preço:').
et_source_paragraph('et_ocs_334_2026',28,'4.1.1. Subitens ''a'' e ''b'' (Hardware e Serviços): Devem considerar o fornecimento integral da solução, incluindo instalação, treinamento e a garantia técnica de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',28,'4.1.1').
et_source_location('et_ocs_334_2026',28,pages([24])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0028','Anexo I – item 4.1.1','4.1.1. Subitens ''a'' e ''b'' (Hardware e Serviços): Devem considerar o fornecimento integral da solução, incluindo instalação, treinamento e a garantia técnica de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0028','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0028','et_ocs_334_2026',paragraphs([28])).
et_provenance_page('c334_2026_et_0028','et_ocs_334_2026',pages([24])).
et_specification('et_ocs_334_2026',28,'teams_rooms_equipment_item_I','documented_item','4.1.1. Subitens ''a'' e ''b'' (Hardware e Serviços): Devem considerar o fornecimento integral da solução, incluindo instalação, treinamento e a garantia técnica de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',29,'4.1.2. Subitem ''c'' (Licenciamento): Deve considerar o valor total para a subscrição com vigência inicial de 12 (doze) meses a partir da data de emissão do Termo de Recebimento Definitivo do licenciamento.').
et_source_item('et_ocs_334_2026',29,'4.1.2').
et_source_location('et_ocs_334_2026',29,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0029','Anexo I – item 4.1.2','4.1.2. Subitem ''c'' (Licenciamento): Deve considerar o valor total para a subscrição com vigência inicial de 12 (doze) meses a partir da data de emissão do Termo de Recebimento Definitivo do licenciamento.').
clause_of('c334_2026_et_0029','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0029','et_ocs_334_2026',paragraphs([29])).
et_provenance_page('c334_2026_et_0029','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',29,'teams_rooms_equipment_item_I','documented_item','4.1.2. Subitem ''c'' (Licenciamento): Deve considerar o valor total para a subscrição com vigência inicial de 12 (doze) meses a partir da data de emissão do Termo de Recebimento Definitivo do licenciamento.').
et_source_paragraph('et_ocs_334_2026',30,'4.2. Nos preços cotados, deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_334_2026',30,'4.2').
et_source_location('et_ocs_334_2026',30,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0030','Anexo I – item 4.2','4.2. Nos preços cotados, deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c334_2026_et_0030','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0030','et_ocs_334_2026',paragraphs([30])).
et_provenance_page('c334_2026_et_0030','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',30,'teams_rooms_equipment_item_I','documented_item','4.2. Nos preços cotados, deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_paragraph('et_ocs_334_2026',31,'4.3. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_334_2026',31,'4.3').
et_source_location('et_ocs_334_2026',31,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0031','Anexo I – item 4.3','4.3. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c334_2026_et_0031','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0031','et_ocs_334_2026',paragraphs([31])).
et_provenance_page('c334_2026_et_0031','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',31,'teams_rooms_equipment_item_I','documented_item','4.3. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_paragraph('et_ocs_334_2026',32,'4.4. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
et_source_item('et_ocs_334_2026',32,'4.4').
et_source_location('et_ocs_334_2026',32,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0032','Anexo I – item 4.4','4.4. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
clause_of('c334_2026_et_0032','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0032','et_ocs_334_2026',paragraphs([32])).
et_provenance_page('c334_2026_et_0032','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',32,'teams_rooms_equipment_item_I','documented_item','4.4. A Proposta deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos, a partir da data de abertura das propostas.').
et_source_paragraph('et_ocs_334_2026',33,'4.5. Cada contrato terá vigência de 12 (doze) meses.').
et_source_item('et_ocs_334_2026',33,'4.5').
et_source_location('et_ocs_334_2026',33,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0033','Anexo I – item 4.5','4.5. Cada contrato terá vigência de 12 (doze) meses.').
clause_of('c334_2026_et_0033','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0033','et_ocs_334_2026',paragraphs([33])).
et_provenance_page('c334_2026_et_0033','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',33,'teams_rooms_equipment_item_I','documented_item','4.5. Cada contrato terá vigência de 12 (doze) meses.').
et_source_paragraph('et_ocs_334_2026',34,'4.5.1. As licenças do subitem ‘c’ deverão ser disponibilizadas com subscrição válida por 12 (doze) meses, contados da emissão do Termo de Recebimento Definitivo do licenciamento. O contrato correspondente terá vigência de 12 (doze) meses contados da data de assinatura, podendo ser prorrogado, mediante aditivo, observado o limite total de 24 (vinte e quatro) meses.').
et_source_item('et_ocs_334_2026',34,'4.5.1').
et_source_location('et_ocs_334_2026',34,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0034','Anexo I – item 4.5.1','4.5.1. As licenças do subitem ‘c’ deverão ser disponibilizadas com subscrição válida por 12 (doze) meses, contados da emissão do Termo de Recebimento Definitivo do licenciamento. O contrato correspondente terá vigência de 12 (doze) meses contados da data de assinatura, podendo ser prorrogado, mediante aditivo, observado o limite total de 24 (vinte e quatro) meses.').
clause_of('c334_2026_et_0034','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0034','et_ocs_334_2026',paragraphs([34])).
et_provenance_page('c334_2026_et_0034','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',34,'teams_rooms_equipment_item_I','documented_item','4.5.1. As licenças do subitem ‘c’ deverão ser disponibilizadas com subscrição válida por 12 (doze) meses, contados da emissão do Termo de Recebimento Definitivo do licenciamento. O contrato correspondente terá vigência de 12 (doze) meses contados da data de assinatura, podendo ser prorrogado, mediante aditivo, observado o limite total de 24 (vinte e quatro) meses.').
et_source_paragraph('et_ocs_334_2026',35,'4.5.2. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato.').
et_source_item('et_ocs_334_2026',35,'4.5.2').
et_source_location('et_ocs_334_2026',35,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0035','Anexo I – item 4.5.2','4.5.2. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato.').
clause_of('c334_2026_et_0035','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0035','et_ocs_334_2026',paragraphs([35])).
et_provenance_page('c334_2026_et_0035','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',35,'teams_rooms_equipment_item_I','documented_item','4.5.2. A eventual prorrogação deste licenciamento, a critério do BNDES, será objeto de reajuste de valores, através da aplicação do Índice de Custo da Tecnologia da Informação (ICTI), como forma de manutenção do equilíbrio econômico-financeiro, conforme regras a serem definidas no Contrato.').
et_source_paragraph('et_ocs_334_2026',36,'5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA E HABILITAÇÃO TÉCNICA').
et_source_item('et_ocs_334_2026',36,'5').
et_source_location('et_ocs_334_2026',36,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0036','Anexo I – item 5','5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA E HABILITAÇÃO TÉCNICA').
clause_of('c334_2026_et_0036','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0036','et_ocs_334_2026',paragraphs([36])).
et_provenance_page('c334_2026_et_0036','et_ocs_334_2026',pages([25])).
et_tender_requirement('et_ocs_334_2026',36,'5. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA E HABILITAÇÃO TÉCNICA').
et_source_paragraph('et_ocs_334_2026',37,'5.1. Para o Item I (Hardware e Serviços)').
et_source_item('et_ocs_334_2026',37,'5.1').
et_source_location('et_ocs_334_2026',37,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0037','Anexo I – item 5.1','5.1. Para o Item I (Hardware e Serviços)').
clause_of('c334_2026_et_0037','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0037','et_ocs_334_2026',paragraphs([37])).
et_provenance_page('c334_2026_et_0037','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',37,'teams_rooms_equipment_item_I','documented_item','5.1. Para o Item I (Hardware e Serviços)').
et_source_paragraph('et_ocs_334_2026',38,'5.1.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de, pelo menos, 50% (cinquenta por cento) do total dos kits MTR a serem fornecidos no respectivo item, independentemente do porte, incluindo os respectivos consoles de controles de operações por Touch Screen, serviço de instalação e garantia.').
et_source_item('et_ocs_334_2026',38,'5.1.1').
et_source_location('et_ocs_334_2026',38,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0038','Anexo I – item 5.1.1','5.1.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de, pelo menos, 50% (cinquenta por cento) do total dos kits MTR a serem fornecidos no respectivo item, independentemente do porte, incluindo os respectivos consoles de controles de operações por Touch Screen, serviço de instalação e garantia.').
clause_of('c334_2026_et_0038','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0038','et_ocs_334_2026',paragraphs([38])).
et_provenance_page('c334_2026_et_0038','et_ocs_334_2026',pages([25])).
et_tender_requirement('et_ocs_334_2026',38,'5.1.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de, pelo menos, 50% (cinquenta por cento) do total dos kits MTR a serem fornecidos no respectivo item, independentemente do porte, incluindo os respectivos consoles de controles de operações por Touch Screen, serviço de instalação e garantia.').
et_source_paragraph('et_ocs_334_2026',39,'5.1.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido.').
et_source_item('et_ocs_334_2026',39,'5.1.2').
et_source_location('et_ocs_334_2026',39,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0039','Anexo I – item 5.1.2','5.1.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido.').
clause_of('c334_2026_et_0039','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0039','et_ocs_334_2026',paragraphs([39])).
et_provenance_page('c334_2026_et_0039','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',39,'teams_rooms_equipment_item_I','documented_item','5.1.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido.').
et_source_paragraph('et_ocs_334_2026',40,'5.1.3. O BNDES poderá realizar análise e avaliação da conformidade da proposta, mediante homologação de amostras ou prova de conceito, entre outros testes de interesse do BNDES, de modo a comprovar sua aderência às especificações definidas.').
et_source_item('et_ocs_334_2026',40,'5.1.3').
et_source_location('et_ocs_334_2026',40,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0040','Anexo I – item 5.1.3','5.1.3. O BNDES poderá realizar análise e avaliação da conformidade da proposta, mediante homologação de amostras ou prova de conceito, entre outros testes de interesse do BNDES, de modo a comprovar sua aderência às especificações definidas.').
clause_of('c334_2026_et_0040','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0040','et_ocs_334_2026',paragraphs([40])).
et_provenance_page('c334_2026_et_0040','et_ocs_334_2026',pages([25])).
et_specification('et_ocs_334_2026',40,'teams_rooms_equipment_item_I','documented_item','5.1.3. O BNDES poderá realizar análise e avaliação da conformidade da proposta, mediante homologação de amostras ou prova de conceito, entre outros testes de interesse do BNDES, de modo a comprovar sua aderência às especificações definidas.').
et_source_paragraph('et_ocs_334_2026',41,'5.1.4. A Licitante deverá apresentar declaração própria de que contratará, junto ao(s) fabricante(s) dos equipamentos a serem fornecidos, a garantia, nas condições definidas nestas Especificações Técnicas, conforme modelo disponível no Anexo V do Edital (Erro! Fonte de referência não encontrada.).').
et_source_item('et_ocs_334_2026',41,'5.1.4').
et_source_location('et_ocs_334_2026',41,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0041','Anexo I – item 5.1.4','5.1.4. A Licitante deverá apresentar declaração própria de que contratará, junto ao(s) fabricante(s) dos equipamentos a serem fornecidos, a garantia, nas condições definidas nestas Especificações Técnicas, conforme modelo disponível no Anexo V do Edital (Erro! Fonte de referência não encontrada.).').
clause_of('c334_2026_et_0041','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0041','et_ocs_334_2026',paragraphs([41])).
et_provenance_page('c334_2026_et_0041','et_ocs_334_2026',pages([25])).
et_tender_requirement('et_ocs_334_2026',41,'5.1.4. A Licitante deverá apresentar declaração própria de que contratará, junto ao(s) fabricante(s) dos equipamentos a serem fornecidos, a garantia, nas condições definidas nestas Especificações Técnicas, conforme modelo disponível no Anexo V do Edital (Erro! Fonte de referência não encontrada.).').
et_source_paragraph('et_ocs_334_2026',42,'5.1.5. Em vista do disposto no artigo 71, § único, inciso II do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES), cabe observar que a licitante vencedora deverá apresentar em sua proposta certificado de que os equipamentos foram produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte.').
et_source_item('et_ocs_334_2026',42,'5.1.5').
et_source_location('et_ocs_334_2026',42,pages([25])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0042','Anexo I – item 5.1.5','5.1.5. Em vista do disposto no artigo 71, § único, inciso II do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES), cabe observar que a licitante vencedora deverá apresentar em sua proposta certificado de que os equipamentos foram produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte.').
clause_of('c334_2026_et_0042','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0042','et_ocs_334_2026',paragraphs([42])).
et_provenance_page('c334_2026_et_0042','et_ocs_334_2026',pages([25])).
et_tender_requirement('et_ocs_334_2026',42,'5.1.5. Em vista do disposto no artigo 71, § único, inciso II do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES), cabe observar que a licitante vencedora deverá apresentar em sua proposta certificado de que os equipamentos foram produzidos levando-se em conta critérios ambientais e seus respectivos impactos no seu uso e descarte.').
et_source_paragraph('et_ocs_334_2026',43,'5.1.6. Dentre as certificações que podem ser apresentadas estão EPEAT, RoHS, Rótulo Ecológico da ABNT, ou ainda certificação emitida por instituição pública oficial, instituição Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com estas exigências.').
et_source_item('et_ocs_334_2026',43,'5.1.6').
et_source_location('et_ocs_334_2026',43,pages([25,26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0043','Anexo I – item 5.1.6','5.1.6. Dentre as certificações que podem ser apresentadas estão EPEAT, RoHS, Rótulo Ecológico da ABNT, ou ainda certificação emitida por instituição pública oficial, instituição Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com estas exigências.').
clause_of('c334_2026_et_0043','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0043','et_ocs_334_2026',paragraphs([43])).
et_provenance_page('c334_2026_et_0043','et_ocs_334_2026',pages([25,26])).
et_specification('et_ocs_334_2026',43,'teams_rooms_equipment_item_I','documented_item','5.1.6. Dentre as certificações que podem ser apresentadas estão EPEAT, RoHS, Rótulo Ecológico da ABNT, ou ainda certificação emitida por instituição pública oficial, instituição Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT acreditada, pela apresentação do relatório de conformidade ou por qualquer outro meio de prova que ateste que o bem fornecido cumpre com estas exigências.').
et_source_paragraph('et_ocs_334_2026',44,'5.2. Para o Item II (Licenciamento)').
et_source_item('et_ocs_334_2026',44,'5.2').
et_source_location('et_ocs_334_2026',44,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0044','Anexo I – item 5.2','5.2. Para o Item II (Licenciamento)').
clause_of('c334_2026_et_0044','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0044','et_ocs_334_2026',paragraphs([44])).
et_provenance_page('c334_2026_et_0044','et_ocs_334_2026',pages([26])).
et_tender_requirement('et_ocs_334_2026',44,'5.2. Para o Item II (Licenciamento)').
et_source_paragraph('et_ocs_334_2026',45,'5.2.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de pelo menos 50% (cinquenta por cento) do total de licenças Microsoft Teams Rooms Pro a serem fornecidas no respectivo item.').
et_source_item('et_ocs_334_2026',45,'5.2.1').
et_source_location('et_ocs_334_2026',45,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0045','Anexo I – item 5.2.1','5.2.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de pelo menos 50% (cinquenta por cento) do total de licenças Microsoft Teams Rooms Pro a serem fornecidas no respectivo item.').
clause_of('c334_2026_et_0045','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0045','et_ocs_334_2026',paragraphs([45])).
et_provenance_page('c334_2026_et_0045','et_ocs_334_2026',pages([26])).
et_tender_requirement('et_ocs_334_2026',45,'5.2.1. A Licitante deverá apresentar atestado(s) de capacidade técnica operacional, fornecido(s) por pessoa(s) jurídica(s) de direito público ou privado, que comprove(m) o fornecimento de pelo menos 50% (cinquenta por cento) do total de licenças Microsoft Teams Rooms Pro a serem fornecidas no respectivo item.').
et_source_paragraph('et_ocs_334_2026',46,'5.2.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido.').
et_source_item('et_ocs_334_2026',46,'5.2.2').
et_source_location('et_ocs_334_2026',46,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0046','Anexo I – item 5.2.2','5.2.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido.').
clause_of('c334_2026_et_0046','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0046','et_ocs_334_2026',paragraphs([46])).
et_provenance_page('c334_2026_et_0046','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',46,'teams_rooms_equipment_item_I','documented_item','5.2.2. Será permitido o somatório das quantidades realizadas em diferentes atestados para comprovar o quantitativo mínimo exigido.').
et_source_paragraph('et_ocs_334_2026',47,'5.2.2.1. A Licitante deverá ser parceira Microsoft do tipo LSP (Licensing Solution Partner). Este requisito visa conformidade com as regras para participação em licitações públicas da fabricante Microsoft, que estabelece que “para os contratos de licenciamento em volume Enterprise Agreement, Enterprise Agreement Subscription e Select Plus a participação nos certames públicos é feita unicamente pelos LSP (Licensing Solution Providers)”1.').
et_source_item('et_ocs_334_2026',47,'5.2.2.1').
et_source_location('et_ocs_334_2026',47,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0047','Anexo I – item 5.2.2.1','5.2.2.1. A Licitante deverá ser parceira Microsoft do tipo LSP (Licensing Solution Partner). Este requisito visa conformidade com as regras para participação em licitações públicas da fabricante Microsoft, que estabelece que “para os contratos de licenciamento em volume Enterprise Agreement, Enterprise Agreement Subscription e Select Plus a participação nos certames públicos é feita unicamente pelos LSP (Licensing Solution Providers)”1.').
clause_of('c334_2026_et_0047','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0047','et_ocs_334_2026',paragraphs([47])).
et_provenance_page('c334_2026_et_0047','et_ocs_334_2026',pages([26])).
et_tender_requirement('et_ocs_334_2026',47,'5.2.2.1. A Licitante deverá ser parceira Microsoft do tipo LSP (Licensing Solution Partner). Este requisito visa conformidade com as regras para participação em licitações públicas da fabricante Microsoft, que estabelece que “para os contratos de licenciamento em volume Enterprise Agreement, Enterprise Agreement Subscription e Select Plus a participação nos certames públicos é feita unicamente pelos LSP (Licensing Solution Providers)”1.').
et_source_paragraph('et_ocs_334_2026',48,'6. REQUISITOS DE OPERAÇÃO E SERVIÇOS TÉCNICOS').
et_source_item('et_ocs_334_2026',48,'6').
et_source_location('et_ocs_334_2026',48,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0048','Anexo I – item 6','6. REQUISITOS DE OPERAÇÃO E SERVIÇOS TÉCNICOS').
clause_of('c334_2026_et_0048','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0048','et_ocs_334_2026',paragraphs([48])).
et_provenance_page('c334_2026_et_0048','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',48,'teams_rooms_equipment_item_I','documented_item','6. REQUISITOS DE OPERAÇÃO E SERVIÇOS TÉCNICOS').
et_source_paragraph('et_ocs_334_2026',49,'6.1. Requisitos de Certificação e Padrões Obrigatórios (Requisitos Legais)').
et_source_item('et_ocs_334_2026',49,'6.1').
et_source_location('et_ocs_334_2026',49,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0049','Anexo I – item 6.1','6.1. Requisitos de Certificação e Padrões Obrigatórios (Requisitos Legais)').
clause_of('c334_2026_et_0049','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0049','et_ocs_334_2026',paragraphs([49])).
et_provenance_page('c334_2026_et_0049','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',49,'teams_rooms_equipment_item_I','documented_item','6.1. Requisitos de Certificação e Padrões Obrigatórios (Requisitos Legais)').
et_source_paragraph('et_ocs_334_2026',50,'6.1.1. Todos os equipamentos e acessórios que operem com frequência de rádio (Wi-Fi, Bluetooth ou sem fio) devem possuir, na data da entrega da proposta, homologação junto à ANATEL com certificado disponível publicamente, conforme a Resolução número 715 de 23 de outubro de 2019.').
et_source_item('et_ocs_334_2026',50,'6.1.1').
et_source_location('et_ocs_334_2026',50,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0050','Anexo I – item 6.1.1','6.1.1. Todos os equipamentos e acessórios que operem com frequência de rádio (Wi-Fi, Bluetooth ou sem fio) devem possuir, na data da entrega da proposta, homologação junto à ANATEL com certificado disponível publicamente, conforme a Resolução número 715 de 23 de outubro de 2019.').
clause_of('c334_2026_et_0050','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0050','et_ocs_334_2026',paragraphs([50])).
et_provenance_page('c334_2026_et_0050','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',50,'teams_rooms_equipment_item_I','documented_item','6.1.1. Todos os equipamentos e acessórios que operem com frequência de rádio (Wi-Fi, Bluetooth ou sem fio) devem possuir, na data da entrega da proposta, homologação junto à ANATEL com certificado disponível publicamente, conforme a Resolução número 715 de 23 de outubro de 2019.').
et_source_paragraph('et_ocs_334_2026',51,'6.1.2. O modelo ofertado deverá estar em linha de produção/comercialização normal do fabricante no Brasil na data de entrega da proposta, sem previsão de encerramento de produção (End-of-Life - EoL ou End-of-Sale - EoS).').
et_source_item('et_ocs_334_2026',51,'6.1.2').
et_source_location('et_ocs_334_2026',51,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0051','Anexo I – item 6.1.2','6.1.2. O modelo ofertado deverá estar em linha de produção/comercialização normal do fabricante no Brasil na data de entrega da proposta, sem previsão de encerramento de produção (End-of-Life - EoL ou End-of-Sale - EoS).').
clause_of('c334_2026_et_0051','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0051','et_ocs_334_2026',paragraphs([51])).
et_provenance_page('c334_2026_et_0051','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',51,'teams_rooms_equipment_item_I','documented_item','6.1.2. O modelo ofertado deverá estar em linha de produção/comercialização normal do fabricante no Brasil na data de entrega da proposta, sem previsão de encerramento de produção (End-of-Life - EoL ou End-of-Sale - EoS).').
et_source_paragraph('et_ocs_334_2026',52,'6.2. Requisitos de Implantação (Requisitos de Implantação e Metodologia de Trabalho)').
et_source_item('et_ocs_334_2026',52,'6.2').
et_source_location('et_ocs_334_2026',52,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0052','Anexo I – item 6.2','6.2. Requisitos de Implantação (Requisitos de Implantação e Metodologia de Trabalho)').
clause_of('c334_2026_et_0052','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0052','et_ocs_334_2026',paragraphs([52])).
et_provenance_page('c334_2026_et_0052','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',52,'teams_rooms_equipment_item_I','documented_item','6.2. Requisitos de Implantação (Requisitos de Implantação e Metodologia de Trabalho)').
et_source_paragraph('et_ocs_334_2026',53,'6.2.1. A aquisição dos kits MTR deverá ser acompanhada pelo respectivo serviço de instalação física (in loco) em cada sala.').
et_source_item('et_ocs_334_2026',53,'6.2.1').
et_source_location('et_ocs_334_2026',53,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0053','Anexo I – item 6.2.1','6.2.1. A aquisição dos kits MTR deverá ser acompanhada pelo respectivo serviço de instalação física (in loco) em cada sala.').
clause_of('c334_2026_et_0053','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0053','et_ocs_334_2026',paragraphs([53])).
et_provenance_page('c334_2026_et_0053','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',53,'teams_rooms_equipment_item_I','documented_item','6.2.1. A aquisição dos kits MTR deverá ser acompanhada pelo respectivo serviço de instalação física (in loco) em cada sala.').
et_source_paragraph('et_ocs_334_2026',54,'6.2.2. O escopo da instalação inclui: a conexão física e organização de todos os equipamentos e itens do sistema, a montagem dos acessórios necessários (suportes, bases) e a limpeza (descarte de caixas e embalagens) da sala referente à atividade executada. A passagem de cabos pelas divisórias, forros e pisos elevados será realizada pelo BNDES.').
et_source_item('et_ocs_334_2026',54,'6.2.2').
et_source_location('et_ocs_334_2026',54,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0054','Anexo I – item 6.2.2','6.2.2. O escopo da instalação inclui: a conexão física e organização de todos os equipamentos e itens do sistema, a montagem dos acessórios necessários (suportes, bases) e a limpeza (descarte de caixas e embalagens) da sala referente à atividade executada. A passagem de cabos pelas divisórias, forros e pisos elevados será realizada pelo BNDES.').
clause_of('c334_2026_et_0054','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0054','et_ocs_334_2026',paragraphs([54])).
et_provenance_page('c334_2026_et_0054','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',54,'teams_rooms_equipment_item_I','documented_item','6.2.2. O escopo da instalação inclui: a conexão física e organização de todos os equipamentos e itens do sistema, a montagem dos acessórios necessários (suportes, bases) e a limpeza (descarte de caixas e embalagens) da sala referente à atividade executada. A passagem de cabos pelas divisórias, forros e pisos elevados será realizada pelo BNDES.').
et_source_paragraph('et_ocs_334_2026',55,'6.2.3. A Contratada para o Item I deverá prestar serviço de consultoria para a configuração do sistema no portal de administração do Microsoft 365, realizando todos os testes de funcionalidade necessários.').
et_source_item('et_ocs_334_2026',55,'6.2.3').
et_source_location('et_ocs_334_2026',55,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0055','Anexo I – item 6.2.3','6.2.3. A Contratada para o Item I deverá prestar serviço de consultoria para a configuração do sistema no portal de administração do Microsoft 365, realizando todos os testes de funcionalidade necessários.').
clause_of('c334_2026_et_0055','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0055','et_ocs_334_2026',paragraphs([55])).
et_provenance_page('c334_2026_et_0055','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',55,'teams_rooms_equipment_item_I','documented_item','6.2.3. A Contratada para o Item I deverá prestar serviço de consultoria para a configuração do sistema no portal de administração do Microsoft 365, realizando todos os testes de funcionalidade necessários.').
et_source_paragraph('et_ocs_334_2026',56,'6.2.4. O sistema será considerado efetivamente instalado apenas quando estiver plenamente disponível para uso e configurado.').
et_source_item('et_ocs_334_2026',56,'6.2.4').
et_source_location('et_ocs_334_2026',56,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0056','Anexo I – item 6.2.4','6.2.4. O sistema será considerado efetivamente instalado apenas quando estiver plenamente disponível para uso e configurado.').
clause_of('c334_2026_et_0056','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0056','et_ocs_334_2026',paragraphs([56])).
et_provenance_page('c334_2026_et_0056','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',56,'teams_rooms_equipment_item_I','documented_item','6.2.4. O sistema será considerado efetivamente instalado apenas quando estiver plenamente disponível para uso e configurado.').
et_source_paragraph('et_ocs_334_2026',57,'6.2.5. O prazo máximo de entrega dos produtos (Item I) e manuais técnicos é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES.').
et_source_item('et_ocs_334_2026',57,'6.2.5').
et_source_location('et_ocs_334_2026',57,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0057','Anexo I – item 6.2.5','6.2.5. O prazo máximo de entrega dos produtos (Item I) e manuais técnicos é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES.').
clause_of('c334_2026_et_0057','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0057','et_ocs_334_2026',paragraphs([57])).
et_provenance_page('c334_2026_et_0057','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',57,'teams_rooms_equipment_item_I','documented_item','6.2.5. O prazo máximo de entrega dos produtos (Item I) e manuais técnicos é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES.').
et_source_paragraph('et_ocs_334_2026',58,'6.2.6. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES.').
et_source_item('et_ocs_334_2026',58,'6.2.6').
et_source_location('et_ocs_334_2026',58,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0058','Anexo I – item 6.2.6','6.2.6. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES.').
clause_of('c334_2026_et_0058','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0058','et_ocs_334_2026',paragraphs([58])).
et_provenance_page('c334_2026_et_0058','et_ocs_334_2026',pages([26])).
et_tender_requirement('et_ocs_334_2026',58,'6.2.6. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES.').
et_source_paragraph('et_ocs_334_2026',59,'6.2.7. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades. https://partner.microsoft.com/pt-br/licensing/parceiros%20lsp Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',59,'6.2.7').
et_source_location('et_ocs_334_2026',59,pages([26])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0059','Anexo I – item 6.2.7','6.2.7. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades. https://partner.microsoft.com/pt-br/licensing/parceiros%20lsp Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0059','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0059','et_ocs_334_2026',paragraphs([59])).
et_provenance_page('c334_2026_et_0059','et_ocs_334_2026',pages([26])).
et_specification('et_ocs_334_2026',59,'teams_rooms_equipment_item_I','documented_item','6.2.7. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades. https://partner.microsoft.com/pt-br/licensing/parceiros%20lsp Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',60,'6.3. Requisitos de Garantia').
et_source_item('et_ocs_334_2026',60,'6.3').
et_source_location('et_ocs_334_2026',60,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0060','Anexo I – item 6.3','6.3. Requisitos de Garantia').
clause_of('c334_2026_et_0060','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0060','et_ocs_334_2026',paragraphs([60])).
et_provenance_page('c334_2026_et_0060','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',60,'teams_rooms_equipment_item_I','documented_item','6.3. Requisitos de Garantia').
et_source_paragraph('et_ocs_334_2026',61,'6.3.1. Todos os equipamentos (hardware e acessórios) e peças deverão possuir garantia on- site com duração mínima de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
et_source_item('et_ocs_334_2026',61,'6.3.1').
et_source_location('et_ocs_334_2026',61,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0061','Anexo I – item 6.3.1','6.3.1. Todos os equipamentos (hardware e acessórios) e peças deverão possuir garantia on- site com duração mínima de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
clause_of('c334_2026_et_0061','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0061','et_ocs_334_2026',paragraphs([61])).
et_provenance_page('c334_2026_et_0061','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',61,'teams_rooms_equipment_item_I','documented_item','6.3.1. Todos os equipamentos (hardware e acessórios) e peças deverão possuir garantia on- site com duração mínima de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
et_source_paragraph('et_ocs_334_2026',62,'6.3.2. O serviço de garantia (RMA - Return Merchandise Authorization) deverá ser prestado no Brasil. Em caso de quebra ou defeito do equipamento, a recuperação deverá ser realizada pela substituição do item por um novo ou equivalente, em perfeito estado de funcionamento.').
et_source_item('et_ocs_334_2026',62,'6.3.2').
et_source_location('et_ocs_334_2026',62,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0062','Anexo I – item 6.3.2','6.3.2. O serviço de garantia (RMA - Return Merchandise Authorization) deverá ser prestado no Brasil. Em caso de quebra ou defeito do equipamento, a recuperação deverá ser realizada pela substituição do item por um novo ou equivalente, em perfeito estado de funcionamento.').
clause_of('c334_2026_et_0062','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0062','et_ocs_334_2026',paragraphs([62])).
et_provenance_page('c334_2026_et_0062','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',62,'teams_rooms_equipment_item_I','documented_item','6.3.2. O serviço de garantia (RMA - Return Merchandise Authorization) deverá ser prestado no Brasil. Em caso de quebra ou defeito do equipamento, a recuperação deverá ser realizada pela substituição do item por um novo ou equivalente, em perfeito estado de funcionamento.').
et_source_paragraph('et_ocs_334_2026',63,'6.3.3. Em caso de quebra, a Contratada para o Item I deverá enviar o equipamento de substituição (RMA) de forma que ele seja entregue no local em até 5 (cinco) dias úteis após o acionamento, e posteriormente deverá retirar o equipamento com defeito. As despesas de frete e seguro são por conta da Contratada.').
et_source_item('et_ocs_334_2026',63,'6.3.3').
et_source_location('et_ocs_334_2026',63,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0063','Anexo I – item 6.3.3','6.3.3. Em caso de quebra, a Contratada para o Item I deverá enviar o equipamento de substituição (RMA) de forma que ele seja entregue no local em até 5 (cinco) dias úteis após o acionamento, e posteriormente deverá retirar o equipamento com defeito. As despesas de frete e seguro são por conta da Contratada.').
clause_of('c334_2026_et_0063','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0063','et_ocs_334_2026',paragraphs([63])).
et_provenance_page('c334_2026_et_0063','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',63,'teams_rooms_equipment_item_I','documented_item','6.3.3. Em caso de quebra, a Contratada para o Item I deverá enviar o equipamento de substituição (RMA) de forma que ele seja entregue no local em até 5 (cinco) dias úteis após o acionamento, e posteriormente deverá retirar o equipamento com defeito. As despesas de frete e seguro são por conta da Contratada.').
et_source_paragraph('et_ocs_334_2026',64,'6.4. Requisitos de Documentação').
et_source_item('et_ocs_334_2026',64,'6.4').
et_source_location('et_ocs_334_2026',64,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0064','Anexo I – item 6.4','6.4. Requisitos de Documentação').
clause_of('c334_2026_et_0064','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0064','et_ocs_334_2026',paragraphs([64])).
et_provenance_page('c334_2026_et_0064','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',64,'teams_rooms_equipment_item_I','documented_item','6.4. Requisitos de Documentação').
et_source_paragraph('et_ocs_334_2026',65,'6.4.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa, contendo todas as informações sobre os produtos com as instruções para instalação, configuração, operação e administração.').
et_source_item('et_ocs_334_2026',65,'6.4.1').
et_source_location('et_ocs_334_2026',65,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0065','Anexo I – item 6.4.1','6.4.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa, contendo todas as informações sobre os produtos com as instruções para instalação, configuração, operação e administração.').
clause_of('c334_2026_et_0065','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0065','et_ocs_334_2026',paragraphs([65])).
et_provenance_page('c334_2026_et_0065','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',65,'teams_rooms_equipment_item_I','documented_item','6.4.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa, contendo todas as informações sobre os produtos com as instruções para instalação, configuração, operação e administração.').
et_source_paragraph('et_ocs_334_2026',66,'6.4.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha contendo informações quanto ao atendimento ponto a ponto de todas as especificações técnicas, incluindo nome do fabricante, marca, modelo, número de referência (Part Number), e links ou páginas do catálogo que comprovem o atendimento.').
et_source_item('et_ocs_334_2026',66,'6.4.2').
et_source_location('et_ocs_334_2026',66,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0066','Anexo I – item 6.4.2','6.4.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha contendo informações quanto ao atendimento ponto a ponto de todas as especificações técnicas, incluindo nome do fabricante, marca, modelo, número de referência (Part Number), e links ou páginas do catálogo que comprovem o atendimento.').
clause_of('c334_2026_et_0066','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0066','et_ocs_334_2026',paragraphs([66])).
et_provenance_page('c334_2026_et_0066','et_ocs_334_2026',pages([27])).
et_tender_requirement('et_ocs_334_2026',66,'6.4.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha contendo informações quanto ao atendimento ponto a ponto de todas as especificações técnicas, incluindo nome do fabricante, marca, modelo, número de referência (Part Number), e links ou páginas do catálogo que comprovem o atendimento.').
et_source_paragraph('et_ocs_334_2026',67,'7. ESPECIFICAÇÕES DOS EQUIPAMENTOS').
et_source_item('et_ocs_334_2026',67,'7').
et_source_location('et_ocs_334_2026',67,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0067','Anexo I – item 7','7. ESPECIFICAÇÕES DOS EQUIPAMENTOS').
clause_of('c334_2026_et_0067','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0067','et_ocs_334_2026',paragraphs([67])).
et_provenance_page('c334_2026_et_0067','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',67,'teams_rooms_equipment_item_I','documented_item','7. ESPECIFICAÇÕES DOS EQUIPAMENTOS').
et_source_paragraph('et_ocs_334_2026',68,'7.1. As especificações a seguir detalham os requisitos técnicos mínimos obrigatórios para os componentes de hardware que compõem cada um dos 85 (oitenta e cinco) Kits de Videoconferência Microsoft Teams Room (MTR).').
et_source_item('et_ocs_334_2026',68,'7.1').
et_source_location('et_ocs_334_2026',68,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0068','Anexo I – item 7.1','7.1. As especificações a seguir detalham os requisitos técnicos mínimos obrigatórios para os componentes de hardware que compõem cada um dos 85 (oitenta e cinco) Kits de Videoconferência Microsoft Teams Room (MTR).').
clause_of('c334_2026_et_0068','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0068','et_ocs_334_2026',paragraphs([68])).
et_provenance_page('c334_2026_et_0068','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',68,'teams_rooms_equipment_item_I','documented_item','7.1. As especificações a seguir detalham os requisitos técnicos mínimos obrigatórios para os componentes de hardware que compõem cada um dos 85 (oitenta e cinco) Kits de Videoconferência Microsoft Teams Room (MTR).').
et_source_paragraph('et_ocs_334_2026',69,'7.2. Requisitos Gerais e de Conformidade da Solução').
et_source_item('et_ocs_334_2026',69,'7.2').
et_source_location('et_ocs_334_2026',69,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0069','Anexo I – item 7.2','7.2. Requisitos Gerais e de Conformidade da Solução').
clause_of('c334_2026_et_0069','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0069','et_ocs_334_2026',paragraphs([69])).
et_provenance_page('c334_2026_et_0069','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',69,'teams_rooms_equipment_item_I','documented_item','7.2. Requisitos Gerais e de Conformidade da Solução').
et_source_paragraph('et_ocs_334_2026',70,'7.2.1. Certificação Mandatória: O conjunto integrado da solução ou a câmera e o conjunto Mini-PC e console de controle deverá(ão) constar na lista oficial de dispositivos certificados pela Microsoft para "Microsoft Teams Rooms on Windows"2. A comprovação da certificação deverá ser apresentada na proposta da licitante.').
et_source_item('et_ocs_334_2026',70,'7.2.1').
et_source_location('et_ocs_334_2026',70,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0070','Anexo I – item 7.2.1','7.2.1. Certificação Mandatória: O conjunto integrado da solução ou a câmera e o conjunto Mini-PC e console de controle deverá(ão) constar na lista oficial de dispositivos certificados pela Microsoft para "Microsoft Teams Rooms on Windows"2. A comprovação da certificação deverá ser apresentada na proposta da licitante.').
clause_of('c334_2026_et_0070','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0070','et_ocs_334_2026',paragraphs([70])).
et_provenance_page('c334_2026_et_0070','et_ocs_334_2026',pages([27])).
et_tender_requirement('et_ocs_334_2026',70,'7.2.1. Certificação Mandatória: O conjunto integrado da solução ou a câmera e o conjunto Mini-PC e console de controle deverá(ão) constar na lista oficial de dispositivos certificados pela Microsoft para "Microsoft Teams Rooms on Windows"2. A comprovação da certificação deverá ser apresentada na proposta da licitante.').
et_source_paragraph('et_ocs_334_2026',71,'7.2.2. Origem e Condição: Todos os equipamentos deverão ser novos, de primeiro uso, não recondicionados e pertencer à linha de produção corrente do fabricante.').
et_source_item('et_ocs_334_2026',71,'7.2.2').
et_source_location('et_ocs_334_2026',71,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0071','Anexo I – item 7.2.2','7.2.2. Origem e Condição: Todos os equipamentos deverão ser novos, de primeiro uso, não recondicionados e pertencer à linha de produção corrente do fabricante.').
clause_of('c334_2026_et_0071','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0071','et_ocs_334_2026',paragraphs([71])).
et_provenance_page('c334_2026_et_0071','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',71,'teams_rooms_equipment_item_I','documented_item','7.2.2. Origem e Condição: Todos os equipamentos deverão ser novos, de primeiro uso, não recondicionados e pertencer à linha de produção corrente do fabricante.').
et_source_paragraph('et_ocs_334_2026',72,'7.2.3. Padrões Elétricos: Todas as fontes de alimentação e cabos de conexão à rede elétrica deverão ser bivolt com seleção automática de tensão (100-240V, 50/60Hz) e seguir o padrão brasileiro de plugues e tomadas (NBR 14136).').
et_source_item('et_ocs_334_2026',72,'7.2.3').
et_source_location('et_ocs_334_2026',72,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0072','Anexo I – item 7.2.3','7.2.3. Padrões Elétricos: Todas as fontes de alimentação e cabos de conexão à rede elétrica deverão ser bivolt com seleção automática de tensão (100-240V, 50/60Hz) e seguir o padrão brasileiro de plugues e tomadas (NBR 14136).').
clause_of('c334_2026_et_0072','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0072','et_ocs_334_2026',paragraphs([72])).
et_provenance_page('c334_2026_et_0072','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',72,'teams_rooms_equipment_item_I','documented_item','7.2.3. Padrões Elétricos: Todas as fontes de alimentação e cabos de conexão à rede elétrica deverão ser bivolt com seleção automática de tensão (100-240V, 50/60Hz) e seguir o padrão brasileiro de plugues e tomadas (NBR 14136).').
et_source_paragraph('et_ocs_334_2026',73,'7.2.4. Homologação ANATEL: Todos os componentes que operem com radiofrequência (ex: Wi-Fi, Bluetooth, controles ou microfones sem fio) deverão possuir a devida homologação junto à Agência Nacional de Telecomunicações (ANATEL). 2 A lista de equipamentos certificados para Microsoft Teams Rooms on Windows pode ser consultada no portal oficial da Microsoft, em: https://learn.microsoft.com/pt-br/microsoftteams/rooms/certified- hardware. Acesso em: 15 de outubro de 2025. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',73,'7.2.4').
et_source_location('et_ocs_334_2026',73,pages([27])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0073','Anexo I – item 7.2.4','7.2.4. Homologação ANATEL: Todos os componentes que operem com radiofrequência (ex: Wi-Fi, Bluetooth, controles ou microfones sem fio) deverão possuir a devida homologação junto à Agência Nacional de Telecomunicações (ANATEL). 2 A lista de equipamentos certificados para Microsoft Teams Rooms on Windows pode ser consultada no portal oficial da Microsoft, em: https://learn.microsoft.com/pt-br/microsoftteams/rooms/certified- hardware. Acesso em: 15 de outubro de 2025. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0073','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0073','et_ocs_334_2026',paragraphs([73])).
et_provenance_page('c334_2026_et_0073','et_ocs_334_2026',pages([27])).
et_specification('et_ocs_334_2026',73,'teams_rooms_equipment_item_I','documented_item','7.2.4. Homologação ANATEL: Todos os componentes que operem com radiofrequência (ex: Wi-Fi, Bluetooth, controles ou microfones sem fio) deverão possuir a devida homologação junto à Agência Nacional de Telecomunicações (ANATEL). 2 A lista de equipamentos certificados para Microsoft Teams Rooms on Windows pode ser consultada no portal oficial da Microsoft, em: https://learn.microsoft.com/pt-br/microsoftteams/rooms/certified- hardware. Acesso em: 15 de outubro de 2025. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',74,'7.2.5. Interoperabilidade: A solução como um todo deverá permitir que a sala de reunião ingresse em videoconferências de outras plataformas de mercado, como Zoom, Google Meet e Webex, garantindo a comunicação com entidades que utilizam soluções de colaboração diversas.').
et_source_item('et_ocs_334_2026',74,'7.2.5').
et_source_location('et_ocs_334_2026',74,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0074','Anexo I – item 7.2.5','7.2.5. Interoperabilidade: A solução como um todo deverá permitir que a sala de reunião ingresse em videoconferências de outras plataformas de mercado, como Zoom, Google Meet e Webex, garantindo a comunicação com entidades que utilizam soluções de colaboração diversas.').
clause_of('c334_2026_et_0074','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0074','et_ocs_334_2026',paragraphs([74])).
et_provenance_page('c334_2026_et_0074','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',74,'teams_rooms_equipment_item_I','documented_item','7.2.5. Interoperabilidade: A solução como um todo deverá permitir que a sala de reunião ingresse em videoconferências de outras plataformas de mercado, como Zoom, Google Meet e Webex, garantindo a comunicação com entidades que utilizam soluções de colaboração diversas.').
et_source_paragraph('et_ocs_334_2026',75,'7.3. Requisitos Funcionais e de Performance por Componente').
et_source_item('et_ocs_334_2026',75,'7.3').
et_source_location('et_ocs_334_2026',75,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0075','Anexo I – item 7.3','7.3. Requisitos Funcionais e de Performance por Componente').
clause_of('c334_2026_et_0075','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0075','et_ocs_334_2026',paragraphs([75])).
et_provenance_page('c334_2026_et_0075','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',75,'teams_rooms_equipment_item_I','documented_item','7.3. Requisitos Funcionais e de Performance por Componente').
et_source_paragraph('et_ocs_334_2026',76,'7.3.1. Unidade de Processamento (Mini-PC)').
et_source_item('et_ocs_334_2026',76,'7.3.1').
et_source_location('et_ocs_334_2026',76,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0076','Anexo I – item 7.3.1','7.3.1. Unidade de Processamento (Mini-PC)').
clause_of('c334_2026_et_0076','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0076','et_ocs_334_2026',paragraphs([76])).
et_provenance_page('c334_2026_et_0076','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',76,'teams_rooms_equipment_item_I','documented_item','7.3.1. Unidade de Processamento (Mini-PC)').
et_source_paragraph('et_ocs_334_2026',77,'7.3.1.1. Desempenho: Deverá possuir capacidade de processamento, memória e armazenamento suficientes para executar, com desempenho fluido e estável, a versão mais recente do aplicativo Microsoft Teams Rooms e todas as suas funcionalidades, incluindo a recepção de vídeo em 4K, o compartilhamento de conteúdo em alta definição (1080p) e a operação simultânea de duas telas.').
et_source_item('et_ocs_334_2026',77,'7.3.1.1').
et_source_location('et_ocs_334_2026',77,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0077','Anexo I – item 7.3.1.1','7.3.1.1. Desempenho: Deverá possuir capacidade de processamento, memória e armazenamento suficientes para executar, com desempenho fluido e estável, a versão mais recente do aplicativo Microsoft Teams Rooms e todas as suas funcionalidades, incluindo a recepção de vídeo em 4K, o compartilhamento de conteúdo em alta definição (1080p) e a operação simultânea de duas telas.').
clause_of('c334_2026_et_0077','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0077','et_ocs_334_2026',paragraphs([77])).
et_provenance_page('c334_2026_et_0077','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',77,'teams_rooms_equipment_item_I','documented_item','7.3.1.1. Desempenho: Deverá possuir capacidade de processamento, memória e armazenamento suficientes para executar, com desempenho fluido e estável, a versão mais recente do aplicativo Microsoft Teams Rooms e todas as suas funcionalidades, incluindo a recepção de vídeo em 4K, o compartilhamento de conteúdo em alta definição (1080p) e a operação simultânea de duas telas.').
et_source_paragraph('et_ocs_334_2026',78,'7.3.1.2. Conectividade: Deverá possuir, no mínimo: • 2 (duas) saídas de vídeo (padrão HDMI ou DisplayPort) com suporte a duplo monitor; • 3 (três) portas USB 3.0 ou superior; • 1 (uma) porta de rede Ethernet RJ-45 (10/100/1000 Mbps); • Conectividade sem fio padrão Wi-Fi 5 (802.11ac) ou superior e Bluetooth.').
et_source_item('et_ocs_334_2026',78,'7.3.1.2').
et_source_location('et_ocs_334_2026',78,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0078','Anexo I – item 7.3.1.2','7.3.1.2. Conectividade: Deverá possuir, no mínimo: • 2 (duas) saídas de vídeo (padrão HDMI ou DisplayPort) com suporte a duplo monitor; • 3 (três) portas USB 3.0 ou superior; • 1 (uma) porta de rede Ethernet RJ-45 (10/100/1000 Mbps); • Conectividade sem fio padrão Wi-Fi 5 (802.11ac) ou superior e Bluetooth.').
clause_of('c334_2026_et_0078','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0078','et_ocs_334_2026',paragraphs([78])).
et_provenance_page('c334_2026_et_0078','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',78,'teams_rooms_equipment_item_I','documented_item','7.3.1.2. Conectividade: Deverá possuir, no mínimo: • 2 (duas) saídas de vídeo (padrão HDMI ou DisplayPort) com suporte a duplo monitor; • 3 (três) portas USB 3.0 ou superior; • 1 (uma) porta de rede Ethernet RJ-45 (10/100/1000 Mbps); • Conectividade sem fio padrão Wi-Fi 5 (802.11ac) ou superior e Bluetooth.').
et_source_paragraph('et_ocs_334_2026',79,'7.3.1.3. Sistema Operacional: Deverá ser fornecido com sistema operacional Windows IoT Enterprise, ou outra edição do Microsoft Windows oficialmente suportada para Microsoft Teams Rooms, devidamente pré-instalada e licenciada pelo fabricante para operação com a aplicação Microsoft Teams Rooms para Windows. A solução deverá permitir integração plena com os serviços de gerenciamento, identidade e segurança do ambiente Microsoft 365, incluindo compatibilidade com as políticas corporativas de administração de dispositivos.').
et_source_item('et_ocs_334_2026',79,'7.3.1.3').
et_source_location('et_ocs_334_2026',79,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0079','Anexo I – item 7.3.1.3','7.3.1.3. Sistema Operacional: Deverá ser fornecido com sistema operacional Windows IoT Enterprise, ou outra edição do Microsoft Windows oficialmente suportada para Microsoft Teams Rooms, devidamente pré-instalada e licenciada pelo fabricante para operação com a aplicação Microsoft Teams Rooms para Windows. A solução deverá permitir integração plena com os serviços de gerenciamento, identidade e segurança do ambiente Microsoft 365, incluindo compatibilidade com as políticas corporativas de administração de dispositivos.').
clause_of('c334_2026_et_0079','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0079','et_ocs_334_2026',paragraphs([79])).
et_provenance_page('c334_2026_et_0079','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',79,'teams_rooms_equipment_item_I','documented_item','7.3.1.3. Sistema Operacional: Deverá ser fornecido com sistema operacional Windows IoT Enterprise, ou outra edição do Microsoft Windows oficialmente suportada para Microsoft Teams Rooms, devidamente pré-instalada e licenciada pelo fabricante para operação com a aplicação Microsoft Teams Rooms para Windows. A solução deverá permitir integração plena com os serviços de gerenciamento, identidade e segurança do ambiente Microsoft 365, incluindo compatibilidade com as políticas corporativas de administração de dispositivos.').
et_source_paragraph('et_ocs_334_2026',80,'7.3.1.4. Segurança Física: Deverá possuir 1 (um) slot para trava de segurança (padrão Kensington ou similar).').
et_source_item('et_ocs_334_2026',80,'7.3.1.4').
et_source_location('et_ocs_334_2026',80,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0080','Anexo I – item 7.3.1.4','7.3.1.4. Segurança Física: Deverá possuir 1 (um) slot para trava de segurança (padrão Kensington ou similar).').
clause_of('c334_2026_et_0080','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0080','et_ocs_334_2026',paragraphs([80])).
et_provenance_page('c334_2026_et_0080','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',80,'teams_rooms_equipment_item_I','documented_item','7.3.1.4. Segurança Física: Deverá possuir 1 (um) slot para trava de segurança (padrão Kensington ou similar).').
et_source_paragraph('et_ocs_334_2026',81,'7.3.2. Câmera').
et_source_item('et_ocs_334_2026',81,'7.3.2').
et_source_location('et_ocs_334_2026',81,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0081','Anexo I – item 7.3.2','7.3.2. Câmera').
clause_of('c334_2026_et_0081','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0081','et_ocs_334_2026',paragraphs([81])).
et_provenance_page('c334_2026_et_0081','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',81,'teams_rooms_equipment_item_I','documented_item','7.3.2. Câmera').
et_source_paragraph('et_ocs_334_2026',82,'7.3.2.1. Configuração de Lentes: Deverá possuir um sistema de câmera dupla (no mínimo).').
et_source_item('et_ocs_334_2026',82,'7.3.2.1').
et_source_location('et_ocs_334_2026',82,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0082','Anexo I – item 7.3.2.1','7.3.2.1. Configuração de Lentes: Deverá possuir um sistema de câmera dupla (no mínimo).').
clause_of('c334_2026_et_0082','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0082','et_ocs_334_2026',paragraphs([82])).
et_provenance_page('c334_2026_et_0082','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',82,'teams_rooms_equipment_item_I','documented_item','7.3.2.1. Configuração de Lentes: Deverá possuir um sistema de câmera dupla (no mínimo).').
et_source_paragraph('et_ocs_334_2026',83,'7.3.2.2. Zoom: Deverá possuir recurso de zoom (ótico ou digital de alta qualidade) de no mínimo 5x (cinco vezes).').
et_source_item('et_ocs_334_2026',83,'7.3.2.2').
et_source_location('et_ocs_334_2026',83,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0083','Anexo I – item 7.3.2.2','7.3.2.2. Zoom: Deverá possuir recurso de zoom (ótico ou digital de alta qualidade) de no mínimo 5x (cinco vezes).').
clause_of('c334_2026_et_0083','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0083','et_ocs_334_2026',paragraphs([83])).
et_provenance_page('c334_2026_et_0083','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',83,'teams_rooms_equipment_item_I','documented_item','7.3.2.2. Zoom: Deverá possuir recurso de zoom (ótico ou digital de alta qualidade) de no mínimo 5x (cinco vezes).').
et_source_paragraph('et_ocs_334_2026',84,'7.3.2.3. Campo de Visão (FOV): Deverá possuir um ângulo de visão (FOV) de no mínimo 120° (diagonal).').
et_source_item('et_ocs_334_2026',84,'7.3.2.3').
et_source_location('et_ocs_334_2026',84,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0084','Anexo I – item 7.3.2.3','7.3.2.3. Campo de Visão (FOV): Deverá possuir um ângulo de visão (FOV) de no mínimo 120° (diagonal).').
clause_of('c334_2026_et_0084','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0084','et_ocs_334_2026',paragraphs([84])).
et_provenance_page('c334_2026_et_0084','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',84,'teams_rooms_equipment_item_I','documented_item','7.3.2.3. Campo de Visão (FOV): Deverá possuir um ângulo de visão (FOV) de no mínimo 120° (diagonal).').
et_source_paragraph('et_ocs_334_2026',85,'7.3.2.4. Qualidade de Imagem: Deverá possuir sensor de imagem capaz de capturar vídeo com resolução nativa mínima de 1080p (Full HD) a 30 (trinta) quadros por segundo.').
et_source_item('et_ocs_334_2026',85,'7.3.2.4').
et_source_location('et_ocs_334_2026',85,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0085','Anexo I – item 7.3.2.4','7.3.2.4. Qualidade de Imagem: Deverá possuir sensor de imagem capaz de capturar vídeo com resolução nativa mínima de 1080p (Full HD) a 30 (trinta) quadros por segundo.').
clause_of('c334_2026_et_0085','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0085','et_ocs_334_2026',paragraphs([85])).
et_provenance_page('c334_2026_et_0085','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',85,'teams_rooms_equipment_item_I','documented_item','7.3.2.4. Qualidade de Imagem: Deverá possuir sensor de imagem capaz de capturar vídeo com resolução nativa mínima de 1080p (Full HD) a 30 (trinta) quadros por segundo.').
et_source_paragraph('et_ocs_334_2026',86,'7.3.2.5. Inteligência de Vídeo: Deverá possuir, de forma nativa e integrada, as seguintes funcionalidades baseadas em inteligência artificial:').
et_source_item('et_ocs_334_2026',86,'7.3.2.5').
et_source_location('et_ocs_334_2026',86,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0086','Anexo I – item 7.3.2.5','7.3.2.5. Inteligência de Vídeo: Deverá possuir, de forma nativa e integrada, as seguintes funcionalidades baseadas em inteligência artificial:').
clause_of('c334_2026_et_0086','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0086','et_ocs_334_2026',paragraphs([86])).
et_provenance_page('c334_2026_et_0086','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',86,'teams_rooms_equipment_item_I','documented_item','7.3.2.5. Inteligência de Vídeo: Deverá possuir, de forma nativa e integrada, as seguintes funcionalidades baseadas em inteligência artificial:').
et_source_paragraph('et_ocs_334_2026',87,'7.3.2.5.1. Enquadramento Automático de Grupo: Capacidade de detectar todos os participantes na sala e ajustar automaticamente o enquadramento para que todos fiquem visíveis.').
et_source_item('et_ocs_334_2026',87,'7.3.2.5.1').
et_source_location('et_ocs_334_2026',87,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0087','Anexo I – item 7.3.2.5.1','7.3.2.5.1. Enquadramento Automático de Grupo: Capacidade de detectar todos os participantes na sala e ajustar automaticamente o enquadramento para que todos fiquem visíveis.').
clause_of('c334_2026_et_0087','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0087','et_ocs_334_2026',paragraphs([87])).
et_provenance_page('c334_2026_et_0087','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',87,'teams_rooms_equipment_item_I','documented_item','7.3.2.5.1. Enquadramento Automático de Grupo: Capacidade de detectar todos os participantes na sala e ajustar automaticamente o enquadramento para que todos fiquem visíveis.').
et_source_paragraph('et_ocs_334_2026',88,'7.3.2.5.2. Identificação Individual (Multi-Stream): Capacidade de identificar individualmente múltiplos participantes na sala e enviá-los em feeds de vídeo separados (dividindo a tela) para os participantes remotos, proporcionando uma experiência de galeria imersiva.').
et_source_item('et_ocs_334_2026',88,'7.3.2.5.2').
et_source_location('et_ocs_334_2026',88,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0088','Anexo I – item 7.3.2.5.2','7.3.2.5.2. Identificação Individual (Multi-Stream): Capacidade de identificar individualmente múltiplos participantes na sala e enviá-los em feeds de vídeo separados (dividindo a tela) para os participantes remotos, proporcionando uma experiência de galeria imersiva.').
clause_of('c334_2026_et_0088','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0088','et_ocs_334_2026',paragraphs([88])).
et_provenance_page('c334_2026_et_0088','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',88,'teams_rooms_equipment_item_I','documented_item','7.3.2.5.2. Identificação Individual (Multi-Stream): Capacidade de identificar individualmente múltiplos participantes na sala e enviá-los em feeds de vídeo separados (dividindo a tela) para os participantes remotos, proporcionando uma experiência de galeria imersiva.').
et_source_paragraph('et_ocs_334_2026',89,'7.3.2.5.3. Rastreamento de Orador (Speaker Tracking): Capacidade de identificar o participante que está falando e realizar um movimento suave de câmera para destacá-lo. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',89,'7.3.2.5.3').
et_source_location('et_ocs_334_2026',89,pages([28])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0089','Anexo I – item 7.3.2.5.3','7.3.2.5.3. Rastreamento de Orador (Speaker Tracking): Capacidade de identificar o participante que está falando e realizar um movimento suave de câmera para destacá-lo. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0089','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0089','et_ocs_334_2026',paragraphs([89])).
et_provenance_page('c334_2026_et_0089','et_ocs_334_2026',pages([28])).
et_specification('et_ocs_334_2026',89,'teams_rooms_equipment_item_I','documented_item','7.3.2.5.3. Rastreamento de Orador (Speaker Tracking): Capacidade de identificar o participante que está falando e realizar um movimento suave de câmera para destacá-lo. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',90,'7.3.3. Sistema de Áudio (Microfones e Alto-Falantes)').
et_source_item('et_ocs_334_2026',90,'7.3.3').
et_source_location('et_ocs_334_2026',90,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0090','Anexo I – item 7.3.3','7.3.3. Sistema de Áudio (Microfones e Alto-Falantes)').
clause_of('c334_2026_et_0090','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0090','et_ocs_334_2026',paragraphs([90])).
et_provenance_page('c334_2026_et_0090','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',90,'teams_rooms_equipment_item_I','documented_item','7.3.3. Sistema de Áudio (Microfones e Alto-Falantes)').
et_source_paragraph('et_ocs_334_2026',91,'7.3.3.1. Qualidade de Áudio: Deverá possuir tecnologias integradas de processamento de áudio para cancelamento de eco acústico e supressão de ruídos de fundo (como digitação, ar-condicionado, etc.).').
et_source_item('et_ocs_334_2026',91,'7.3.3.1').
et_source_location('et_ocs_334_2026',91,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0091','Anexo I – item 7.3.3.1','7.3.3.1. Qualidade de Áudio: Deverá possuir tecnologias integradas de processamento de áudio para cancelamento de eco acústico e supressão de ruídos de fundo (como digitação, ar-condicionado, etc.).').
clause_of('c334_2026_et_0091','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0091','et_ocs_334_2026',paragraphs([91])).
et_provenance_page('c334_2026_et_0091','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',91,'teams_rooms_equipment_item_I','documented_item','7.3.3.1. Qualidade de Áudio: Deverá possuir tecnologias integradas de processamento de áudio para cancelamento de eco acústico e supressão de ruídos de fundo (como digitação, ar-condicionado, etc.).').
et_source_paragraph('et_ocs_334_2026',92,'7.3.3.2. Performance de Reprodução: O(s) alto-falante(s) deverá(ão) ser capaz(es) de reproduzir o áudio dos participantes remotos com clareza e volume suficiente para toda a sala com alcance mínimo de 6 (seis) metros sem distorções.').
et_source_item('et_ocs_334_2026',92,'7.3.3.2').
et_source_location('et_ocs_334_2026',92,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0092','Anexo I – item 7.3.3.2','7.3.3.2. Performance de Reprodução: O(s) alto-falante(s) deverá(ão) ser capaz(es) de reproduzir o áudio dos participantes remotos com clareza e volume suficiente para toda a sala com alcance mínimo de 6 (seis) metros sem distorções.').
clause_of('c334_2026_et_0092','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0092','et_ocs_334_2026',paragraphs([92])).
et_provenance_page('c334_2026_et_0092','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',92,'teams_rooms_equipment_item_I','documented_item','7.3.3.2. Performance de Reprodução: O(s) alto-falante(s) deverá(ão) ser capaz(es) de reproduzir o áudio dos participantes remotos com clareza e volume suficiente para toda a sala com alcance mínimo de 6 (seis) metros sem distorções.').
et_source_paragraph('et_ocs_334_2026',93,'7.3.3.3. Performance de Captação: O conjunto de microfones (integrado ou com módulos de expansão) deverá garantir a captação de voz clara com alcance efetivo de no mínimo 6 (seis) metros.').
et_source_item('et_ocs_334_2026',93,'7.3.3.3').
et_source_location('et_ocs_334_2026',93,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0093','Anexo I – item 7.3.3.3','7.3.3.3. Performance de Captação: O conjunto de microfones (integrado ou com módulos de expansão) deverá garantir a captação de voz clara com alcance efetivo de no mínimo 6 (seis) metros.').
clause_of('c334_2026_et_0093','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0093','et_ocs_334_2026',paragraphs([93])).
et_provenance_page('c334_2026_et_0093','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',93,'teams_rooms_equipment_item_I','documented_item','7.3.3.3. Performance de Captação: O conjunto de microfones (integrado ou com módulos de expansão) deverá garantir a captação de voz clara com alcance efetivo de no mínimo 6 (seis) metros.').
et_source_paragraph('et_ocs_334_2026',94,'7.3.4. Microfones de Expansão').
et_source_item('et_ocs_334_2026',94,'7.3.4').
et_source_location('et_ocs_334_2026',94,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0094','Anexo I – item 7.3.4','7.3.4. Microfones de Expansão').
clause_of('c334_2026_et_0094','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0094','et_ocs_334_2026',paragraphs([94])).
et_provenance_page('c334_2026_et_0094','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',94,'teams_rooms_equipment_item_I','documented_item','7.3.4. Microfones de Expansão').
et_source_paragraph('et_ocs_334_2026',95,'7.3.4.1. Deverão ser fornecidos o total de 32 (trinta e dois) microfones de expansão para garantir a cobertura total do ambiente de salas maiores.').
et_source_item('et_ocs_334_2026',95,'7.3.4.1').
et_source_location('et_ocs_334_2026',95,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0095','Anexo I – item 7.3.4.1','7.3.4.1. Deverão ser fornecidos o total de 32 (trinta e dois) microfones de expansão para garantir a cobertura total do ambiente de salas maiores.').
clause_of('c334_2026_et_0095','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0095','et_ocs_334_2026',paragraphs([95])).
et_provenance_page('c334_2026_et_0095','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',95,'teams_rooms_equipment_item_I','documented_item','7.3.4.1. Deverão ser fornecidos o total de 32 (trinta e dois) microfones de expansão para garantir a cobertura total do ambiente de salas maiores.').
et_source_paragraph('et_ocs_334_2026',96,'7.3.4.2. Compatibilidade: Deverá ser original, do mesmo fabricante e compatível com o Kit MTR ofertado, funcionando de forma integrada (Plug-and-Play).').
et_source_item('et_ocs_334_2026',96,'7.3.4.2').
et_source_location('et_ocs_334_2026',96,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0096','Anexo I – item 7.3.4.2','7.3.4.2. Compatibilidade: Deverá ser original, do mesmo fabricante e compatível com o Kit MTR ofertado, funcionando de forma integrada (Plug-and-Play).').
clause_of('c334_2026_et_0096','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0096','et_ocs_334_2026',paragraphs([96])).
et_provenance_page('c334_2026_et_0096','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',96,'teams_rooms_equipment_item_I','documented_item','7.3.4.2. Compatibilidade: Deverá ser original, do mesmo fabricante e compatível com o Kit MTR ofertado, funcionando de forma integrada (Plug-and-Play).').
et_source_paragraph('et_ocs_334_2026',97,'7.3.4.3. Alcance: Deverá possuir captação de voz em 360 (trezentos e sessenta) graus com alcance de, no mínimo, 4 (quatro) metros adicionais por unidade.').
et_source_item('et_ocs_334_2026',97,'7.3.4.3').
et_source_location('et_ocs_334_2026',97,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0097','Anexo I – item 7.3.4.3','7.3.4.3. Alcance: Deverá possuir captação de voz em 360 (trezentos e sessenta) graus com alcance de, no mínimo, 4 (quatro) metros adicionais por unidade.').
clause_of('c334_2026_et_0097','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0097','et_ocs_334_2026',paragraphs([97])).
et_provenance_page('c334_2026_et_0097','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',97,'teams_rooms_equipment_item_I','documented_item','7.3.4.3. Alcance: Deverá possuir captação de voz em 360 (trezentos e sessenta) graus com alcance de, no mínimo, 4 (quatro) metros adicionais por unidade.').
et_source_paragraph('et_ocs_334_2026',98,'7.3.4.4. Funcionalidade: Deverá possuir botão de "Mute" físico integrado, com indicação visual de status (LED).').
et_source_item('et_ocs_334_2026',98,'7.3.4.4').
et_source_location('et_ocs_334_2026',98,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0098','Anexo I – item 7.3.4.4','7.3.4.4. Funcionalidade: Deverá possuir botão de "Mute" físico integrado, com indicação visual de status (LED).').
clause_of('c334_2026_et_0098','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0098','et_ocs_334_2026',paragraphs([98])).
et_provenance_page('c334_2026_et_0098','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',98,'teams_rooms_equipment_item_I','documented_item','7.3.4.4. Funcionalidade: Deverá possuir botão de "Mute" físico integrado, com indicação visual de status (LED).').
et_source_paragraph('et_ocs_334_2026',99,'7.3.4.5. Conectividade: A conexão deverá ser via cabo (padrão RJ-45, USB ou proprietário), com comprimento suficiente para o posicionamento adequado na mesa e conectores firmes que evitem desconexões acidentais.').
et_source_item('et_ocs_334_2026',99,'7.3.4.5').
et_source_location('et_ocs_334_2026',99,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0099','Anexo I – item 7.3.4.5','7.3.4.5. Conectividade: A conexão deverá ser via cabo (padrão RJ-45, USB ou proprietário), com comprimento suficiente para o posicionamento adequado na mesa e conectores firmes que evitem desconexões acidentais.').
clause_of('c334_2026_et_0099','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0099','et_ocs_334_2026',paragraphs([99])).
et_provenance_page('c334_2026_et_0099','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',99,'teams_rooms_equipment_item_I','documented_item','7.3.4.5. Conectividade: A conexão deverá ser via cabo (padrão RJ-45, USB ou proprietário), com comprimento suficiente para o posicionamento adequado na mesa e conectores firmes que evitem desconexões acidentais.').
et_source_paragraph('et_ocs_334_2026',100,'7.3.5. Console de Controle').
et_source_item('et_ocs_334_2026',100,'7.3.5').
et_source_location('et_ocs_334_2026',100,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0100','Anexo I – item 7.3.5','7.3.5. Console de Controle').
clause_of('c334_2026_et_0100','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0100','et_ocs_334_2026',paragraphs([100])).
et_provenance_page('c334_2026_et_0100','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',100,'teams_rooms_equipment_item_I','documented_item','7.3.5. Console de Controle').
et_source_paragraph('et_ocs_334_2026',101,'7.3.5.1. Características Físicas: Deverá possuir tela sensível ao toque com tecnologia capacitiva, com tamanho de tela mínimo de 8 (oito) polegadas e resolução suficiente para uma interface nítida e de fácil leitura.').
et_source_item('et_ocs_334_2026',101,'7.3.5.1').
et_source_location('et_ocs_334_2026',101,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0101','Anexo I – item 7.3.5.1','7.3.5.1. Características Físicas: Deverá possuir tela sensível ao toque com tecnologia capacitiva, com tamanho de tela mínimo de 8 (oito) polegadas e resolução suficiente para uma interface nítida e de fácil leitura.').
clause_of('c334_2026_et_0101','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0101','et_ocs_334_2026',paragraphs([101])).
et_provenance_page('c334_2026_et_0101','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',101,'teams_rooms_equipment_item_I','documented_item','7.3.5.1. Características Físicas: Deverá possuir tela sensível ao toque com tecnologia capacitiva, com tamanho de tela mínimo de 8 (oito) polegadas e resolução suficiente para uma interface nítida e de fácil leitura.').
et_source_paragraph('et_ocs_334_2026',102,'7.3.5.2. Funcionalidade: Deverá servir como o centro de controle da sala, permitindo iniciar reuniões agendadas com um único toque, realizar chamadas, ajustar volume, silenciar microfones, controlar as funções da câmera, compartilhar e gerenciar o compartilhamento de conteúdo.').
et_source_item('et_ocs_334_2026',102,'7.3.5.2').
et_source_location('et_ocs_334_2026',102,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0102','Anexo I – item 7.3.5.2','7.3.5.2. Funcionalidade: Deverá servir como o centro de controle da sala, permitindo iniciar reuniões agendadas com um único toque, realizar chamadas, ajustar volume, silenciar microfones, controlar as funções da câmera, compartilhar e gerenciar o compartilhamento de conteúdo.').
clause_of('c334_2026_et_0102','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0102','et_ocs_334_2026',paragraphs([102])).
et_provenance_page('c334_2026_et_0102','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',102,'teams_rooms_equipment_item_I','documented_item','7.3.5.2. Funcionalidade: Deverá servir como o centro de controle da sala, permitindo iniciar reuniões agendadas com um único toque, realizar chamadas, ajustar volume, silenciar microfones, controlar as funções da câmera, compartilhar e gerenciar o compartilhamento de conteúdo.').
et_source_paragraph('et_ocs_334_2026',103,'7.3.5.3. Os cabos necessários para o compartilhamento de conteúdo deverão ser entregues com conexão USB-C ou HDMI.').
et_source_item('et_ocs_334_2026',103,'7.3.5.3').
et_source_location('et_ocs_334_2026',103,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0103','Anexo I – item 7.3.5.3','7.3.5.3. Os cabos necessários para o compartilhamento de conteúdo deverão ser entregues com conexão USB-C ou HDMI.').
clause_of('c334_2026_et_0103','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0103','et_ocs_334_2026',paragraphs([103])).
et_provenance_page('c334_2026_et_0103','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',103,'teams_rooms_equipment_item_I','documented_item','7.3.5.3. Os cabos necessários para o compartilhamento de conteúdo deverão ser entregues com conexão USB-C ou HDMI.').
et_source_paragraph('et_ocs_334_2026',104,'7.4. Software de Gerenciamento do Fabricante').
et_source_item('et_ocs_334_2026',104,'7.4').
et_source_location('et_ocs_334_2026',104,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0104','Anexo I – item 7.4','7.4. Software de Gerenciamento do Fabricante').
clause_of('c334_2026_et_0104','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0104','et_ocs_334_2026',paragraphs([104])).
et_provenance_page('c334_2026_et_0104','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',104,'teams_rooms_equipment_item_I','documented_item','7.4. Software de Gerenciamento do Fabricante').
et_source_paragraph('et_ocs_334_2026',105,'7.4.1. A solução deverá incluir acesso a um software (portal de nuvem) do próprio fabricante do hardware, que permita à equipe de TI do BNDES realizar o gerenciamento centralizado, monitoramento de status, diagnóstico remoto e atualização de firmware de todos os kits MTR.').
et_source_item('et_ocs_334_2026',105,'7.4.1').
et_source_location('et_ocs_334_2026',105,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0105','Anexo I – item 7.4.1','7.4.1. A solução deverá incluir acesso a um software (portal de nuvem) do próprio fabricante do hardware, que permita à equipe de TI do BNDES realizar o gerenciamento centralizado, monitoramento de status, diagnóstico remoto e atualização de firmware de todos os kits MTR.').
clause_of('c334_2026_et_0105','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0105','et_ocs_334_2026',paragraphs([105])).
et_provenance_page('c334_2026_et_0105','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',105,'teams_rooms_equipment_item_I','documented_item','7.4.1. A solução deverá incluir acesso a um software (portal de nuvem) do próprio fabricante do hardware, que permita à equipe de TI do BNDES realizar o gerenciamento centralizado, monitoramento de status, diagnóstico remoto e atualização de firmware de todos os kits MTR.').
et_source_paragraph('et_ocs_334_2026',106,'7.4.2. Caso este software exija licenciamento adicional, ele deverá estar incluído e válido pelo mesmo prazo de garantia dos equipamentos, 60 (sessenta) meses. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',106,'7.4.2').
et_source_location('et_ocs_334_2026',106,pages([29])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0106','Anexo I – item 7.4.2','7.4.2. Caso este software exija licenciamento adicional, ele deverá estar incluído e válido pelo mesmo prazo de garantia dos equipamentos, 60 (sessenta) meses. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0106','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0106','et_ocs_334_2026',paragraphs([106])).
et_provenance_page('c334_2026_et_0106','et_ocs_334_2026',pages([29])).
et_specification('et_ocs_334_2026',106,'teams_rooms_equipment_item_I','documented_item','7.4.2. Caso este software exija licenciamento adicional, ele deverá estar incluído e válido pelo mesmo prazo de garantia dos equipamentos, 60 (sessenta) meses. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',107,'8. ESPECIFICAÇÕES DOS SERVIÇOS ASSOCIADOS').
et_source_item('et_ocs_334_2026',107,'8').
et_source_location('et_ocs_334_2026',107,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0107','Anexo I – item 8','8. ESPECIFICAÇÕES DOS SERVIÇOS ASSOCIADOS').
clause_of('c334_2026_et_0107','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0107','et_ocs_334_2026',paragraphs([107])).
et_provenance_page('c334_2026_et_0107','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',107,'teams_rooms_equipment_item_I','documented_item','8. ESPECIFICAÇÕES DOS SERVIÇOS ASSOCIADOS').
et_source_paragraph('et_ocs_334_2026',108,'8.1. Serviços de Instalação e Configuração:').
et_source_item('et_ocs_334_2026',108,'8.1').
et_source_location('et_ocs_334_2026',108,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0108','Anexo I – item 8.1','8.1. Serviços de Instalação e Configuração:').
clause_of('c334_2026_et_0108','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0108','et_ocs_334_2026',paragraphs([108])).
et_provenance_page('c334_2026_et_0108','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',108,'teams_rooms_equipment_item_I','documented_item','8.1. Serviços de Instalação e Configuração:').
et_source_paragraph('et_ocs_334_2026',109,'8.1.1. A Contratada para o Item I será responsável pela instalação física (in loco) dos kits MTR, incluindo conexão, montagem de acessórios e organização dos cabos.').
et_source_item('et_ocs_334_2026',109,'8.1.1').
et_source_location('et_ocs_334_2026',109,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0109','Anexo I – item 8.1.1','8.1.1. A Contratada para o Item I será responsável pela instalação física (in loco) dos kits MTR, incluindo conexão, montagem de acessórios e organização dos cabos.').
clause_of('c334_2026_et_0109','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0109','et_ocs_334_2026',paragraphs([109])).
et_provenance_page('c334_2026_et_0109','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',109,'teams_rooms_equipment_item_I','documented_item','8.1.1. A Contratada para o Item I será responsável pela instalação física (in loco) dos kits MTR, incluindo conexão, montagem de acessórios e organização dos cabos.').
et_source_paragraph('et_ocs_334_2026',110,'8.1.2. A Contratada para o Item II deverá prestar consultoria para a configuração das licenças no tenant do BNDES.').
et_source_item('et_ocs_334_2026',110,'8.1.2').
et_source_location('et_ocs_334_2026',110,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0110','Anexo I – item 8.1.2','8.1.2. A Contratada para o Item II deverá prestar consultoria para a configuração das licenças no tenant do BNDES.').
clause_of('c334_2026_et_0110','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0110','et_ocs_334_2026',paragraphs([110])).
et_provenance_page('c334_2026_et_0110','et_ocs_334_2026',pages([30])).
et_tender_requirement('et_ocs_334_2026',110,'8.1.2. A Contratada para o Item II deverá prestar consultoria para a configuração das licenças no tenant do BNDES.').
et_source_paragraph('et_ocs_334_2026',111,'8.1.3. Os equipamentos destinados a reserva técnica, estimado em oito equipamentos, não precisarão ser instalados no prazo máximo de 45 (quarenta e cinco) dias, assim como as respectivas licenças serão solicitadas quando houver efetiva utilização dos equipamentos.').
et_source_item('et_ocs_334_2026',111,'8.1.3').
et_source_location('et_ocs_334_2026',111,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0111','Anexo I – item 8.1.3','8.1.3. Os equipamentos destinados a reserva técnica, estimado em oito equipamentos, não precisarão ser instalados no prazo máximo de 45 (quarenta e cinco) dias, assim como as respectivas licenças serão solicitadas quando houver efetiva utilização dos equipamentos.').
clause_of('c334_2026_et_0111','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0111','et_ocs_334_2026',paragraphs([111])).
et_provenance_page('c334_2026_et_0111','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',111,'teams_rooms_equipment_item_I','documented_item','8.1.3. Os equipamentos destinados a reserva técnica, estimado em oito equipamentos, não precisarão ser instalados no prazo máximo de 45 (quarenta e cinco) dias, assim como as respectivas licenças serão solicitadas quando houver efetiva utilização dos equipamentos.').
et_source_paragraph('et_ocs_334_2026',112,'8.1.4. Responsabilidade por Danos: A Contratada para o item I será responsável por reparar, às suas expensas, quaisquer danos causados ao ambiente (forro, paredes, mobiliário) durante a instalação, restaurando as condições originais.').
et_source_item('et_ocs_334_2026',112,'8.1.4').
et_source_location('et_ocs_334_2026',112,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0112','Anexo I – item 8.1.4','8.1.4. Responsabilidade por Danos: A Contratada para o item I será responsável por reparar, às suas expensas, quaisquer danos causados ao ambiente (forro, paredes, mobiliário) durante a instalação, restaurando as condições originais.').
clause_of('c334_2026_et_0112','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0112','et_ocs_334_2026',paragraphs([112])).
et_provenance_page('c334_2026_et_0112','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',112,'teams_rooms_equipment_item_I','documented_item','8.1.4. Responsabilidade por Danos: A Contratada para o item I será responsável por reparar, às suas expensas, quaisquer danos causados ao ambiente (forro, paredes, mobiliário) durante a instalação, restaurando as condições originais.').
et_source_paragraph('et_ocs_334_2026',113,'8.1.5. A passagem dos cabos necessários para a conexão entre os componentes da solução pelas divisórias, forros e piso elevado das salas de reunião será realizada pelo BNDES.').
et_source_item('et_ocs_334_2026',113,'8.1.5').
et_source_location('et_ocs_334_2026',113,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0113','Anexo I – item 8.1.5','8.1.5. A passagem dos cabos necessários para a conexão entre os componentes da solução pelas divisórias, forros e piso elevado das salas de reunião será realizada pelo BNDES.').
clause_of('c334_2026_et_0113','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0113','et_ocs_334_2026',paragraphs([113])).
et_provenance_page('c334_2026_et_0113','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',113,'teams_rooms_equipment_item_I','documented_item','8.1.5. A passagem dos cabos necessários para a conexão entre os componentes da solução pelas divisórias, forros e piso elevado das salas de reunião será realizada pelo BNDES.').
et_source_paragraph('et_ocs_334_2026',114,'8.1.6. Plano de Retorno (Rollback): A Contratada deverá apresentar um plano de retorno que garanta o restabelecimento dos serviços da sala em caso de falha crítica durante a instalação.').
et_source_item('et_ocs_334_2026',114,'8.1.6').
et_source_location('et_ocs_334_2026',114,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0114','Anexo I – item 8.1.6','8.1.6. Plano de Retorno (Rollback): A Contratada deverá apresentar um plano de retorno que garanta o restabelecimento dos serviços da sala em caso de falha crítica durante a instalação.').
clause_of('c334_2026_et_0114','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0114','et_ocs_334_2026',paragraphs([114])).
et_provenance_page('c334_2026_et_0114','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',114,'teams_rooms_equipment_item_I','documented_item','8.1.6. Plano de Retorno (Rollback): A Contratada deverá apresentar um plano de retorno que garanta o restabelecimento dos serviços da sala em caso de falha crítica durante a instalação.').
et_source_paragraph('et_ocs_334_2026',115,'8.2. Documentação:').
et_source_item('et_ocs_334_2026',115,'8.2').
et_source_location('et_ocs_334_2026',115,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0115','Anexo I – item 8.2','8.2. Documentação:').
clause_of('c334_2026_et_0115','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0115','et_ocs_334_2026',paragraphs([115])).
et_provenance_page('c334_2026_et_0115','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',115,'teams_rooms_equipment_item_I','documented_item','8.2. Documentação:').
et_source_paragraph('et_ocs_334_2026',116,'8.2.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa.').
et_source_item('et_ocs_334_2026',116,'8.2.1').
et_source_location('et_ocs_334_2026',116,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0116','Anexo I – item 8.2.1','8.2.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa.').
clause_of('c334_2026_et_0116','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0116','et_ocs_334_2026',paragraphs([116])).
et_provenance_page('c334_2026_et_0116','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',116,'teams_rooms_equipment_item_I','documented_item','8.2.1. Deverão ser fornecidos manuais técnicos do usuário e de referência em língua portuguesa ou inglesa.').
et_source_paragraph('et_ocs_334_2026',117,'8.2.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha de atendimento ponto a ponto das especificações ("de-para"), incluindo fabricante, modelo e Part Number.').
et_source_item('et_ocs_334_2026',117,'8.2.2').
et_source_location('et_ocs_334_2026',117,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0117','Anexo I – item 8.2.2','8.2.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha de atendimento ponto a ponto das especificações ("de-para"), incluindo fabricante, modelo e Part Number.').
clause_of('c334_2026_et_0117','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0117','et_ocs_334_2026',paragraphs([117])).
et_provenance_page('c334_2026_et_0117','et_ocs_334_2026',pages([30])).
et_tender_requirement('et_ocs_334_2026',117,'8.2.2. A licitante vencedora deverá fornecer, junto com a proposta final, planilha de atendimento ponto a ponto das especificações ("de-para"), incluindo fabricante, modelo e Part Number.').
et_source_paragraph('et_ocs_334_2026',118,'8.2.3. Ao final da implantação, a Contratada para o Item I deverá entregar um "Relatório Final de Instalação (As-Built)", contendo, para cada sala: lista de equipamentos instalados, números de série e diagrama simplificado de conexões.').
et_source_item('et_ocs_334_2026',118,'8.2.3').
et_source_location('et_ocs_334_2026',118,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0118','Anexo I – item 8.2.3','8.2.3. Ao final da implantação, a Contratada para o Item I deverá entregar um "Relatório Final de Instalação (As-Built)", contendo, para cada sala: lista de equipamentos instalados, números de série e diagrama simplificado de conexões.').
clause_of('c334_2026_et_0118','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0118','et_ocs_334_2026',paragraphs([118])).
et_provenance_page('c334_2026_et_0118','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',118,'teams_rooms_equipment_item_I','documented_item','8.2.3. Ao final da implantação, a Contratada para o Item I deverá entregar um "Relatório Final de Instalação (As-Built)", contendo, para cada sala: lista de equipamentos instalados, números de série e diagrama simplificado de conexões.').
et_source_paragraph('et_ocs_334_2026',119,'9. TREINAMENTO').
et_source_item('et_ocs_334_2026',119,'9').
et_source_location('et_ocs_334_2026',119,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0119','Anexo I – item 9','9. TREINAMENTO').
clause_of('c334_2026_et_0119','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0119','et_ocs_334_2026',paragraphs([119])).
et_provenance_page('c334_2026_et_0119','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',119,'teams_rooms_equipment_item_I','documented_item','9. TREINAMENTO').
et_source_paragraph('et_ocs_334_2026',120,'9.1. A Contratada para o Item I deverá ministrar, remotamente, treinamentos distintos para a equipe técnica do BNDES (Administradores) e para os usuários finais, conforme o escopo detalhado abaixo.').
et_source_item('et_ocs_334_2026',120,'9.1').
et_source_location('et_ocs_334_2026',120,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0120','Anexo I – item 9.1','9.1. A Contratada para o Item I deverá ministrar, remotamente, treinamentos distintos para a equipe técnica do BNDES (Administradores) e para os usuários finais, conforme o escopo detalhado abaixo.').
clause_of('c334_2026_et_0120','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0120','et_ocs_334_2026',paragraphs([120])).
et_provenance_page('c334_2026_et_0120','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',120,'teams_rooms_equipment_item_I','documented_item','9.1. A Contratada para o Item I deverá ministrar, remotamente, treinamentos distintos para a equipe técnica do BNDES (Administradores) e para os usuários finais, conforme o escopo detalhado abaixo.').
et_source_paragraph('et_ocs_334_2026',121,'9.2. Treinamento de Administração da Solução (Público: Equipe de TI)').
et_source_item('et_ocs_334_2026',121,'9.2').
et_source_location('et_ocs_334_2026',121,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0121','Anexo I – item 9.2','9.2. Treinamento de Administração da Solução (Público: Equipe de TI)').
clause_of('c334_2026_et_0121','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0121','et_ocs_334_2026',paragraphs([121])).
et_provenance_page('c334_2026_et_0121','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',121,'teams_rooms_equipment_item_I','documented_item','9.2. Treinamento de Administração da Solução (Público: Equipe de TI)').
et_source_paragraph('et_ocs_334_2026',122,'9.2.1. Deverá ser ministrada 1 (uma) turma de treinamento técnico para a equipe indicada pelo BNDES, com carga horária mínima de 8 (oito) horas, para até 5 (cinco) profissionais.').
et_source_item('et_ocs_334_2026',122,'9.2.1').
et_source_location('et_ocs_334_2026',122,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0122','Anexo I – item 9.2.1','9.2.1. Deverá ser ministrada 1 (uma) turma de treinamento técnico para a equipe indicada pelo BNDES, com carga horária mínima de 8 (oito) horas, para até 5 (cinco) profissionais.').
clause_of('c334_2026_et_0122','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0122','et_ocs_334_2026',paragraphs([122])).
et_provenance_page('c334_2026_et_0122','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',122,'teams_rooms_equipment_item_I','documented_item','9.2.1. Deverá ser ministrada 1 (uma) turma de treinamento técnico para a equipe indicada pelo BNDES, com carga horária mínima de 8 (oito) horas, para até 5 (cinco) profissionais.').
et_source_paragraph('et_ocs_334_2026',123,'9.2.2. O treinamento deverá ocorrer em até 15 (quinze) dias após solicitação do BNDES, em datas a serem acordadas com o gestor do Contrato.').
et_source_item('et_ocs_334_2026',123,'9.2.2').
et_source_location('et_ocs_334_2026',123,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0123','Anexo I – item 9.2.2','9.2.2. O treinamento deverá ocorrer em até 15 (quinze) dias após solicitação do BNDES, em datas a serem acordadas com o gestor do Contrato.').
clause_of('c334_2026_et_0123','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0123','et_ocs_334_2026',paragraphs([123])).
et_provenance_page('c334_2026_et_0123','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',123,'teams_rooms_equipment_item_I','documented_item','9.2.2. O treinamento deverá ocorrer em até 15 (quinze) dias após solicitação do BNDES, em datas a serem acordadas com o gestor do Contrato.').
et_source_paragraph('et_ocs_334_2026',124,'9.2.3. O conteúdo programático deverá abordar, no mínimo:').
et_source_item('et_ocs_334_2026',124,'9.2.3').
et_source_location('et_ocs_334_2026',124,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0124','Anexo I – item 9.2.3','9.2.3. O conteúdo programático deverá abordar, no mínimo:').
clause_of('c334_2026_et_0124','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0124','et_ocs_334_2026',paragraphs([124])).
et_provenance_page('c334_2026_et_0124','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',124,'teams_rooms_equipment_item_I','documented_item','9.2.3. O conteúdo programático deverá abordar, no mínimo:').
et_source_paragraph('et_ocs_334_2026',125,'9.2.3.1. Características da solução de hardware e software;').
et_source_item('et_ocs_334_2026',125,'9.2.3.1').
et_source_location('et_ocs_334_2026',125,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0125','Anexo I – item 9.2.3.1','9.2.3.1. Características da solução de hardware e software;').
clause_of('c334_2026_et_0125','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0125','et_ocs_334_2026',paragraphs([125])).
et_provenance_page('c334_2026_et_0125','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',125,'teams_rooms_equipment_item_I','documented_item','9.2.3.1. Características da solução de hardware e software;').
et_source_paragraph('et_ocs_334_2026',126,'9.2.3.2. Administração dos dispositivos no Portal de Gerenciamento do Microsoft Teams;').
et_source_item('et_ocs_334_2026',126,'9.2.3.2').
et_source_location('et_ocs_334_2026',126,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0126','Anexo I – item 9.2.3.2','9.2.3.2. Administração dos dispositivos no Portal de Gerenciamento do Microsoft Teams;').
clause_of('c334_2026_et_0126','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0126','et_ocs_334_2026',paragraphs([126])).
et_provenance_page('c334_2026_et_0126','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',126,'teams_rooms_equipment_item_I','documented_item','9.2.3.2. Administração dos dispositivos no Portal de Gerenciamento do Microsoft Teams;').
et_source_paragraph('et_ocs_334_2026',127,'9.2.3.3. Procedimentos para provisionamento (criação) de novas salas;').
et_source_item('et_ocs_334_2026',127,'9.2.3.3').
et_source_location('et_ocs_334_2026',127,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0127','Anexo I – item 9.2.3.3','9.2.3.3. Procedimentos para provisionamento (criação) de novas salas;').
clause_of('c334_2026_et_0127','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0127','et_ocs_334_2026',paragraphs([127])).
et_provenance_page('c334_2026_et_0127','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',127,'teams_rooms_equipment_item_I','documented_item','9.2.3.3. Procedimentos para provisionamento (criação) de novas salas;').
et_source_paragraph('et_ocs_334_2026',128,'9.2.3.4. Procedimentos para monitoramento de saúde e diagnóstico de falhas (troubleshooting);').
et_source_item('et_ocs_334_2026',128,'9.2.3.4').
et_source_location('et_ocs_334_2026',128,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0128','Anexo I – item 9.2.3.4','9.2.3.4. Procedimentos para monitoramento de saúde e diagnóstico de falhas (troubleshooting);').
clause_of('c334_2026_et_0128','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0128','et_ocs_334_2026',paragraphs([128])).
et_provenance_page('c334_2026_et_0128','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',128,'teams_rooms_equipment_item_I','documented_item','9.2.3.4. Procedimentos para monitoramento de saúde e diagnóstico de falhas (troubleshooting);').
et_source_paragraph('et_ocs_334_2026',129,'9.2.3.5. Processo de atualização de firmware e software dos equipamentos.').
et_source_item('et_ocs_334_2026',129,'9.2.3.5').
et_source_location('et_ocs_334_2026',129,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0129','Anexo I – item 9.2.3.5','9.2.3.5. Processo de atualização de firmware e software dos equipamentos.').
clause_of('c334_2026_et_0129','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0129','et_ocs_334_2026',paragraphs([129])).
et_provenance_page('c334_2026_et_0129','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',129,'teams_rooms_equipment_item_I','documented_item','9.2.3.5. Processo de atualização de firmware e software dos equipamentos.').
et_source_paragraph('et_ocs_334_2026',130,'9.3. Treinamento Operacional (Público: Usuários Finais)').
et_source_item('et_ocs_334_2026',130,'9.3').
et_source_location('et_ocs_334_2026',130,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0130','Anexo I – item 9.3','9.3. Treinamento Operacional (Público: Usuários Finais)').
clause_of('c334_2026_et_0130','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0130','et_ocs_334_2026',paragraphs([130])).
et_provenance_page('c334_2026_et_0130','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',130,'teams_rooms_equipment_item_I','documented_item','9.3. Treinamento Operacional (Público: Usuários Finais)').
et_source_paragraph('et_ocs_334_2026',131,'9.3.1. Deverá ser ministrado um treinamento focado no uso da solução. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',131,'9.3.1').
et_source_location('et_ocs_334_2026',131,pages([30])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0131','Anexo I – item 9.3.1','9.3.1. Deverá ser ministrado um treinamento focado no uso da solução. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0131','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0131','et_ocs_334_2026',paragraphs([131])).
et_provenance_page('c334_2026_et_0131','et_ocs_334_2026',pages([30])).
et_specification('et_ocs_334_2026',131,'teams_rooms_equipment_item_I','documented_item','9.3.1. Deverá ser ministrado um treinamento focado no uso da solução. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',132,'9.3.2. Pós-implantação: 2 (duas) turmas, em horários a definir, após a conclusão da implantação;').
et_source_item('et_ocs_334_2026',132,'9.3.2').
et_source_location('et_ocs_334_2026',132,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0132','Anexo I – item 9.3.2','9.3.2. Pós-implantação: 2 (duas) turmas, em horários a definir, após a conclusão da implantação;').
clause_of('c334_2026_et_0132','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0132','et_ocs_334_2026',paragraphs([132])).
et_provenance_page('c334_2026_et_0132','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',132,'teams_rooms_equipment_item_I','documented_item','9.3.2. Pós-implantação: 2 (duas) turmas, em horários a definir, após a conclusão da implantação;').
et_source_paragraph('et_ocs_334_2026',133,'9.3.3. A carga horária estimada para cada turma operacional será de 1 (uma) hora.').
et_source_item('et_ocs_334_2026',133,'9.3.3').
et_source_location('et_ocs_334_2026',133,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0133','Anexo I – item 9.3.3','9.3.3. A carga horária estimada para cada turma operacional será de 1 (uma) hora.').
clause_of('c334_2026_et_0133','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0133','et_ocs_334_2026',paragraphs([133])).
et_provenance_page('c334_2026_et_0133','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',133,'teams_rooms_equipment_item_I','documented_item','9.3.3. A carga horária estimada para cada turma operacional será de 1 (uma) hora.').
et_source_paragraph('et_ocs_334_2026',134,'9.3.4. O conteúdo programático deverá abordar, no mínimo:').
et_source_item('et_ocs_334_2026',134,'9.3.4').
et_source_location('et_ocs_334_2026',134,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0134','Anexo I – item 9.3.4','9.3.4. O conteúdo programático deverá abordar, no mínimo:').
clause_of('c334_2026_et_0134','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0134','et_ocs_334_2026',paragraphs([134])).
et_provenance_page('c334_2026_et_0134','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',134,'teams_rooms_equipment_item_I','documented_item','9.3.4. O conteúdo programático deverá abordar, no mínimo:').
et_source_paragraph('et_ocs_334_2026',135,'9.3.4.1. Apresentação dos equipamentos e da interface de uso do console;').
et_source_item('et_ocs_334_2026',135,'9.3.4.1').
et_source_location('et_ocs_334_2026',135,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0135','Anexo I – item 9.3.4.1','9.3.4.1. Apresentação dos equipamentos e da interface de uso do console;').
clause_of('c334_2026_et_0135','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0135','et_ocs_334_2026',paragraphs([135])).
et_provenance_page('c334_2026_et_0135','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',135,'teams_rooms_equipment_item_I','documented_item','9.3.4.1. Apresentação dos equipamentos e da interface de uso do console;').
et_source_paragraph('et_ocs_334_2026',136,'9.3.4.2. Como agendar reuniões em salas (via Outlook);').
et_source_item('et_ocs_334_2026',136,'9.3.4.2').
et_source_location('et_ocs_334_2026',136,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0136','Anexo I – item 9.3.4.2','9.3.4.2. Como agendar reuniões em salas (via Outlook);').
clause_of('c334_2026_et_0136','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0136','et_ocs_334_2026',paragraphs([136])).
et_provenance_page('c334_2026_et_0136','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',136,'teams_rooms_equipment_item_I','documented_item','9.3.4.2. Como agendar reuniões em salas (via Outlook);').
et_source_paragraph('et_ocs_334_2026',137,'9.3.4.3. Como ingressar em reuniões agendadas ("um toque") e não agendadas;').
et_source_item('et_ocs_334_2026',137,'9.3.4.3').
et_source_location('et_ocs_334_2026',137,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0137','Anexo I – item 9.3.4.3','9.3.4.3. Como ingressar em reuniões agendadas ("um toque") e não agendadas;').
clause_of('c334_2026_et_0137','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0137','et_ocs_334_2026',paragraphs([137])).
et_provenance_page('c334_2026_et_0137','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',137,'teams_rooms_equipment_item_I','documented_item','9.3.4.3. Como ingressar em reuniões agendadas ("um toque") e não agendadas;').
et_source_paragraph('et_ocs_334_2026',138,'9.3.4.4. Funcionalidades em reunião (compartilhamento de tela, modo BYOD, controle de câmera e microfone).').
et_source_item('et_ocs_334_2026',138,'9.3.4.4').
et_source_location('et_ocs_334_2026',138,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0138','Anexo I – item 9.3.4.4','9.3.4.4. Funcionalidades em reunião (compartilhamento de tela, modo BYOD, controle de câmera e microfone).').
clause_of('c334_2026_et_0138','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0138','et_ocs_334_2026',paragraphs([138])).
et_provenance_page('c334_2026_et_0138','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',138,'teams_rooms_equipment_item_I','documented_item','9.3.4.4. Funcionalidades em reunião (compartilhamento de tela, modo BYOD, controle de câmera e microfone).').
et_source_paragraph('et_ocs_334_2026',139,'9.4. Condições Gerais do Treinamento').
et_source_item('et_ocs_334_2026',139,'9.4').
et_source_location('et_ocs_334_2026',139,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0139','Anexo I – item 9.4','9.4. Condições Gerais do Treinamento').
clause_of('c334_2026_et_0139','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0139','et_ocs_334_2026',paragraphs([139])).
et_provenance_page('c334_2026_et_0139','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',139,'teams_rooms_equipment_item_I','documented_item','9.4. Condições Gerais do Treinamento').
et_source_paragraph('et_ocs_334_2026',140,'9.4.1. Os treinamentos serão ministrados de forma remota (online), em plataforma a ser disponibilizada pela Contratada.').
et_source_item('et_ocs_334_2026',140,'9.4.1').
et_source_location('et_ocs_334_2026',140,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0140','Anexo I – item 9.4.1','9.4.1. Os treinamentos serão ministrados de forma remota (online), em plataforma a ser disponibilizada pela Contratada.').
clause_of('c334_2026_et_0140','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0140','et_ocs_334_2026',paragraphs([140])).
et_provenance_page('c334_2026_et_0140','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',140,'teams_rooms_equipment_item_I','documented_item','9.4.1. Os treinamentos serão ministrados de forma remota (online), em plataforma a ser disponibilizada pela Contratada.').
et_source_paragraph('et_ocs_334_2026',141,'9.4.2. Previamente à ministração, a Contratada deverá submeter, para análise e aprovação do BNDES, o material didático (em formato digital, em português) e a relação dos instrutores.').
et_source_item('et_ocs_334_2026',141,'9.4.2').
et_source_location('et_ocs_334_2026',141,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0141','Anexo I – item 9.4.2','9.4.2. Previamente à ministração, a Contratada deverá submeter, para análise e aprovação do BNDES, o material didático (em formato digital, em português) e a relação dos instrutores.').
clause_of('c334_2026_et_0141','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0141','et_ocs_334_2026',paragraphs([141])).
et_provenance_page('c334_2026_et_0141','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',141,'teams_rooms_equipment_item_I','documented_item','9.4.2. Previamente à ministração, a Contratada deverá submeter, para análise e aprovação do BNDES, o material didático (em formato digital, em português) e a relação dos instrutores.').
et_source_paragraph('et_ocs_334_2026',142,'9.4.3. O BNDES avaliará o material em até 10 (dez) dias corridos e, caso julgue necessário, solicitará as adequações.').
et_source_item('et_ocs_334_2026',142,'9.4.3').
et_source_location('et_ocs_334_2026',142,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0142','Anexo I – item 9.4.3','9.4.3. O BNDES avaliará o material em até 10 (dez) dias corridos e, caso julgue necessário, solicitará as adequações.').
clause_of('c334_2026_et_0142','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0142','et_ocs_334_2026',paragraphs([142])).
et_provenance_page('c334_2026_et_0142','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',142,'teams_rooms_equipment_item_I','documented_item','9.4.3. O BNDES avaliará o material em até 10 (dez) dias corridos e, caso julgue necessário, solicitará as adequações.').
et_source_paragraph('et_ocs_334_2026',143,'9.4.4. A Contratada deverá fornecer a todos os participantes o material didático aprovado.').
et_source_item('et_ocs_334_2026',143,'9.4.4').
et_source_location('et_ocs_334_2026',143,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0143','Anexo I – item 9.4.4','9.4.4. A Contratada deverá fornecer a todos os participantes o material didático aprovado.').
clause_of('c334_2026_et_0143','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0143','et_ocs_334_2026',paragraphs([143])).
et_provenance_page('c334_2026_et_0143','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',143,'teams_rooms_equipment_item_I','documented_item','9.4.4. A Contratada deverá fornecer a todos os participantes o material didático aprovado.').
et_source_paragraph('et_ocs_334_2026',144,'9.4.5. Todo o material de treinamento (apresentações, apostilas, etc.) será concedido ao BNDES com direito de uso e de reprodução irrestrita para sua aplicação em outros treinamentos internos.').
et_source_item('et_ocs_334_2026',144,'9.4.5').
et_source_location('et_ocs_334_2026',144,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0144','Anexo I – item 9.4.5','9.4.5. Todo o material de treinamento (apresentações, apostilas, etc.) será concedido ao BNDES com direito de uso e de reprodução irrestrita para sua aplicação em outros treinamentos internos.').
clause_of('c334_2026_et_0144','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0144','et_ocs_334_2026',paragraphs([144])).
et_provenance_page('c334_2026_et_0144','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',144,'teams_rooms_equipment_item_I','documented_item','9.4.5. Todo o material de treinamento (apresentações, apostilas, etc.) será concedido ao BNDES com direito de uso e de reprodução irrestrita para sua aplicação em outros treinamentos internos.').
et_source_paragraph('et_ocs_334_2026',145,'9.4.6. Será facultado ao BNDES proceder com a gravação das aulas em vídeo, de forma a possibilitar o treinamento futuro de seus profissionais.').
et_source_item('et_ocs_334_2026',145,'9.4.6').
et_source_location('et_ocs_334_2026',145,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0145','Anexo I – item 9.4.6','9.4.6. Será facultado ao BNDES proceder com a gravação das aulas em vídeo, de forma a possibilitar o treinamento futuro de seus profissionais.').
clause_of('c334_2026_et_0145','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0145','et_ocs_334_2026',paragraphs([145])).
et_provenance_page('c334_2026_et_0145','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',145,'teams_rooms_equipment_item_I','documented_item','9.4.6. Será facultado ao BNDES proceder com a gravação das aulas em vídeo, de forma a possibilitar o treinamento futuro de seus profissionais.').
et_source_paragraph('et_ocs_334_2026',146,'9.4.7. Ao término de cada turma, a Contratada deverá emitir um relatório contendo: datas, lista de presença dos participantes e conteúdo ministrado.').
et_source_item('et_ocs_334_2026',146,'9.4.7').
et_source_location('et_ocs_334_2026',146,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0146','Anexo I – item 9.4.7','9.4.7. Ao término de cada turma, a Contratada deverá emitir um relatório contendo: datas, lista de presença dos participantes e conteúdo ministrado.').
clause_of('c334_2026_et_0146','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0146','et_ocs_334_2026',paragraphs([146])).
et_provenance_page('c334_2026_et_0146','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',146,'teams_rooms_equipment_item_I','documented_item','9.4.7. Ao término de cada turma, a Contratada deverá emitir um relatório contendo: datas, lista de presença dos participantes e conteúdo ministrado.').
et_source_paragraph('et_ocs_334_2026',147,'9.4.8. Caso o BNDES considere o treinamento insatisfatório, poderá solicitar que seja ministrado novamente, sem ônus adicional.').
et_source_item('et_ocs_334_2026',147,'9.4.8').
et_source_location('et_ocs_334_2026',147,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0147','Anexo I – item 9.4.8','9.4.8. Caso o BNDES considere o treinamento insatisfatório, poderá solicitar que seja ministrado novamente, sem ônus adicional.').
clause_of('c334_2026_et_0147','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0147','et_ocs_334_2026',paragraphs([147])).
et_provenance_page('c334_2026_et_0147','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',147,'teams_rooms_equipment_item_I','documented_item','9.4.8. Caso o BNDES considere o treinamento insatisfatório, poderá solicitar que seja ministrado novamente, sem ônus adicional.').
et_source_paragraph('et_ocs_334_2026',148,'10. VISTORIA TÉCNICA (FACULTATIVA)').
et_source_item('et_ocs_334_2026',148,'10').
et_source_location('et_ocs_334_2026',148,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0148','Anexo I – item 10','10. VISTORIA TÉCNICA (FACULTATIVA)').
clause_of('c334_2026_et_0148','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0148','et_ocs_334_2026',paragraphs([148])).
et_provenance_page('c334_2026_et_0148','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',148,'teams_rooms_equipment_item_I','documented_item','10. VISTORIA TÉCNICA (FACULTATIVA)').
et_source_paragraph('et_ocs_334_2026',149,'10.1. Será facultado às licitantes a realização de vistoria técnica nas instalações do BNDES no Rio de Janeiro, visando o perfeito conhecimento das condições locais (infraestrutura, acesso, mobiliário) para a execução dos serviços de instalação.').
et_source_item('et_ocs_334_2026',149,'10.1').
et_source_location('et_ocs_334_2026',149,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0149','Anexo I – item 10.1','10.1. Será facultado às licitantes a realização de vistoria técnica nas instalações do BNDES no Rio de Janeiro, visando o perfeito conhecimento das condições locais (infraestrutura, acesso, mobiliário) para a execução dos serviços de instalação.').
clause_of('c334_2026_et_0149','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0149','et_ocs_334_2026',paragraphs([149])).
et_provenance_page('c334_2026_et_0149','et_ocs_334_2026',pages([31])).
et_tender_requirement('et_ocs_334_2026',149,'10.1. Será facultado às licitantes a realização de vistoria técnica nas instalações do BNDES no Rio de Janeiro, visando o perfeito conhecimento das condições locais (infraestrutura, acesso, mobiliário) para a execução dos serviços de instalação.').
et_source_paragraph('et_ocs_334_2026',150,'10.2. O agendamento da vistoria deverá ser solicitado com antecedência mínima de 24 (vinte e quatro) horas, por meio do e-mail contratacoes-geat@bndes.gov.br, devendo ocorrer até o último dia útil anterior à data fixada para a abertura da sessão pública.').
et_source_item('et_ocs_334_2026',150,'10.2').
et_source_location('et_ocs_334_2026',150,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0150','Anexo I – item 10.2','10.2. O agendamento da vistoria deverá ser solicitado com antecedência mínima de 24 (vinte e quatro) horas, por meio do e-mail contratacoes-geat@bndes.gov.br, devendo ocorrer até o último dia útil anterior à data fixada para a abertura da sessão pública.').
clause_of('c334_2026_et_0150','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0150','et_ocs_334_2026',paragraphs([150])).
et_provenance_page('c334_2026_et_0150','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',150,'teams_rooms_equipment_item_I','documented_item','10.2. O agendamento da vistoria deverá ser solicitado com antecedência mínima de 24 (vinte e quatro) horas, por meio do e-mail contratacoes-geat@bndes.gov.br, devendo ocorrer até o último dia útil anterior à data fixada para a abertura da sessão pública.').
et_source_paragraph('et_ocs_334_2026',151,'10.3. A licitante que optar por não realizar a vistoria não poderá alegar, em nenhuma hipótese, desconhecimento das condições locais para a execução do contrato.').
et_source_item('et_ocs_334_2026',151,'10.3').
et_source_location('et_ocs_334_2026',151,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0151','Anexo I – item 10.3','10.3. A licitante que optar por não realizar a vistoria não poderá alegar, em nenhuma hipótese, desconhecimento das condições locais para a execução do contrato.').
clause_of('c334_2026_et_0151','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0151','et_ocs_334_2026',paragraphs([151])).
et_provenance_page('c334_2026_et_0151','et_ocs_334_2026',pages([31])).
et_tender_requirement('et_ocs_334_2026',151,'10.3. A licitante que optar por não realizar a vistoria não poderá alegar, em nenhuma hipótese, desconhecimento das condições locais para a execução do contrato.').
et_source_paragraph('et_ocs_334_2026',152,'11. GARANTIA DOS PRODUTOS').
et_source_item('et_ocs_334_2026',152,'11').
et_source_location('et_ocs_334_2026',152,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0152','Anexo I – item 11','11. GARANTIA DOS PRODUTOS').
clause_of('c334_2026_et_0152','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0152','et_ocs_334_2026',paragraphs([152])).
et_provenance_page('c334_2026_et_0152','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',152,'teams_rooms_equipment_item_I','documented_item','11. GARANTIA DOS PRODUTOS').
et_source_paragraph('et_ocs_334_2026',153,'11.1. A Contratada, para o Item I, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia, nos termos desta Especificação Técnica, junto ao(s) fabricante(s) pelo prazo de 60 (sessenta) meses, a contar da data de emissão do Termo de Recebimento Provisório, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',153,'11.1').
et_source_location('et_ocs_334_2026',153,pages([31])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0153','Anexo I – item 11.1','11.1. A Contratada, para o Item I, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia, nos termos desta Especificação Técnica, junto ao(s) fabricante(s) pelo prazo de 60 (sessenta) meses, a contar da data de emissão do Termo de Recebimento Provisório, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0153','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0153','et_ocs_334_2026',paragraphs([153])).
et_provenance_page('c334_2026_et_0153','et_ocs_334_2026',pages([31])).
et_specification('et_ocs_334_2026',153,'teams_rooms_equipment_item_I','documented_item','11.1. A Contratada, para o Item I, após a entrega de todos os equipamentos demandados, deverá entregar documentação comprobatória da vigência da garantia, nos termos desta Especificação Técnica, junto ao(s) fabricante(s) pelo prazo de 60 (sessenta) meses, a contar da data de emissão do Termo de Recebimento Provisório, sem prejuízo de qualquer política de garantia adicional oferecida pelo fabricante. Tal comprovação também poderá ser realizada por meio de consulta do número de série do equipamento diretamente no site do fabricante. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',154,'11.2. A garantia será prestada sob responsabilidade da Contratada, sem custo adicional para o BNDES, pelo período de 60 (sessenta) meses para todos os componentes e acessórios, contados a partir da data de emissão do Termo de Recebimento Provisório, abrangendo a reposição total de componentes e equipamentos em caso de defeito.').
et_source_item('et_ocs_334_2026',154,'11.2').
et_source_location('et_ocs_334_2026',154,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0154','Anexo I – item 11.2','11.2. A garantia será prestada sob responsabilidade da Contratada, sem custo adicional para o BNDES, pelo período de 60 (sessenta) meses para todos os componentes e acessórios, contados a partir da data de emissão do Termo de Recebimento Provisório, abrangendo a reposição total de componentes e equipamentos em caso de defeito.').
clause_of('c334_2026_et_0154','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0154','et_ocs_334_2026',paragraphs([154])).
et_provenance_page('c334_2026_et_0154','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',154,'teams_rooms_equipment_item_I','documented_item','11.2. A garantia será prestada sob responsabilidade da Contratada, sem custo adicional para o BNDES, pelo período de 60 (sessenta) meses para todos os componentes e acessórios, contados a partir da data de emissão do Termo de Recebimento Provisório, abrangendo a reposição total de componentes e equipamentos em caso de defeito.').
et_source_paragraph('et_ocs_334_2026',155,'11.3. O serviço de garantia deve incluir cobertura a danos acidentais como quedas, colisões, derramamento de líquidos e sobrecarga elétrica. Esta cobertura a danos acidentais estará limitada a 5% (cinco por cento) do total de kits de videoconferência adquiridos.').
et_source_item('et_ocs_334_2026',155,'11.3').
et_source_location('et_ocs_334_2026',155,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0155','Anexo I – item 11.3','11.3. O serviço de garantia deve incluir cobertura a danos acidentais como quedas, colisões, derramamento de líquidos e sobrecarga elétrica. Esta cobertura a danos acidentais estará limitada a 5% (cinco por cento) do total de kits de videoconferência adquiridos.').
clause_of('c334_2026_et_0155','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0155','et_ocs_334_2026',paragraphs([155])).
et_provenance_page('c334_2026_et_0155','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',155,'teams_rooms_equipment_item_I','documented_item','11.3. O serviço de garantia deve incluir cobertura a danos acidentais como quedas, colisões, derramamento de líquidos e sobrecarga elétrica. Esta cobertura a danos acidentais estará limitada a 5% (cinco por cento) do total de kits de videoconferência adquiridos.').
et_source_paragraph('et_ocs_334_2026',156,'11.4. O serviço de garantia será prestado nas instalações do BNDES (“on site”) situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes, estes deverão ser substituídos por soluções compatíveis que não prejudiquem o desempenho dos equipamentos, sem custo adicional para o BNDES e mediante sua prévia aprovação.').
et_source_item('et_ocs_334_2026',156,'11.4').
et_source_location('et_ocs_334_2026',156,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0156','Anexo I – item 11.4','11.4. O serviço de garantia será prestado nas instalações do BNDES (“on site”) situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes, estes deverão ser substituídos por soluções compatíveis que não prejudiquem o desempenho dos equipamentos, sem custo adicional para o BNDES e mediante sua prévia aprovação.').
clause_of('c334_2026_et_0156','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0156','et_ocs_334_2026',paragraphs([156])).
et_provenance_page('c334_2026_et_0156','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',156,'teams_rooms_equipment_item_I','documented_item','11.4. O serviço de garantia será prestado nas instalações do BNDES (“on site”) situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes, estes deverão ser substituídos por soluções compatíveis que não prejudiquem o desempenho dos equipamentos, sem custo adicional para o BNDES e mediante sua prévia aprovação.').
et_source_paragraph('et_ocs_334_2026',157,'11.5. O atendimento deverá ser realizado de segunda a sexta-feira, no horário das 9h às 18h.').
et_source_item('et_ocs_334_2026',157,'11.5').
et_source_location('et_ocs_334_2026',157,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0157','Anexo I – item 11.5','11.5. O atendimento deverá ser realizado de segunda a sexta-feira, no horário das 9h às 18h.').
clause_of('c334_2026_et_0157','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0157','et_ocs_334_2026',paragraphs([157])).
et_provenance_page('c334_2026_et_0157','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',157,'teams_rooms_equipment_item_I','documented_item','11.5. O atendimento deverá ser realizado de segunda a sexta-feira, no horário das 9h às 18h.').
et_source_paragraph('et_ocs_334_2026',158,'11.6. Deverá ser disponibilizado, pelo menos, um dos seguintes meios para registro de chamados:').
et_source_item('et_ocs_334_2026',158,'11.6').
et_source_location('et_ocs_334_2026',158,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0158','Anexo I – item 11.6','11.6. Deverá ser disponibilizado, pelo menos, um dos seguintes meios para registro de chamados:').
clause_of('c334_2026_et_0158','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0158','et_ocs_334_2026',paragraphs([158])).
et_provenance_page('c334_2026_et_0158','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',158,'teams_rooms_equipment_item_I','documented_item','11.6. Deverá ser disponibilizado, pelo menos, um dos seguintes meios para registro de chamados:').
et_source_paragraph('et_ocs_334_2026',159,'11.6.1. Telefone com ligação gratuita (do tipo 0800) ou telefone local para os municípios do Rio de Janeiro, São Paulo, Brasília e Recife;').
et_source_item('et_ocs_334_2026',159,'11.6.1').
et_source_location('et_ocs_334_2026',159,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0159','Anexo I – item 11.6.1','11.6.1. Telefone com ligação gratuita (do tipo 0800) ou telefone local para os municípios do Rio de Janeiro, São Paulo, Brasília e Recife;').
clause_of('c334_2026_et_0159','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0159','et_ocs_334_2026',paragraphs([159])).
et_provenance_page('c334_2026_et_0159','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',159,'teams_rooms_equipment_item_I','documented_item','11.6.1. Telefone com ligação gratuita (do tipo 0800) ou telefone local para os municípios do Rio de Janeiro, São Paulo, Brasília e Recife;').
et_source_paragraph('et_ocs_334_2026',160,'11.6.2. Endereço de correio eletrônico (e-mail);').
et_source_item('et_ocs_334_2026',160,'11.6.2').
et_source_location('et_ocs_334_2026',160,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0160','Anexo I – item 11.6.2','11.6.2. Endereço de correio eletrônico (e-mail);').
clause_of('c334_2026_et_0160','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0160','et_ocs_334_2026',paragraphs([160])).
et_provenance_page('c334_2026_et_0160','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',160,'teams_rooms_equipment_item_I','documented_item','11.6.2. Endereço de correio eletrônico (e-mail);').
et_source_paragraph('et_ocs_334_2026',161,'11.6.3. Portal web.').
et_source_item('et_ocs_334_2026',161,'11.6.3').
et_source_location('et_ocs_334_2026',161,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0161','Anexo I – item 11.6.3','11.6.3. Portal web.').
clause_of('c334_2026_et_0161','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0161','et_ocs_334_2026',paragraphs([161])).
et_provenance_page('c334_2026_et_0161','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',161,'teams_rooms_equipment_item_I','documented_item','11.6.3. Portal web.').
et_source_paragraph('et_ocs_334_2026',162,'11.7. O tempo de resolução de problemas, que para este contrato se dará pela substituição do componente ou do kit defeituoso, não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado.').
et_source_item('et_ocs_334_2026',162,'11.7').
et_source_location('et_ocs_334_2026',162,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0162','Anexo I – item 11.7','11.7. O tempo de resolução de problemas, que para este contrato se dará pela substituição do componente ou do kit defeituoso, não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado.').
clause_of('c334_2026_et_0162','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0162','et_ocs_334_2026',paragraphs([162])).
et_provenance_page('c334_2026_et_0162','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',162,'teams_rooms_equipment_item_I','documented_item','11.7. O tempo de resolução de problemas, que para este contrato se dará pela substituição do componente ou do kit defeituoso, não deverá ser superior a 5 (cinco) dias úteis após a abertura do chamado.').
et_source_paragraph('et_ocs_334_2026',163,'11.8. A entrega do equipamento de substituição deverá ocorrer no prazo definido no item 11.7, antes da retirada do equipamento com defeito das dependências do BNDES.').
et_source_item('et_ocs_334_2026',163,'11.8').
et_source_location('et_ocs_334_2026',163,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0163','Anexo I – item 11.8','11.8. A entrega do equipamento de substituição deverá ocorrer no prazo definido no item 11.7, antes da retirada do equipamento com defeito das dependências do BNDES.').
clause_of('c334_2026_et_0163','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0163','et_ocs_334_2026',paragraphs([163])).
et_provenance_page('c334_2026_et_0163','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',163,'teams_rooms_equipment_item_I','documented_item','11.8. A entrega do equipamento de substituição deverá ocorrer no prazo definido no item 11.7, antes da retirada do equipamento com defeito das dependências do BNDES.').
et_source_paragraph('et_ocs_334_2026',164,'11.9. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada.').
et_source_item('et_ocs_334_2026',164,'11.9').
et_source_location('et_ocs_334_2026',164,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0164','Anexo I – item 11.9','11.9. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada.').
clause_of('c334_2026_et_0164','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0164','et_ocs_334_2026',paragraphs([164])).
et_provenance_page('c334_2026_et_0164','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',164,'teams_rooms_equipment_item_I','documented_item','11.9. As despesas referentes aos equipamentos ou componentes substituídos, como transporte, impostos e seguros, são de responsabilidade da Contratada.').
et_source_paragraph('et_ocs_334_2026',165,'11.10. A cada abertura de chamado técnico, deverá ser apresentado ao BNDES um Relatório de Atendimento Técnico (RAT), com numeração para cada atendimento, constando número de série do equipamento, data e hora de abertura e de conclusão, descrevendo os problemas apresentados e os procedimentos efetuados para a resolução.').
et_source_item('et_ocs_334_2026',165,'11.10').
et_source_location('et_ocs_334_2026',165,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0165','Anexo I – item 11.10','11.10. A cada abertura de chamado técnico, deverá ser apresentado ao BNDES um Relatório de Atendimento Técnico (RAT), com numeração para cada atendimento, constando número de série do equipamento, data e hora de abertura e de conclusão, descrevendo os problemas apresentados e os procedimentos efetuados para a resolução.').
clause_of('c334_2026_et_0165','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0165','et_ocs_334_2026',paragraphs([165])).
et_provenance_page('c334_2026_et_0165','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',165,'teams_rooms_equipment_item_I','documented_item','11.10. A cada abertura de chamado técnico, deverá ser apresentado ao BNDES um Relatório de Atendimento Técnico (RAT), com numeração para cada atendimento, constando número de série do equipamento, data e hora de abertura e de conclusão, descrevendo os problemas apresentados e os procedimentos efetuados para a resolução.').
et_source_paragraph('et_ocs_334_2026',166,'12. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
et_source_item('et_ocs_334_2026',166,'12').
et_source_location('et_ocs_334_2026',166,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0166','Anexo I – item 12','12. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
clause_of('c334_2026_et_0166','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0166','et_ocs_334_2026',paragraphs([166])).
et_provenance_page('c334_2026_et_0166','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',166,'teams_rooms_equipment_item_I','documented_item','12. PRAZO, LOCAL E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
et_source_paragraph('et_ocs_334_2026',167,'12.1. Local e Comprovação de Procedência: A Contratada para o Item I deverá entregar os equipamentos nas instalações do BNDES conforme o quantitativo solicitado. Na ocasião da entrega, deverá ser feita prova de procedência dos equipamentos por intermédio da apresentação de nota fiscal (nacionais) ou comprovante de importação e quitação de tributo estadual (importados)').
et_source_item('et_ocs_334_2026',167,'12.1').
et_source_location('et_ocs_334_2026',167,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0167','Anexo I – item 12.1','12.1. Local e Comprovação de Procedência: A Contratada para o Item I deverá entregar os equipamentos nas instalações do BNDES conforme o quantitativo solicitado. Na ocasião da entrega, deverá ser feita prova de procedência dos equipamentos por intermédio da apresentação de nota fiscal (nacionais) ou comprovante de importação e quitação de tributo estadual (importados)').
clause_of('c334_2026_et_0167','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0167','et_ocs_334_2026',paragraphs([167])).
et_provenance_page('c334_2026_et_0167','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',167,'teams_rooms_equipment_item_I','documented_item','12.1. Local e Comprovação de Procedência: A Contratada para o Item I deverá entregar os equipamentos nas instalações do BNDES conforme o quantitativo solicitado. Na ocasião da entrega, deverá ser feita prova de procedência dos equipamentos por intermédio da apresentação de nota fiscal (nacionais) ou comprovante de importação e quitação de tributo estadual (importados)').
et_source_paragraph('et_ocs_334_2026',168,'12.2. Todas as despesas de transporte, seguros e embalagens, referentes à disponibilização e à devolução do equipamento, ocorrerão por conta da Contratada.').
et_source_item('et_ocs_334_2026',168,'12.2').
et_source_location('et_ocs_334_2026',168,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0168','Anexo I – item 12.2','12.2. Todas as despesas de transporte, seguros e embalagens, referentes à disponibilização e à devolução do equipamento, ocorrerão por conta da Contratada.').
clause_of('c334_2026_et_0168','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0168','et_ocs_334_2026',paragraphs([168])).
et_provenance_page('c334_2026_et_0168','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',168,'teams_rooms_equipment_item_I','documented_item','12.2. Todas as despesas de transporte, seguros e embalagens, referentes à disponibilização e à devolução do equipamento, ocorrerão por conta da Contratada.').
et_source_paragraph('et_ocs_334_2026',169,'12.3. Prazos de Entrega e Instalação:').
et_source_item('et_ocs_334_2026',169,'12.3').
et_source_location('et_ocs_334_2026',169,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0169','Anexo I – item 12.3','12.3. Prazos de Entrega e Instalação:').
clause_of('c334_2026_et_0169','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0169','et_ocs_334_2026',paragraphs([169])).
et_provenance_page('c334_2026_et_0169','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',169,'teams_rooms_equipment_item_I','documented_item','12.3. Prazos de Entrega e Instalação:').
et_source_paragraph('et_ocs_334_2026',170,'12.3.1. O prazo máximo de entrega dos produtos (Item I) é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES.').
et_source_item('et_ocs_334_2026',170,'12.3.1').
et_source_location('et_ocs_334_2026',170,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0170','Anexo I – item 12.3.1','12.3.1. O prazo máximo de entrega dos produtos (Item I) é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES.').
clause_of('c334_2026_et_0170','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0170','et_ocs_334_2026',paragraphs([170])).
et_provenance_page('c334_2026_et_0170','et_ocs_334_2026',pages([32])).
et_specification('et_ocs_334_2026',170,'teams_rooms_equipment_item_I','documented_item','12.3.1. O prazo máximo de entrega dos produtos (Item I) é de 90 (noventa) dias corridos a contar da data de solicitação do BNDES.').
et_source_paragraph('et_ocs_334_2026',171,'12.3.2. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',171,'12.3.2').
et_source_location('et_ocs_334_2026',171,pages([32])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0171','Anexo I – item 12.3.2','12.3.2. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0171','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0171','et_ocs_334_2026',paragraphs([171])).
et_provenance_page('c334_2026_et_0171','et_ocs_334_2026',pages([32])).
et_tender_requirement('et_ocs_334_2026',171,'12.3.2. O prazo máximo para disponibilização das licenças (Item II) é de 30 (trinta) dias corridos a contar da data de solicitação do BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',172,'12.3.3. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades.').
et_source_item('et_ocs_334_2026',172,'12.3.3').
et_source_location('et_ocs_334_2026',172,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0172','Anexo I – item 12.3.3','12.3.3. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades.').
clause_of('c334_2026_et_0172','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0172','et_ocs_334_2026',paragraphs([172])).
et_provenance_page('c334_2026_et_0172','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',172,'teams_rooms_equipment_item_I','documented_item','12.3.3. Após a entrega dos equipamentos (Item I), o prazo máximo para instalação de todos os equipamentos é de 45 (quarenta e cinco) dias corridos para a localidade do Rio de Janeiro e para as demais localidades.').
et_source_paragraph('et_ocs_334_2026',173,'12.4. Processo de Recebimento e Aceite:').
et_source_item('et_ocs_334_2026',173,'12.4').
et_source_location('et_ocs_334_2026',173,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0173','Anexo I – item 12.4','12.4. Processo de Recebimento e Aceite:').
clause_of('c334_2026_et_0173','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0173','et_ocs_334_2026',paragraphs([173])).
et_provenance_page('c334_2026_et_0173','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',173,'teams_rooms_equipment_item_I','documented_item','12.4. Processo de Recebimento e Aceite:').
et_source_paragraph('et_ocs_334_2026',174,'12.4.1. Recebimento Provisório (apenas para o Item I): Será emitido no ato da entrega física dos equipamentos no BNDES, para fins de conferência quantitativa dos volumes e verificação de avarias nas embalagens.').
et_source_item('et_ocs_334_2026',174,'12.4.1').
et_source_location('et_ocs_334_2026',174,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0174','Anexo I – item 12.4.1','12.4.1. Recebimento Provisório (apenas para o Item I): Será emitido no ato da entrega física dos equipamentos no BNDES, para fins de conferência quantitativa dos volumes e verificação de avarias nas embalagens.').
clause_of('c334_2026_et_0174','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0174','et_ocs_334_2026',paragraphs([174])).
et_provenance_page('c334_2026_et_0174','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',174,'teams_rooms_equipment_item_I','documented_item','12.4.1. Recebimento Provisório (apenas para o Item I): Será emitido no ato da entrega física dos equipamentos no BNDES, para fins de conferência quantitativa dos volumes e verificação de avarias nas embalagens.').
et_source_paragraph('et_ocs_334_2026',175,'12.4.2. Instalação e Testes de Aceite: Após o Recebimento Provisório, a Contratada deverá seguir o cronograma de implantação para instalar, configurar e realizar os testes funcionais em cada um dos kits.').
et_source_item('et_ocs_334_2026',175,'12.4.2').
et_source_location('et_ocs_334_2026',175,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0175','Anexo I – item 12.4.2','12.4.2. Instalação e Testes de Aceite: Após o Recebimento Provisório, a Contratada deverá seguir o cronograma de implantação para instalar, configurar e realizar os testes funcionais em cada um dos kits.').
clause_of('c334_2026_et_0175','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0175','et_ocs_334_2026',paragraphs([175])).
et_provenance_page('c334_2026_et_0175','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',175,'teams_rooms_equipment_item_I','documented_item','12.4.2. Instalação e Testes de Aceite: Após o Recebimento Provisório, a Contratada deverá seguir o cronograma de implantação para instalar, configurar e realizar os testes funcionais em cada um dos kits.').
et_source_paragraph('et_ocs_334_2026',176,'12.4.3. Tratamento de Não Conformidades: Caso sejam verificadas não conformidades (falhas funcionais, danos físicos ou divergência de especificação) durante a instalação ou os testes, a Contratada terá o prazo de 5 (cinco) dias úteis para sanar o problema ou substituir o equipamento defeituoso, a contar da notificação pelo BNDES, sem ônus adicional.').
et_source_item('et_ocs_334_2026',176,'12.4.3').
et_source_location('et_ocs_334_2026',176,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0176','Anexo I – item 12.4.3','12.4.3. Tratamento de Não Conformidades: Caso sejam verificadas não conformidades (falhas funcionais, danos físicos ou divergência de especificação) durante a instalação ou os testes, a Contratada terá o prazo de 5 (cinco) dias úteis para sanar o problema ou substituir o equipamento defeituoso, a contar da notificação pelo BNDES, sem ônus adicional.').
clause_of('c334_2026_et_0176','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0176','et_ocs_334_2026',paragraphs([176])).
et_provenance_page('c334_2026_et_0176','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',176,'teams_rooms_equipment_item_I','documented_item','12.4.3. Tratamento de Não Conformidades: Caso sejam verificadas não conformidades (falhas funcionais, danos físicos ou divergência de especificação) durante a instalação ou os testes, a Contratada terá o prazo de 5 (cinco) dias úteis para sanar o problema ou substituir o equipamento defeituoso, a contar da notificação pelo BNDES, sem ônus adicional.').
et_source_paragraph('et_ocs_334_2026',177,'12.4.4. O recebimento definitivo dos bens e serviços se dará mediante termo detalhado que comprove o atendimento das exigências contratuais, após testes e inspeções.').
et_source_item('et_ocs_334_2026',177,'12.4.4').
et_source_location('et_ocs_334_2026',177,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0177','Anexo I – item 12.4.4','12.4.4. O recebimento definitivo dos bens e serviços se dará mediante termo detalhado que comprove o atendimento das exigências contratuais, após testes e inspeções.').
clause_of('c334_2026_et_0177','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0177','et_ocs_334_2026',paragraphs([177])).
et_provenance_page('c334_2026_et_0177','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',177,'teams_rooms_equipment_item_I','documented_item','12.4.4. O recebimento definitivo dos bens e serviços se dará mediante termo detalhado que comprove o atendimento das exigências contratuais, após testes e inspeções.').
et_source_paragraph('et_ocs_334_2026',178,'12.4.5. Recebimento Definitivo para o Item I (Aceite da Implantação): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES por lotes de unidades instaladas, somente após a fiscalização verificar e atestar o perfeito funcionamento do equipamento nas salas correspondentes, o que inclui, no mínimo:').
et_source_item('et_ocs_334_2026',178,'12.4.5').
et_source_location('et_ocs_334_2026',178,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0178','Anexo I – item 12.4.5','12.4.5. Recebimento Definitivo para o Item I (Aceite da Implantação): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES por lotes de unidades instaladas, somente após a fiscalização verificar e atestar o perfeito funcionamento do equipamento nas salas correspondentes, o que inclui, no mínimo:').
clause_of('c334_2026_et_0178','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0178','et_ocs_334_2026',paragraphs([178])).
et_provenance_page('c334_2026_et_0178','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',178,'teams_rooms_equipment_item_I','documented_item','12.4.5. Recebimento Definitivo para o Item I (Aceite da Implantação): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES por lotes de unidades instaladas, somente após a fiscalização verificar e atestar o perfeito funcionamento do equipamento nas salas correspondentes, o que inclui, no mínimo:').
et_source_paragraph('et_ocs_334_2026',179,'12.4.6. comprovar que o kit MTR está online e reportando corretamente no Portal de Administração do Microsoft Teams (Teams Admin Center) do BNDES; e • realizar uma videochamada de teste bem-sucedida (interna e externa) a partir do console da sala para validar o funcionamento da câmera, microfones e alto-falantes.').
et_source_item('et_ocs_334_2026',179,'12.4.6').
et_source_location('et_ocs_334_2026',179,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0179','Anexo I – item 12.4.6','12.4.6. comprovar que o kit MTR está online e reportando corretamente no Portal de Administração do Microsoft Teams (Teams Admin Center) do BNDES; e • realizar uma videochamada de teste bem-sucedida (interna e externa) a partir do console da sala para validar o funcionamento da câmera, microfones e alto-falantes.').
clause_of('c334_2026_et_0179','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0179','et_ocs_334_2026',paragraphs([179])).
et_provenance_page('c334_2026_et_0179','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',179,'teams_rooms_equipment_item_I','documented_item','12.4.6. comprovar que o kit MTR está online e reportando corretamente no Portal de Administração do Microsoft Teams (Teams Admin Center) do BNDES; e • realizar uma videochamada de teste bem-sucedida (interna e externa) a partir do console da sala para validar o funcionamento da câmera, microfones e alto-falantes.').
et_source_paragraph('et_ocs_334_2026',180,'12.4.7. Recebimento Definitivo para o Item II (Licenciamento): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES após a Contratada efetivar o provisionamento e a ativação das subscrições no tenant do BNDES, e a equipe técnica confirmar a quantidade e vigência das licenças.').
et_source_item('et_ocs_334_2026',180,'12.4.7').
et_source_location('et_ocs_334_2026',180,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0180','Anexo I – item 12.4.7','12.4.7. Recebimento Definitivo para o Item II (Licenciamento): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES após a Contratada efetivar o provisionamento e a ativação das subscrições no tenant do BNDES, e a equipe técnica confirmar a quantidade e vigência das licenças.').
clause_of('c334_2026_et_0180','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0180','et_ocs_334_2026',paragraphs([180])).
et_provenance_page('c334_2026_et_0180','et_ocs_334_2026',pages([33])).
et_tender_requirement('et_ocs_334_2026',180,'12.4.7. Recebimento Definitivo para o Item II (Licenciamento): O Termo de Recebimento Definitivo será emitido pela Comissão de Recebimento do BNDES após a Contratada efetivar o provisionamento e a ativação das subscrições no tenant do BNDES, e a equipe técnica confirmar a quantidade e vigência das licenças.').
et_source_paragraph('et_ocs_334_2026',181,'12.4.8. Cada Termo de Recebimento Definitivo atesta que o respectivo objeto foi entregue em conformidade com as especificações do Edital e é condição necessária para o pagamento (conforme Seção 13).').
et_source_item('et_ocs_334_2026',181,'12.4.8').
et_source_location('et_ocs_334_2026',181,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0181','Anexo I – item 12.4.8','12.4.8. Cada Termo de Recebimento Definitivo atesta que o respectivo objeto foi entregue em conformidade com as especificações do Edital e é condição necessária para o pagamento (conforme Seção 13).').
clause_of('c334_2026_et_0181','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0181','et_ocs_334_2026',paragraphs([181])).
et_provenance_page('c334_2026_et_0181','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',181,'teams_rooms_equipment_item_I','documented_item','12.4.8. Cada Termo de Recebimento Definitivo atesta que o respectivo objeto foi entregue em conformidade com as especificações do Edital e é condição necessária para o pagamento (conforme Seção 13).').
et_source_paragraph('et_ocs_334_2026',182,'13. FORMA E CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_334_2026',182,'13').
et_source_location('et_ocs_334_2026',182,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0182','Anexo I – item 13','13. FORMA E CONDIÇÕES DE PAGAMENTO').
clause_of('c334_2026_et_0182','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0182','et_ocs_334_2026',paragraphs([182])).
et_provenance_page('c334_2026_et_0182','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',182,'teams_rooms_equipment_item_I','documented_item','13. FORMA E CONDIÇÕES DE PAGAMENTO').
et_source_paragraph('et_ocs_334_2026',183,'13.1. Pagamento de Hardware e Serviços (Item I): O pagamento referente aos componentes de hardware (Kits MTR e Microfones de Expansão) e serviços de instalação será realizado após a emissão do Termo de Recebimento Definitivo de cada lote efetivamente entregue, instalado, testado e aceito pela fiscalização do BNDES. O valor a ser pago corresponderá aos equipamentos efetivamente instalados e será realizado em parcela única.').
et_source_item('et_ocs_334_2026',183,'13.1').
et_source_location('et_ocs_334_2026',183,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0183','Anexo I – item 13.1','13.1. Pagamento de Hardware e Serviços (Item I): O pagamento referente aos componentes de hardware (Kits MTR e Microfones de Expansão) e serviços de instalação será realizado após a emissão do Termo de Recebimento Definitivo de cada lote efetivamente entregue, instalado, testado e aceito pela fiscalização do BNDES. O valor a ser pago corresponderá aos equipamentos efetivamente instalados e será realizado em parcela única.').
clause_of('c334_2026_et_0183','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0183','et_ocs_334_2026',paragraphs([183])).
et_provenance_page('c334_2026_et_0183','et_ocs_334_2026',pages([33])).
et_specification('et_ocs_334_2026',183,'teams_rooms_equipment_item_I','documented_item','13.1. Pagamento de Hardware e Serviços (Item I): O pagamento referente aos componentes de hardware (Kits MTR e Microfones de Expansão) e serviços de instalação será realizado após a emissão do Termo de Recebimento Definitivo de cada lote efetivamente entregue, instalado, testado e aceito pela fiscalização do BNDES. O valor a ser pago corresponderá aos equipamentos efetivamente instalados e será realizado em parcela única.').
et_source_paragraph('et_ocs_334_2026',184,'13.2. Pagamento de Licenciamento (Item II): O pagamento referente aos componentes de software (Licenças MTR Pro) ocorrerá mensalmente após a emissão do Termo de Recebimento Definitivo específico de software, mediante a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal.').
et_source_item('et_ocs_334_2026',184,'13.2').
et_source_location('et_ocs_334_2026',184,pages([33])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0184','Anexo I – item 13.2','13.2. Pagamento de Licenciamento (Item II): O pagamento referente aos componentes de software (Licenças MTR Pro) ocorrerá mensalmente após a emissão do Termo de Recebimento Definitivo específico de software, mediante a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal.').
clause_of('c334_2026_et_0184','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0184','et_ocs_334_2026',paragraphs([184])).
et_provenance_page('c334_2026_et_0184','et_ocs_334_2026',pages([33])).
et_tender_requirement('et_ocs_334_2026',184,'13.2. Pagamento de Licenciamento (Item II): O pagamento referente aos componentes de software (Licenças MTR Pro) ocorrerá mensalmente após a emissão do Termo de Recebimento Definitivo específico de software, mediante a comprovação da ativação e vigência das subscrições no tenant do BNDES e a apresentação da respectiva Nota Fiscal.').
et_source_paragraph('et_ocs_334_2026',185,'13.3. Processamento e Prazos: A Equipe de Fiscalização do BNDES analisará os Relatórios em até 10 (dez) dias úteis e solicitará retificação para glosas/incorreções. Após conferência, comunicará os valores aprovados e autorizará a emissão da nota fiscal/fatura. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
et_source_item('et_ocs_334_2026',185,'13.3').
et_source_location('et_ocs_334_2026',185,pages([33,34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0185','Anexo I – item 13.3','13.3. Processamento e Prazos: A Equipe de Fiscalização do BNDES analisará os Relatórios em até 10 (dez) dias úteis e solicitará retificação para glosas/incorreções. Após conferência, comunicará os valores aprovados e autorizará a emissão da nota fiscal/fatura. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
clause_of('c334_2026_et_0185','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0185','et_ocs_334_2026',paragraphs([185])).
et_provenance_page('c334_2026_et_0185','et_ocs_334_2026',pages([33,34])).
et_specification('et_ocs_334_2026',185,'teams_rooms_equipment_item_I','documented_item','13.3. Processamento e Prazos: A Equipe de Fiscalização do BNDES analisará os Relatórios em até 10 (dez) dias úteis e solicitará retificação para glosas/incorreções. Após conferência, comunicará os valores aprovados e autorizará a emissão da nota fiscal/fatura. As faturas deverão ser remetidas ao BNDES com antecedência mínima de 10 (dez) dias úteis contados da data de seu vencimento. Notas fiscais/faturas com incorreções serão devolvidas, e a Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT reapresentação será considerada nova solicitação para início do prazo de pagamento. O BNDES poderá deduzir do montante a pagar os valores correspondentes a multas, ajustes de pagamento ou indenizações devidas pela Contratada.').
et_source_paragraph('et_ocs_334_2026',186,'14. AJUSTE DE PAGAMENTO').
et_source_item('et_ocs_334_2026',186,'14').
et_source_location('et_ocs_334_2026',186,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0186','Anexo I – item 14','14. AJUSTE DE PAGAMENTO').
clause_of('c334_2026_et_0186','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0186','et_ocs_334_2026',paragraphs([186])).
et_provenance_page('c334_2026_et_0186','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',186,'teams_rooms_equipment_item_I','documented_item','14. AJUSTE DE PAGAMENTO').
et_source_paragraph('et_ocs_334_2026',187,'14.1. Nos casos de atraso na entrega dos equipamentos (Item I) ou licenças (Item II), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos ou licenças não entregues.').
et_source_item('et_ocs_334_2026',187,'14.1').
et_source_location('et_ocs_334_2026',187,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0187','Anexo I – item 14.1','14.1. Nos casos de atraso na entrega dos equipamentos (Item I) ou licenças (Item II), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos ou licenças não entregues.').
clause_of('c334_2026_et_0187','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0187','et_ocs_334_2026',paragraphs([187])).
et_provenance_page('c334_2026_et_0187','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',187,'teams_rooms_equipment_item_I','documented_item','14.1. Nos casos de atraso na entrega dos equipamentos (Item I) ou licenças (Item II), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos ou licenças não entregues.').
et_source_paragraph('et_ocs_334_2026',188,'14.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos (Item I) ou licenças (Item II) não entregues, limitada a 30% (trinta por cento) do valor global do contrato.').
et_source_item('et_ocs_334_2026',188,'14.2').
et_source_location('et_ocs_334_2026',188,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0188','Anexo I – item 14.2','14.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos (Item I) ou licenças (Item II) não entregues, limitada a 30% (trinta por cento) do valor global do contrato.').
clause_of('c334_2026_et_0188','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0188','et_ocs_334_2026',paragraphs([188])).
et_provenance_page('c334_2026_et_0188','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',188,'teams_rooms_equipment_item_I','documented_item','14.2. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos (Item I) ou licenças (Item II) não entregues, limitada a 30% (trinta por cento) do valor global do contrato.').
et_source_paragraph('et_ocs_334_2026',189,'14.3. Nos casos de atraso na instalação dos equipamentos (Item I), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não instalados.').
et_source_item('et_ocs_334_2026',189,'14.3').
et_source_location('et_ocs_334_2026',189,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0189','Anexo I – item 14.3','14.3. Nos casos de atraso na instalação dos equipamentos (Item I), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não instalados.').
clause_of('c334_2026_et_0189','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0189','et_ocs_334_2026',paragraphs([189])).
et_provenance_page('c334_2026_et_0189','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',189,'teams_rooms_equipment_item_I','documented_item','14.3. Nos casos de atraso na instalação dos equipamentos (Item I), conforme item 12.3, a Contratada incorrerá em ajuste de pagamento de 0,5% (cinco décimos por cento) por dia útil de atraso, sobre o valor de fornecimento dos equipamentos não instalados.').
et_source_paragraph('et_ocs_334_2026',190,'14.4. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos não instalados, limitada a 30% (trinta por cento) do valor global do contrato.').
et_source_item('et_ocs_334_2026',190,'14.4').
et_source_location('et_ocs_334_2026',190,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0190','Anexo I – item 14.4','14.4. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos não instalados, limitada a 30% (trinta por cento) do valor global do contrato.').
clause_of('c334_2026_et_0190','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0190','et_ocs_334_2026',paragraphs([190])).
et_provenance_page('c334_2026_et_0190','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',190,'teams_rooms_equipment_item_I','documented_item','14.4. Após 30 (trinta) dias úteis de atraso, além do ajuste previsto no item anterior, aplicar-se- á glosa de 10% (dez por cento) sobre o valor de fornecimento dos equipamentos não instalados, limitada a 30% (trinta por cento) do valor global do contrato.').
et_source_paragraph('et_ocs_334_2026',191,'15. PENALIDADES').
et_source_item('et_ocs_334_2026',191,'15').
et_source_location('et_ocs_334_2026',191,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0191','Anexo I – item 15','15. PENALIDADES').
clause_of('c334_2026_et_0191','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0191','et_ocs_334_2026',paragraphs([191])).
et_provenance_page('c334_2026_et_0191','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',191,'teams_rooms_equipment_item_I','documented_item','15. PENALIDADES').
et_source_paragraph('et_ocs_334_2026',192,'15.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_334_2026',192,'15.1').
et_source_location('et_ocs_334_2026',192,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0192','Anexo I – item 15.1','15.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
clause_of('c334_2026_et_0192','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0192','et_ocs_334_2026',paragraphs([192])).
et_provenance_page('c334_2026_et_0192','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',192,'teams_rooms_equipment_item_I','documented_item','15.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais ou legais, bem como em caso de mora, sem motivo justificado, a Contratada ficará sujeita às seguintes penalidades:').
et_source_paragraph('et_ocs_334_2026',193,'15.1.1. Advertência;').
et_source_item('et_ocs_334_2026',193,'15.1.1').
et_source_location('et_ocs_334_2026',193,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0193','Anexo I – item 15.1.1','15.1.1. Advertência;').
clause_of('c334_2026_et_0193','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0193','et_ocs_334_2026',paragraphs([193])).
et_provenance_page('c334_2026_et_0193','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',193,'teams_rooms_equipment_item_I','documented_item','15.1.1. Advertência;').
et_source_paragraph('et_ocs_334_2026',194,'15.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais;').
et_source_item('et_ocs_334_2026',194,'15.1.2').
et_source_location('et_ocs_334_2026',194,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0194','Anexo I – item 15.1.2','15.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais;').
clause_of('c334_2026_et_0194','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0194','et_ocs_334_2026',paragraphs([194])).
et_provenance_page('c334_2026_et_0194','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',194,'teams_rooms_equipment_item_I','documented_item','15.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor Global do respectivo Contrato, para o descumprimento de quaisquer obrigações contratuais;').
et_source_paragraph('et_ocs_334_2026',195,'15.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos.').
et_source_item('et_ocs_334_2026',195,'15.1.3').
et_source_location('et_ocs_334_2026',195,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0195','Anexo I – item 15.1.3','15.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos.').
clause_of('c334_2026_et_0195','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0195','et_ocs_334_2026',paragraphs([195])).
et_provenance_page('c334_2026_et_0195','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',195,'teams_rooms_equipment_item_I','documented_item','15.1.3. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES por até 2 (dois) anos.').
et_source_paragraph('et_ocs_334_2026',196,'15.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
et_source_item('et_ocs_334_2026',196,'15.2').
et_source_location('et_ocs_334_2026',196,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0196','Anexo I – item 15.2','15.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
clause_of('c334_2026_et_0196','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0196','et_ocs_334_2026',paragraphs([196])).
et_provenance_page('c334_2026_et_0196','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',196,'teams_rooms_equipment_item_I','documented_item','15.2. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do respectivo Contrato;').
et_source_paragraph('et_ocs_334_2026',197,'15.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_item('et_ocs_334_2026',197,'15.3').
et_source_location('et_ocs_334_2026',197,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0197','Anexo I – item 15.3','15.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa.').
clause_of('c334_2026_et_0197','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0197','et_ocs_334_2026',paragraphs([197])).
et_provenance_page('c334_2026_et_0197','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',197,'teams_rooms_equipment_item_I','documented_item','15.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à Contratada o contraditório e a ampla defesa.').
et_source_paragraph('et_ocs_334_2026',198,'15.4. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
et_source_item('et_ocs_334_2026',198,'15.4').
et_source_location('et_ocs_334_2026',198,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0198','Anexo I – item 15.4','15.4. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
clause_of('c334_2026_et_0198','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0198','et_ocs_334_2026',paragraphs([198])).
et_provenance_page('c334_2026_et_0198','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',198,'teams_rooms_equipment_item_I','documented_item','15.4. Em caso de descumprimento de qualquer das obrigações decorrentes da garantia dos equipamentos, a Contratada estará sujeita à abertura de Processo Administrativo Punitivo e à aplicação das penalidades cabíveis mesmo após o término da vigência contratual.').
et_source_paragraph('et_ocs_334_2026',199,'16. PRAZO DE VIGÊNCIA DOS CONTRATOS').
et_source_item('et_ocs_334_2026',199,'16').
et_source_location('et_ocs_334_2026',199,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0199','Anexo I – item 16','16. PRAZO DE VIGÊNCIA DOS CONTRATOS').
clause_of('c334_2026_et_0199','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0199','et_ocs_334_2026',paragraphs([199])).
et_provenance_page('c334_2026_et_0199','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',199,'teams_rooms_equipment_item_I','documented_item','16. PRAZO DE VIGÊNCIA DOS CONTRATOS').
et_source_paragraph('et_ocs_334_2026',200,'16.1. O prazo de vigência do contrato observará a natureza específica de cada item e será definido da seguinte forma:').
et_source_item('et_ocs_334_2026',200,'16.1').
et_source_location('et_ocs_334_2026',200,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0200','Anexo I – item 16.1','16.1. O prazo de vigência do contrato observará a natureza específica de cada item e será definido da seguinte forma:').
clause_of('c334_2026_et_0200','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0200','et_ocs_334_2026',paragraphs([200])).
et_provenance_page('c334_2026_et_0200','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',200,'teams_rooms_equipment_item_I','documented_item','16.1. O prazo de vigência do contrato observará a natureza específica de cada item e será definido da seguinte forma:').
et_source_paragraph('et_ocs_334_2026',201,'16.1.1. Para o Item I (Equipamentos e Serviços):').
et_source_item('et_ocs_334_2026',201,'16.1.1').
et_source_location('et_ocs_334_2026',201,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0201','Anexo I – item 16.1.1','16.1.1. Para o Item I (Equipamentos e Serviços):').
clause_of('c334_2026_et_0201','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0201','et_ocs_334_2026',paragraphs([201])).
et_provenance_page('c334_2026_et_0201','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',201,'teams_rooms_equipment_item_I','documented_item','16.1.1. Para o Item I (Equipamentos e Serviços):').
et_source_paragraph('et_ocs_334_2026',202,'16.1.1.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura. Este prazo destina-se à entrega, instalação, configuração, e aceite de todos os equipamentos, bem como ao processamento dos pagamentos devidos. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',202,'16.1.1.1').
et_source_location('et_ocs_334_2026',202,pages([34])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0202','Anexo I – item 16.1.1.1','16.1.1.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura. Este prazo destina-se à entrega, instalação, configuração, e aceite de todos os equipamentos, bem como ao processamento dos pagamentos devidos. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0202','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0202','et_ocs_334_2026',paragraphs([202])).
et_provenance_page('c334_2026_et_0202','et_ocs_334_2026',pages([34])).
et_specification('et_ocs_334_2026',202,'teams_rooms_equipment_item_I','documented_item','16.1.1.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura. Este prazo destina-se à entrega, instalação, configuração, e aceite de todos os equipamentos, bem como ao processamento dos pagamentos devidos. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',203,'16.1.2. Para o Item II (Licenciamento de Software):').
et_source_item('et_ocs_334_2026',203,'16.1.2').
et_source_location('et_ocs_334_2026',203,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0203','Anexo I – item 16.1.2','16.1.2. Para o Item II (Licenciamento de Software):').
clause_of('c334_2026_et_0203','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0203','et_ocs_334_2026',paragraphs([203])).
et_provenance_page('c334_2026_et_0203','et_ocs_334_2026',pages([35])).
et_tender_requirement('et_ocs_334_2026',203,'16.1.2. Para o Item II (Licenciamento de Software):').
et_source_paragraph('et_ocs_334_2026',204,'16.1.2.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura.').
et_source_item('et_ocs_334_2026',204,'16.1.2.1').
et_source_location('et_ocs_334_2026',204,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0204','Anexo I – item 16.1.2.1','16.1.2.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura.').
clause_of('c334_2026_et_0204','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0204','et_ocs_334_2026',paragraphs([204])).
et_provenance_page('c334_2026_et_0204','et_ocs_334_2026',pages([35])).
et_tender_requirement('et_ocs_334_2026',204,'16.1.2.1. O prazo de vigência do contrato será de 12 (doze) meses, contados a partir da data de assinatura.').
et_source_paragraph('et_ocs_334_2026',205,'16.1.2.2. O contrato poderá ser prorrogado, para este item, por até 24 (vinte e quatro) meses, a critério do BNDES.').
et_source_item('et_ocs_334_2026',205,'16.1.2.2').
et_source_location('et_ocs_334_2026',205,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0205','Anexo I – item 16.1.2.2','16.1.2.2. O contrato poderá ser prorrogado, para este item, por até 24 (vinte e quatro) meses, a critério do BNDES.').
clause_of('c334_2026_et_0205','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0205','et_ocs_334_2026',paragraphs([205])).
et_provenance_page('c334_2026_et_0205','et_ocs_334_2026',pages([35])).
et_tender_requirement('et_ocs_334_2026',205,'16.1.2.2. O contrato poderá ser prorrogado, para este item, por até 24 (vinte e quatro) meses, a critério do BNDES.').
et_source_paragraph('et_ocs_334_2026',206,'16.2. Da Garantia Técnica:').
et_source_item('et_ocs_334_2026',206,'16.2').
et_source_location('et_ocs_334_2026',206,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0206','Anexo I – item 16.2','16.2. Da Garantia Técnica:').
clause_of('c334_2026_et_0206','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0206','et_ocs_334_2026',paragraphs([206])).
et_provenance_page('c334_2026_et_0206','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',206,'teams_rooms_equipment_item_I','documented_item','16.2. Da Garantia Técnica:').
et_source_paragraph('et_ocs_334_2026',207,'16.2.1. O encerramento da vigência estipulada no item 16.1 não exime a Contratada para o Item I da obrigação de prestar a Garantia Técnica "on-site" pelo período integral de 60 (sessenta) meses, a partir do Termo de Recebimento Provisório, devendo a Contratada manter os canais de atendimento e os níveis de serviço (SLA) ativos durante todo esse período.').
et_source_item('et_ocs_334_2026',207,'16.2.1').
et_source_location('et_ocs_334_2026',207,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0207','Anexo I – item 16.2.1','16.2.1. O encerramento da vigência estipulada no item 16.1 não exime a Contratada para o Item I da obrigação de prestar a Garantia Técnica "on-site" pelo período integral de 60 (sessenta) meses, a partir do Termo de Recebimento Provisório, devendo a Contratada manter os canais de atendimento e os níveis de serviço (SLA) ativos durante todo esse período.').
clause_of('c334_2026_et_0207','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0207','et_ocs_334_2026',paragraphs([207])).
et_provenance_page('c334_2026_et_0207','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',207,'teams_rooms_equipment_item_I','documented_item','16.2.1. O encerramento da vigência estipulada no item 16.1 não exime a Contratada para o Item I da obrigação de prestar a Garantia Técnica "on-site" pelo período integral de 60 (sessenta) meses, a partir do Termo de Recebimento Provisório, devendo a Contratada manter os canais de atendimento e os níveis de serviço (SLA) ativos durante todo esse período.').
et_source_paragraph('et_ocs_334_2026',208,'17. GARANTIA CONTRATUAL').
et_source_item('et_ocs_334_2026',208,'17').
et_source_location('et_ocs_334_2026',208,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0208','Anexo I – item 17','17. GARANTIA CONTRATUAL').
clause_of('c334_2026_et_0208','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0208','et_ocs_334_2026',paragraphs([208])).
et_provenance_page('c334_2026_et_0208','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',208,'teams_rooms_equipment_item_I','documented_item','17. GARANTIA CONTRATUAL').
et_source_paragraph('et_ocs_334_2026',209,'17.1. Para o Item I, será exigida garantia contratual em 5% (cinco por cento) sobre o valor global do contrato, nos moldes do art. 70 da Lei nº 13.303/2016. Esta garantia visa assegurar o cumprimento de todas as obrigações contratuais, inclusive eventuais multas e indenizações.').
et_source_item('et_ocs_334_2026',209,'17.1').
et_source_location('et_ocs_334_2026',209,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0209','Anexo I – item 17.1','17.1. Para o Item I, será exigida garantia contratual em 5% (cinco por cento) sobre o valor global do contrato, nos moldes do art. 70 da Lei nº 13.303/2016. Esta garantia visa assegurar o cumprimento de todas as obrigações contratuais, inclusive eventuais multas e indenizações.').
clause_of('c334_2026_et_0209','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0209','et_ocs_334_2026',paragraphs([209])).
et_provenance_page('c334_2026_et_0209','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',209,'teams_rooms_equipment_item_I','documented_item','17.1. Para o Item I, será exigida garantia contratual em 5% (cinco por cento) sobre o valor global do contrato, nos moldes do art. 70 da Lei nº 13.303/2016. Esta garantia visa assegurar o cumprimento de todas as obrigações contratuais, inclusive eventuais multas e indenizações.').
et_source_paragraph('et_ocs_334_2026',210,'17.2. Para o Item II, considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES).').
et_source_item('et_ocs_334_2026',210,'17.2').
et_source_location('et_ocs_334_2026',210,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0210','Anexo I – item 17.2','17.2. Para o Item II, considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES).').
clause_of('c334_2026_et_0210','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0210','et_ocs_334_2026',paragraphs([210])).
et_provenance_page('c334_2026_et_0210','et_ocs_334_2026',pages([35])).
et_tender_requirement('et_ocs_334_2026',210,'17.2. Para o Item II, considerando os custos associados à emissão e gestão da garantia contratual e o valor global do contrato, é dispensada apresentação de garantia contratual, conforme estabelecido no inciso I do artigo 103 do Regulamento de Licitações e Contratos das Empresas Integrantes do Sistema BNDES (Resolução CA nº 02/2025 - BNDES).').
et_source_paragraph('et_ocs_334_2026',211,'18. VALOR ESTIMADO').
et_source_item('et_ocs_334_2026',211,'18').
et_source_location('et_ocs_334_2026',211,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0211','Anexo I – item 18','18. VALOR ESTIMADO').
clause_of('c334_2026_et_0211','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0211','et_ocs_334_2026',paragraphs([211])).
et_provenance_page('c334_2026_et_0211','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',211,'teams_rooms_equipment_item_I','documented_item','18. VALOR ESTIMADO').
et_source_paragraph('et_ocs_334_2026',212,'18.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON. Prazo Valor Qtd Subtotal (meses) Unitário Item I a. Solução MTR Completa (Kit), incluindo instalação, 85 R$ 43.416,49 R$ 3.690.401,65 garantia e treinamento b. Microfone de expansão 32 R$ 2.625,23 R$ 84.007,36 Item II c. Licenças MTR Pro (12 meses) 87 12 R$ 238,42 R$ 248.910,48 Total Geral R$ 4.023.319,49').
et_source_item('et_ocs_334_2026',212,'18.1').
et_source_location('et_ocs_334_2026',212,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0212','Anexo I – item 18.1','18.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON. Prazo Valor Qtd Subtotal (meses) Unitário Item I a. Solução MTR Completa (Kit), incluindo instalação, 85 R$ 43.416,49 R$ 3.690.401,65 garantia e treinamento b. Microfone de expansão 32 R$ 2.625,23 R$ 84.007,36 Item II c. Licenças MTR Pro (12 meses) 87 12 R$ 238,42 R$ 248.910,48 Total Geral R$ 4.023.319,49').
clause_of('c334_2026_et_0212','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0212','et_ocs_334_2026',paragraphs([212])).
et_provenance_page('c334_2026_et_0212','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',212,'teams_rooms_equipment_item_I','documented_item','18.1. O valor estimado da presente contratação foi definido após pesquisa de preço realizada pela ATI/DEGAT/GCON. Prazo Valor Qtd Subtotal (meses) Unitário Item I a. Solução MTR Completa (Kit), incluindo instalação, 85 R$ 43.416,49 R$ 3.690.401,65 garantia e treinamento b. Microfone de expansão 32 R$ 2.625,23 R$ 84.007,36 Item II c. Licenças MTR Pro (12 meses) 87 12 R$ 238,42 R$ 248.910,48 Total Geral R$ 4.023.319,49').
et_source_paragraph('et_ocs_334_2026',213,'19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_334_2026',213,'19').
et_source_location('et_ocs_334_2026',213,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0213','Anexo I – item 19','19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c334_2026_et_0213','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0213','et_ocs_334_2026',paragraphs([213])).
et_provenance_page('c334_2026_et_0213','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',213,'teams_rooms_equipment_item_I','documented_item','19. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_paragraph('et_ocs_334_2026',214,'19.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
et_source_item('et_ocs_334_2026',214,'19.1').
et_source_location('et_ocs_334_2026',214,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0214','Anexo I – item 19.1','19.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
clause_of('c334_2026_et_0214','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0214','et_ocs_334_2026',paragraphs([214])).
et_provenance_page('c334_2026_et_0214','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',214,'teams_rooms_equipment_item_I','documented_item','19.1. Caberá à Contratada cumprir as disposições regulamentares pertinentes a essas especificações técnicas, ficando ainda responsável, além de outras obrigações estipuladas no respectivo Contrato, por:').
et_source_paragraph('et_ocs_334_2026',215,'19.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_334_2026',215,'19.1.1').
et_source_location('et_ocs_334_2026',215,pages([35])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0215','Anexo I – item 19.1.1','19.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c334_2026_et_0215','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0215','et_ocs_334_2026',paragraphs([215])).
et_provenance_page('c334_2026_et_0215','et_ocs_334_2026',pages([35])).
et_specification('et_ocs_334_2026',215,'teams_rooms_equipment_item_I','documented_item','19.1.1. Indicar um profissional para a função de preposto da Contratada, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigações contratuais, e para participar de reuniões de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_paragraph('et_ocs_334_2026',216,'19.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_source_item('et_ocs_334_2026',216,'19.1.2').
et_source_location('et_ocs_334_2026',216,pages([35,36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0216','Anexo I – item 19.1.2','19.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
clause_of('c334_2026_et_0216','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0216','et_ocs_334_2026',paragraphs([216])).
et_provenance_page('c334_2026_et_0216','et_ocs_334_2026',pages([35,36])).
et_specification('et_ocs_334_2026',216,'teams_rooms_equipment_item_I','documented_item','19.1.2. Responder, em relação aos seus profissionais, por todas as despesas decorrentes da execução dos serviços, tais como: salários, seguros de acidente, taxas, impostos, Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT contribuições, indenizações, vales-refeição, vales-transporte e outras que porventura venham a ser criadas e exigidas pelo Poder Público ou no instrumento coletivo da categoria.').
et_source_paragraph('et_ocs_334_2026',217,'19.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_source_item('et_ocs_334_2026',217,'19.1.3').
et_source_location('et_ocs_334_2026',217,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0217','Anexo I – item 19.1.3','19.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
clause_of('c334_2026_et_0217','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0217','et_ocs_334_2026',paragraphs([217])).
et_provenance_page('c334_2026_et_0217','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',217,'teams_rooms_equipment_item_I','documented_item','19.1.3. Ser responsável por quaisquer encargos de natureza civil, tributária, comercial, trabalhista ou previdenciária, decorrentes da execução dos serviços contratados, cumprindo ao BNDES, tão somente, o pagamento do preço na forma ajustada.').
et_source_paragraph('et_ocs_334_2026',218,'19.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
et_source_item('et_ocs_334_2026',218,'19.1.4').
et_source_location('et_ocs_334_2026',218,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0218','Anexo I – item 19.1.4','19.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
clause_of('c334_2026_et_0218','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0218','et_ocs_334_2026',paragraphs([218])).
et_provenance_page('c334_2026_et_0218','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',218,'teams_rooms_equipment_item_I','documented_item','19.1.4. Responder pelos danos comprovadamente causados à Administração ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto, quer sejam ocasionados por materiais, equipamentos ou mão-de-obra, em toda a área envolvida na execução dos serviços, bem como por erros ou falhas na execução ou administração dos serviços pertinentes ao objeto do contrato. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da Contratada.').
et_source_paragraph('et_ocs_334_2026',219,'19.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
et_source_item('et_ocs_334_2026',219,'19.1.5').
et_source_location('et_ocs_334_2026',219,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0219','Anexo I – item 19.1.5','19.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
clause_of('c334_2026_et_0219','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0219','et_ocs_334_2026',paragraphs([219])).
et_provenance_page('c334_2026_et_0219','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',219,'teams_rooms_equipment_item_I','documented_item','19.1.5. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a terceiros a responsabilidade por problemas ou falhas, não estando vedada a continuidade do Contrato se sobrevier regular reorganização societária, tal como cisão, incorporação ou fusão.').
et_source_paragraph('et_ocs_334_2026',220,'19.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_source_item('et_ocs_334_2026',220,'19.1.6').
et_source_location('et_ocs_334_2026',220,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0220','Anexo I – item 19.1.6','19.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
clause_of('c334_2026_et_0220','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0220','et_ocs_334_2026',paragraphs([220])).
et_provenance_page('c334_2026_et_0220','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',220,'teams_rooms_equipment_item_I','documented_item','19.1.6. Atender prontamente quaisquer exigências do representante do BNDES, no que diz respeito às suas necessidades.').
et_source_paragraph('et_ocs_334_2026',221,'19.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_item('et_ocs_334_2026',221,'19.1.7').
et_source_location('et_ocs_334_2026',221,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0221','Anexo I – item 19.1.7','19.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c334_2026_et_0221','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0221','et_ocs_334_2026',paragraphs([221])).
et_provenance_page('c334_2026_et_0221','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',221,'teams_rooms_equipment_item_I','documented_item','19.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_paragraph('et_ocs_334_2026',222,'19.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
et_source_item('et_ocs_334_2026',222,'19.1.8').
et_source_location('et_ocs_334_2026',222,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0222','Anexo I – item 19.1.8','19.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
clause_of('c334_2026_et_0222','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0222','et_ocs_334_2026',paragraphs([222])).
et_provenance_page('c334_2026_et_0222','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',222,'teams_rooms_equipment_item_I','documented_item','19.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização do Contrato.').
et_source_paragraph('et_ocs_334_2026',223,'19.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
et_source_item('et_ocs_334_2026',223,'19.1.9').
et_source_location('et_ocs_334_2026',223,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0223','Anexo I – item 19.1.9','19.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
clause_of('c334_2026_et_0223','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0223','et_ocs_334_2026',paragraphs([223])).
et_provenance_page('c334_2026_et_0223','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',223,'teams_rooms_equipment_item_I','documented_item','19.1.9. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido nestas Especificações Técnicas.').
et_source_paragraph('et_ocs_334_2026',224,'19.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_source_item('et_ocs_334_2026',224,'19.1.10').
et_source_location('et_ocs_334_2026',224,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0224','Anexo I – item 19.1.10','19.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
clause_of('c334_2026_et_0224','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0224','et_ocs_334_2026',paragraphs([224])).
et_provenance_page('c334_2026_et_0224','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',224,'teams_rooms_equipment_item_I','documented_item','19.1.10. Limitar o acesso às informações aos seus gerentes, diretores e outros profissionais que estejam desempenhando ou supervisionando os trabalhos decorrentes do Contrato.').
et_source_paragraph('et_ocs_334_2026',225,'19.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_source_item('et_ocs_334_2026',225,'19.1.11').
et_source_location('et_ocs_334_2026',225,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0225','Anexo I – item 19.1.11','19.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
clause_of('c334_2026_et_0225','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0225','et_ocs_334_2026',paragraphs([225])).
et_provenance_page('c334_2026_et_0225','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',225,'teams_rooms_equipment_item_I','documented_item','19.1.11. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais e demais informações, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude desta contratação, bem como a respeito da execução e resultados obtidos no Contrato, inclusive após o término do seu prazo de vigência, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e privados, e não divulgar ou utilizar quaisquer informações do BNDES junto a terceiros, das quais possa tomar conhecimento durante a execução do Contrato.').
et_source_paragraph('et_ocs_334_2026',226,'19.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_source_item('et_ocs_334_2026',226,'19.1.12').
et_source_location('et_ocs_334_2026',226,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0226','Anexo I – item 19.1.12','19.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
clause_of('c334_2026_et_0226','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0226','et_ocs_334_2026',paragraphs([226])).
et_provenance_page('c334_2026_et_0226','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',226,'teams_rooms_equipment_item_I','documented_item','19.1.12. Notificar prontamente ao BNDES qualquer divulgação ou uso não autorizado de informações que porventura tomar conhecimento, adotando todas as medidas recomendadas pelo BNDES para remediar qualquer divulgação ou uso.').
et_source_paragraph('et_ocs_334_2026',227,'19.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_source_item('et_ocs_334_2026',227,'19.1.13').
et_source_location('et_ocs_334_2026',227,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0227','Anexo I – item 19.1.13','19.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
clause_of('c334_2026_et_0227','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0227','et_ocs_334_2026',paragraphs([227])).
et_provenance_page('c334_2026_et_0227','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',227,'teams_rooms_equipment_item_I','documented_item','19.1.13. Informar ao BNDES toda e qualquer irregularidade observada no curso da execução contratual. Não usar, copiar, duplicar ou de alguma outra forma reproduzir ou reter todas ou quaisquer informações do BNDES, exceto se autorizada previamente, por escrito, pelo BNDES. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço.').
et_source_paragraph('et_ocs_334_2026',228,'19.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES.').
et_source_item('et_ocs_334_2026',228,'19.1.14').
et_source_location('et_ocs_334_2026',228,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0228','Anexo I – item 19.1.14','19.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES.').
clause_of('c334_2026_et_0228','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0228','et_ocs_334_2026',paragraphs([228])).
et_provenance_page('c334_2026_et_0228','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',228,'teams_rooms_equipment_item_I','documented_item','19.1.14. Identificar seus funcionários e informar os horários em que estes efetuarão serviços no BNDES.').
et_source_paragraph('et_ocs_334_2026',229,'19.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
et_source_item('et_ocs_334_2026',229,'19.1.15').
et_source_location('et_ocs_334_2026',229,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0229','Anexo I – item 19.1.15','19.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
clause_of('c334_2026_et_0229','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0229','et_ocs_334_2026',paragraphs([229])).
et_provenance_page('c334_2026_et_0229','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',229,'teams_rooms_equipment_item_I','documented_item','19.1.15. Garantir que as pessoas com acesso a qualquer parte das informações do BNDES estejam cientes de sua natureza sigilosa e da obrigação relacionada a este fato.').
et_source_paragraph('et_ocs_334_2026',230,'19.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',230,'19.1.16').
et_source_location('et_ocs_334_2026',230,pages([36])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0230','Anexo I – item 19.1.16','19.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0230','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0230','et_ocs_334_2026',paragraphs([230])).
et_provenance_page('c334_2026_et_0230','et_ocs_334_2026',pages([36])).
et_specification('et_ocs_334_2026',230,'teams_rooms_equipment_item_I','documented_item','19.1.16. Manter, durante a vigência do Contrato, todas as condições exigidas na ocasião da contratação, comprovando-as sempre que solicitado pelo BNDES. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_paragraph('et_ocs_334_2026',231,'19.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_source_item('et_ocs_334_2026',231,'19.1.17').
et_source_location('et_ocs_334_2026',231,pages([37])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0231','Anexo I – item 19.1.17','19.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
clause_of('c334_2026_et_0231','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0231','et_ocs_334_2026',paragraphs([231])).
et_provenance_page('c334_2026_et_0231','et_ocs_334_2026',pages([37])).
et_specification('et_ocs_334_2026',231,'teams_rooms_equipment_item_I','documented_item','19.1.17. Cumprir, durante a execução do Contrato, as leis federais, estaduais e municipais vigentes ou que entrarem em vigor, sendo a única responsável pelas infrações cometidas, convencionando-se, desde já, que o BNDES poderá descontar de qualquer crédito da Contratada a importância correspondente a eventuais pagamentos desta natureza que venha efetuar por imposição legal.').
et_source_paragraph('et_ocs_334_2026',232,'19.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
et_source_item('et_ocs_334_2026',232,'19.1.18').
et_source_location('et_ocs_334_2026',232,pages([37])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0232','Anexo I – item 19.1.18','19.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
clause_of('c334_2026_et_0232','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0232','et_ocs_334_2026',paragraphs([232])).
et_provenance_page('c334_2026_et_0232','et_ocs_334_2026',pages([37])).
et_specification('et_ocs_334_2026',232,'teams_rooms_equipment_item_I','documented_item','19.1.18. Impedir a participação, direta ou indireta, de empregado ou dirigente do BNDES e suas subsidiárias na execução do objeto do Contrato.').
et_source_paragraph('et_ocs_334_2026',233,'19.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_source_item('et_ocs_334_2026',233,'19.1.19').
et_source_location('et_ocs_334_2026',233,pages([37])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0233','Anexo I – item 19.1.19','19.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c334_2026_et_0233','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0233','et_ocs_334_2026',paragraphs([233])).
et_provenance_page('c334_2026_et_0233','et_ocs_334_2026',pages([37])).
et_specification('et_ocs_334_2026',233,'teams_rooms_equipment_item_I','documented_item','19.1.19. Adotar, sempre que cabível, na execução do Contrato, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
et_source_paragraph('et_ocs_334_2026',234,'19.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_source_item('et_ocs_334_2026',234,'19.1.20').
et_source_location('et_ocs_334_2026',234,pages([37])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0234','Anexo I – item 19.1.20','19.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
clause_of('c334_2026_et_0234','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0234','et_ocs_334_2026',paragraphs([234])).
et_provenance_page('c334_2026_et_0234','et_ocs_334_2026',pages([37])).
et_specification('et_ocs_334_2026',234,'teams_rooms_equipment_item_I','documented_item','19.1.20. Responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos seus profissionais alocados na execução do Contrato, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES.').
et_source_paragraph('et_ocs_334_2026',235,'19.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_source_item('et_ocs_334_2026',235,'19.1.21').
et_source_location('et_ocs_334_2026',235,pages([37])).
contract_clause('contrato_ocs_334_2026','c334_2026_et_0235','Anexo I – item 19.1.21','19.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
clause_of('c334_2026_et_0235','contrato_ocs_334_2026').
et_provenance('c334_2026_et_0235','et_ocs_334_2026',paragraphs([235])).
et_provenance_page('c334_2026_et_0235','et_ocs_334_2026',pages([37])).
et_specification('et_ocs_334_2026',235,'teams_rooms_equipment_item_I','documented_item','19.1.21. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços. Elaborado por: Revisado por: Elton Martins Levita José Nogueira D’Almeida Junior Analista de Sistemas ATI/DESET/GEAT Coordenador ATI/DESET/GEAT').
et_document_link('et_ocs_334_2026','contrato_ocs_334_2026','c334_2026_main_0004').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de solução Microsoft Teams Room, abrangendo o fornecimento de kits de videoconferência certificados e serviços correlatos de instalação, configuração e garantia estendida, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 016/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c334_2026_norm_0001','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0001','doc_ocs_334_2026',paragraphs([4])).
contract_provenance_page('c334_2026_norm_0001','doc_ocs_334_2026',pages([1])).
document_unit_parent('c334_2026_norm_0001','c334_2026_main_0004').
action_type('supply_it_equipment').
action_label('supply_it_equipment','supply it equipment').
contract_legal_relation('c334_2026_norm_0001','duty_to_act','c334_2026_provider','supply_it_equipment','none','general').
contract_action_target('c334_2026_norm_0001','supply_it_equipment','customer_it_equipment').
instance_of('c334_2026_lm_0001','duty_to_act').
instance_of('c334_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0001','c334_2026_norm_0001').
legal_moment_bearer('c334_2026_lm_0001','c334_2026_provider').
legal_moment_action('c334_2026_lm_0001','supply_it_equipment').
legal_moment_condition('c334_2026_lm_0001','none').
legal_moment_part_of_agreement('c334_2026_lm_0001','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0001','duty_to_act','c334_2026_provider','supply_it_equipment').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0002','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto o fornecimento de solução Microsoft Teams Room, abrangendo o fornecimento de kits de videoconferência certificados e serviços correlatos de instalação, configuração e garantia estendida, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 016/2026 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c334_2026_norm_0002','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0002','doc_ocs_334_2026',paragraphs([4])).
contract_provenance_page('c334_2026_norm_0002','doc_ocs_334_2026',pages([1])).
document_unit_parent('c334_2026_norm_0002','c334_2026_main_0004').
action_type('install_and_configure_equipment').
action_label('install_and_configure_equipment','install and configure equipment').
contract_legal_relation('c334_2026_norm_0002','duty_to_act','c334_2026_provider','install_and_configure_equipment','none','general').
contract_action_target('c334_2026_norm_0002','install_and_configure_equipment','customer_it_equipment').
instance_of('c334_2026_lm_0002','duty_to_act').
instance_of('c334_2026_lm_0002','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0002','c334_2026_norm_0002').
legal_moment_bearer('c334_2026_lm_0002','c334_2026_provider').
legal_moment_action('c334_2026_lm_0002','install_and_configure_equipment').
legal_moment_condition('c334_2026_lm_0002','none').
legal_moment_part_of_agreement('c334_2026_lm_0002','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0002','duty_to_act','c334_2026_provider','install_and_configure_equipment').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0003','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c334_2026_norm_0003','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0003','doc_ocs_334_2026',paragraphs([7])).
contract_provenance_page('c334_2026_norm_0003','doc_ocs_334_2026',pages([2])).
document_unit_parent('c334_2026_norm_0003','c334_2026_main_0007').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c334_2026_norm_0003','duty_to_act','c334_2026_provider','meet_contract_service_levels','none','general').
contract_action_target('c334_2026_norm_0003','meet_contract_service_levels','contracted_scope').
instance_of('c334_2026_lm_0003','duty_to_act').
instance_of('c334_2026_lm_0003','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0003','c334_2026_norm_0003').
legal_moment_bearer('c334_2026_lm_0003','c334_2026_provider').
legal_moment_action('c334_2026_lm_0003','meet_contract_service_levels').
legal_moment_condition('c334_2026_lm_0003','none').
legal_moment_part_of_agreement('c334_2026_lm_0003','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0003','duty_to_act','c334_2026_provider','meet_contract_service_levels').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0004','CLÁUSULA OITAVA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcela única, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c334_2026_norm_0004','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0004','doc_ocs_334_2026',paragraphs([18])).
contract_provenance_page('c334_2026_norm_0004','doc_ocs_334_2026',pages([3])).
document_unit_parent('c334_2026_norm_0004','c334_2026_main_0018').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c334_2026_norm_0004','duty_to_act','c334_2026_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c334_2026_norm_0004','pay_contract_price','contract_price').
instance_of('c334_2026_lm_0004','duty_to_act').
instance_of('c334_2026_lm_0004','sc_burden_or_lack').
legal_moment_source('c334_2026_lm_0004','c334_2026_norm_0004').
legal_moment_bearer('c334_2026_lm_0004','c334_2026_customer').
legal_moment_action('c334_2026_lm_0004','pay_contract_price').
legal_moment_condition('c334_2026_lm_0004','after_contract_performance').
legal_moment_part_of_agreement('c334_2026_lm_0004','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0005','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c334_2026_norm_0005','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0005','doc_ocs_334_2026',paragraphs([93])).
contract_provenance_page('c334_2026_norm_0005','doc_ocs_334_2026',pages([10])).
document_unit_parent('c334_2026_norm_0005','c334_2026_main_0093').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c334_2026_norm_0005','duty_to_act','c334_2026_provider','maintain_qualification_requirements','none','general').
contract_action_target('c334_2026_norm_0005','maintain_qualification_requirements','qualification_requirements').
instance_of('c334_2026_lm_0005','duty_to_act').
instance_of('c334_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0005','c334_2026_norm_0005').
legal_moment_bearer('c334_2026_lm_0005','c334_2026_provider').
legal_moment_action('c334_2026_lm_0005','maintain_qualification_requirements').
legal_moment_condition('c334_2026_lm_0005','none').
legal_moment_part_of_agreement('c334_2026_lm_0005','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0005','duty_to_act','c334_2026_provider','maintain_qualification_requirements').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0006','CLÁUSULA DÉCIMA SEXTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, José Nogueira D’Almeida Junior, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GEAT, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c334_2026_norm_0006','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0006','doc_ocs_334_2026',paragraphs([161])).
contract_provenance_page('c334_2026_norm_0006','doc_ocs_334_2026',pages([17])).
document_unit_parent('c334_2026_norm_0006','c334_2026_main_0161').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c334_2026_norm_0006','right_to_action','c334_2026_customer','audit_contract_execution','none','general').
contract_action_target('c334_2026_norm_0006','audit_contract_execution','contract_execution').
instance_of('c334_2026_lm_0006','right_to_action').
instance_of('c334_2026_lm_0006','sc_entitlement').
legal_moment_source('c334_2026_lm_0006','c334_2026_norm_0006').
legal_moment_bearer('c334_2026_lm_0006','c334_2026_customer').
legal_moment_action('c334_2026_lm_0006','audit_contract_execution').
legal_moment_condition('c334_2026_lm_0006','none').
legal_moment_part_of_agreement('c334_2026_lm_0006','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0006','right_to_action','c334_2026_customer','audit_contract_execution').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0007','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c334_2026_norm_0007','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0007','doc_ocs_334_2026',paragraphs([128])).
contract_provenance_page('c334_2026_norm_0007','doc_ocs_334_2026',pages([13])).
document_unit_parent('c334_2026_norm_0007','c334_2026_main_0128').
action_type('access_confidential_information_without_written_authorization').
action_label('access_confidential_information_without_written_authorization','access confidential information without written authorization').
contract_legal_relation('c334_2026_norm_0007','duty_to_omit','c334_2026_provider','access_confidential_information_without_written_authorization','none','general').
contract_action_target('c334_2026_norm_0007','access_confidential_information_without_written_authorization','customer_confidential_information').
instance_of('c334_2026_lm_0007','duty_to_omit').
instance_of('c334_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0007','c334_2026_norm_0007').
legal_moment_bearer('c334_2026_lm_0007','c334_2026_provider').
legal_moment_action('c334_2026_lm_0007','access_confidential_information_without_written_authorization').
legal_moment_condition('c334_2026_lm_0007','none').
legal_moment_part_of_agreement('c334_2026_lm_0007','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0007','duty_to_omit','c334_2026_provider','access_confidential_information_without_written_authorization').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0008','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c334_2026_norm_0008','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0008','doc_ocs_334_2026',paragraphs([128])).
contract_provenance_page('c334_2026_norm_0008','doc_ocs_334_2026',pages([13])).
document_unit_parent('c334_2026_norm_0008','c334_2026_main_0128').
action_type('access_confidential_information').
action_label('access_confidential_information','access confidential information').
contract_legal_relation('c334_2026_norm_0008','permission_to_act','c334_2026_provider','access_confidential_information','subject_to_customer_approval','general').
contract_action_target('c334_2026_norm_0008','access_confidential_information','customer_confidential_information').
instance_of('c334_2026_lm_0008','permission_to_act').
instance_of('c334_2026_lm_0008','hsp_entitlement').
legal_moment_source('c334_2026_lm_0008','c334_2026_norm_0008').
legal_moment_bearer('c334_2026_lm_0008','c334_2026_provider').
legal_moment_action('c334_2026_lm_0008','access_confidential_information').
legal_moment_condition('c334_2026_lm_0008','subject_to_customer_approval').
legal_moment_part_of_agreement('c334_2026_lm_0008','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0009','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c334_2026_norm_0009','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0009','doc_ocs_334_2026',paragraphs([136])).
contract_provenance_page('c334_2026_norm_0009','doc_ocs_334_2026',pages([14])).
document_unit_parent('c334_2026_norm_0009','c334_2026_main_0136').
action_type('comply_with_signed_representative_confidentiality_term').
action_label('comply_with_signed_representative_confidentiality_term','comply with signed representative confidentiality term').
contract_legal_relation('c334_2026_norm_0009','duty_to_act','c334_2026_provider','comply_with_signed_representative_confidentiality_term','none','general').
contract_action_target('c334_2026_norm_0009','comply_with_signed_representative_confidentiality_term','representative_confidentiality_term').
instance_of('c334_2026_lm_0009','duty_to_act').
instance_of('c334_2026_lm_0009','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0009','c334_2026_norm_0009').
legal_moment_bearer('c334_2026_lm_0009','c334_2026_provider').
legal_moment_action('c334_2026_lm_0009','comply_with_signed_representative_confidentiality_term').
legal_moment_condition('c334_2026_lm_0009','none').
legal_moment_part_of_agreement('c334_2026_lm_0009','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0009','duty_to_act','c334_2026_provider','comply_with_signed_representative_confidentiality_term').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0010','CLÁUSULA DÉCIMA OITAVA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c334_2026_norm_0010','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0010','doc_ocs_334_2026',paragraphs([181])).
contract_provenance_page('c334_2026_norm_0010','doc_ocs_334_2026',pages([18])).
document_unit_parent('c334_2026_norm_0010','c334_2026_main_0181').
action_type('subcontract_contract_execution').
action_label('subcontract_contract_execution','subcontract contract execution').
contract_legal_relation('c334_2026_norm_0010','duty_to_omit','c334_2026_provider','subcontract_contract_execution','none','general').
contract_action_target('c334_2026_norm_0010','subcontract_contract_execution','contracted_scope').
instance_of('c334_2026_lm_0010','duty_to_omit').
instance_of('c334_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0010','c334_2026_norm_0010').
legal_moment_bearer('c334_2026_lm_0010','c334_2026_provider').
legal_moment_action('c334_2026_lm_0010','subcontract_contract_execution').
legal_moment_condition('c334_2026_lm_0010','none').
legal_moment_part_of_agreement('c334_2026_lm_0010','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0010','duty_to_omit','c334_2026_provider','subcontract_contract_execution').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0011','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c334_2026_norm_0011','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0011','doc_ocs_334_2026',paragraphs([111])).
contract_provenance_page('c334_2026_norm_0011','doc_ocs_334_2026',pages([11])).
document_unit_parent('c334_2026_norm_0011','c334_2026_main_0111').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
contract_legal_relation('c334_2026_norm_0011','duty_to_act','c334_2026_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c334_2026_norm_0011','return_customer_resources','customer_resources').
instance_of('c334_2026_lm_0011','duty_to_act').
instance_of('c334_2026_lm_0011','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0011','c334_2026_norm_0011').
legal_moment_bearer('c334_2026_lm_0011','c334_2026_provider').
legal_moment_action('c334_2026_lm_0011','return_customer_resources').
legal_moment_condition('c334_2026_lm_0011','at_contract_end_if_provided').
legal_moment_part_of_agreement('c334_2026_lm_0011','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0012','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c334_2026_norm_0012','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0012','doc_ocs_334_2026',paragraphs([111])).
contract_provenance_page('c334_2026_norm_0012','doc_ocs_334_2026',pages([11])).
document_unit_parent('c334_2026_norm_0012','c334_2026_main_0111').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
contract_legal_relation('c334_2026_norm_0012','duty_to_act','c334_2026_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c334_2026_norm_0012','revoke_professional_access_profiles','provider_staff_access_profiles').
instance_of('c334_2026_lm_0012','duty_to_act').
instance_of('c334_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0012','c334_2026_norm_0012').
legal_moment_bearer('c334_2026_lm_0012','c334_2026_provider').
legal_moment_action('c334_2026_lm_0012','revoke_professional_access_profiles').
legal_moment_condition('c334_2026_lm_0012','at_contract_end_if_existing').
legal_moment_part_of_agreement('c334_2026_lm_0012','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0013','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c334_2026_norm_0013','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0013','doc_ocs_334_2026',paragraphs([111])).
contract_provenance_page('c334_2026_norm_0013','doc_ocs_334_2026',pages([11])).
document_unit_parent('c334_2026_norm_0013','c334_2026_main_0111').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
contract_legal_relation('c334_2026_norm_0013','duty_to_act','c334_2026_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c334_2026_norm_0013','delete_professional_mailboxes','provider_staff_mailboxes').
instance_of('c334_2026_lm_0013','duty_to_act').
instance_of('c334_2026_lm_0013','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0013','c334_2026_norm_0013').
legal_moment_bearer('c334_2026_lm_0013','c334_2026_provider').
legal_moment_action('c334_2026_lm_0013','delete_professional_mailboxes').
legal_moment_condition('c334_2026_lm_0013','at_contract_end_if_existing').
legal_moment_part_of_agreement('c334_2026_lm_0013','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0014','CLÁUSULA DÉCIMA SEGUNDA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c334_2026_norm_0014','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0014','doc_ocs_334_2026',paragraphs([104])).
contract_provenance_page('c334_2026_norm_0014','doc_ocs_334_2026',pages([11])).
document_unit_parent('c334_2026_norm_0014','c334_2026_main_0104').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c334_2026_norm_0014','duty_to_act','c334_2026_provider','appoint_contract_representative','none','general').
contract_action_target('c334_2026_norm_0014','appoint_contract_representative','contract_execution').
instance_of('c334_2026_lm_0014','duty_to_act').
instance_of('c334_2026_lm_0014','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0014','c334_2026_norm_0014').
legal_moment_bearer('c334_2026_lm_0014','c334_2026_provider').
legal_moment_action('c334_2026_lm_0014','appoint_contract_representative').
legal_moment_condition('c334_2026_lm_0014','none').
legal_moment_part_of_agreement('c334_2026_lm_0014','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0014','duty_to_act','c334_2026_provider','appoint_contract_representative').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0015','CLÁUSULA DÉCIMA QUARTA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c334_2026_norm_0015','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0015','doc_ocs_334_2026',paragraphs([130])).
contract_provenance_page('c334_2026_norm_0015','doc_ocs_334_2026',pages([13])).
document_unit_parent('c334_2026_norm_0015','c334_2026_main_0130').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c334_2026_norm_0015','duty_to_act','c334_2026_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c334_2026_norm_0015','maintain_confidentiality','customer_confidential_information').
instance_of('c334_2026_lm_0015','duty_to_act').
instance_of('c334_2026_lm_0015','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0015','c334_2026_norm_0015').
legal_moment_bearer('c334_2026_lm_0015','c334_2026_provider').
legal_moment_action('c334_2026_lm_0015','maintain_confidentiality').
legal_moment_condition('c334_2026_lm_0015','if_accessed').
legal_moment_part_of_agreement('c334_2026_lm_0015','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0016','CLÁUSULA DÉCIMA QUINTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / I.Eventual','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c334_2026_norm_0016','contrato_ocs_334_2026').
contract_provenance('c334_2026_norm_0016','doc_ocs_334_2026',paragraphs([138])).
contract_provenance_page('c334_2026_norm_0016','doc_ocs_334_2026',pages([14])).
document_unit_parent('c334_2026_norm_0016','c334_2026_main_0138').
action_type('comply_with_data_protection_requirements').
action_label('comply_with_data_protection_requirements','comply with data protection requirements').
contract_legal_relation('c334_2026_norm_0016','duty_to_act','c334_2026_provider','comply_with_data_protection_requirements','if_processing_occurs','general').
contract_action_target('c334_2026_norm_0016','comply_with_data_protection_requirements','customer_personal_data').
instance_of('c334_2026_lm_0016','duty_to_act').
instance_of('c334_2026_lm_0016','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0016','c334_2026_norm_0016').
legal_moment_bearer('c334_2026_lm_0016','c334_2026_provider').
legal_moment_action('c334_2026_lm_0016','comply_with_data_protection_requirements').
legal_moment_condition('c334_2026_lm_0016','if_processing_occurs').
legal_moment_part_of_agreement('c334_2026_lm_0016','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0017','Anexo I – item 3.3.3','3.3.3. Este componente inclui, no mínimo: (i) serviços de instalação física (in loco) e configuração da solução no tenant do Microsoft 365 do BNDES; e (ii) serviços de garantia on- site de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
clause_of('c334_2026_norm_0017','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0017','et_ocs_334_2026',paragraphs([22])).
et_provenance_page('c334_2026_norm_0017','et_ocs_334_2026',pages([24])).
document_unit_parent('c334_2026_norm_0017','c334_2026_et_0022').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
et_legal_relation('c334_2026_norm_0017','duty_to_act','c334_2026_provider','perform_on_site_service','none','general').
et_action_target('c334_2026_norm_0017','perform_on_site_service','customer_facilities').
et_clause_scope('c334_2026_norm_0017','general').
instance_of('c334_2026_lm_0017','duty_to_act').
instance_of('c334_2026_lm_0017','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0017','c334_2026_norm_0017').
legal_moment_bearer('c334_2026_lm_0017','c334_2026_provider').
legal_moment_action('c334_2026_lm_0017','perform_on_site_service').
legal_moment_condition('c334_2026_lm_0017','none').
legal_moment_part_of_agreement('c334_2026_lm_0017','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0017','duty_to_act','c334_2026_provider','perform_on_site_service').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0018','Anexo I – item 3.3.3','3.3.3. Este componente inclui, no mínimo: (i) serviços de instalação física (in loco) e configuração da solução no tenant do Microsoft 365 do BNDES; e (ii) serviços de garantia on- site de 60 (sessenta) meses a partir da data de emissão do Termo de Recebimento Provisório.').
clause_of('c334_2026_norm_0018','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0018','et_ocs_334_2026',paragraphs([22])).
et_provenance_page('c334_2026_norm_0018','et_ocs_334_2026',pages([24])).
document_unit_parent('c334_2026_norm_0018','c334_2026_et_0022').
action_type('configure_solution_in_customer_tenant').
action_label('configure_solution_in_customer_tenant','configure solution in customer tenant').
et_legal_relation('c334_2026_norm_0018','duty_to_act','c334_2026_provider','configure_solution_in_customer_tenant','none','general').
et_action_target('c334_2026_norm_0018','configure_solution_in_customer_tenant','customer_microsoft_365_tenant').
et_clause_scope('c334_2026_norm_0018','general').
instance_of('c334_2026_lm_0018','duty_to_act').
instance_of('c334_2026_lm_0018','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0018','c334_2026_norm_0018').
legal_moment_bearer('c334_2026_lm_0018','c334_2026_provider').
legal_moment_action('c334_2026_lm_0018','configure_solution_in_customer_tenant').
legal_moment_condition('c334_2026_lm_0018','none').
legal_moment_part_of_agreement('c334_2026_lm_0018','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0018','duty_to_act','c334_2026_provider','configure_solution_in_customer_tenant').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0019','Anexo I – item 6.2.1','6.2.1. A aquisição dos kits MTR deverá ser acompanhada pelo respectivo serviço de instalação física (in loco) em cada sala.').
clause_of('c334_2026_norm_0019','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0019','et_ocs_334_2026',paragraphs([53])).
et_provenance_page('c334_2026_norm_0019','et_ocs_334_2026',pages([26])).
document_unit_parent('c334_2026_norm_0019','c334_2026_et_0053').
et_legal_relation('c334_2026_norm_0019','duty_to_act','c334_2026_provider','perform_on_site_service','none','general').
et_action_target('c334_2026_norm_0019','perform_on_site_service','customer_facilities').
et_clause_scope('c334_2026_norm_0019','general').
instance_of('c334_2026_lm_0019','duty_to_act').
instance_of('c334_2026_lm_0019','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0019','c334_2026_norm_0019').
legal_moment_bearer('c334_2026_lm_0019','c334_2026_provider').
legal_moment_action('c334_2026_lm_0019','perform_on_site_service').
legal_moment_condition('c334_2026_lm_0019','none').
legal_moment_part_of_agreement('c334_2026_lm_0019','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0019','duty_to_act','c334_2026_provider','perform_on_site_service').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0020','Anexo I – item 6.2.2','6.2.2. O escopo da instalação inclui: a conexão física e organização de todos os equipamentos e itens do sistema, a montagem dos acessórios necessários (suportes, bases) e a limpeza (descarte de caixas e embalagens) da sala referente à atividade executada. A passagem de cabos pelas divisórias, forros e pisos elevados será realizada pelo BNDES.').
clause_of('c334_2026_norm_0020','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0020','et_ocs_334_2026',paragraphs([54])).
et_provenance_page('c334_2026_norm_0020','et_ocs_334_2026',pages([26])).
document_unit_parent('c334_2026_norm_0020','c334_2026_et_0054').
action_type('connect_and_mount_meeting_room_equipment').
action_label('connect_and_mount_meeting_room_equipment','connect and mount meeting room equipment').
et_legal_relation('c334_2026_norm_0020','duty_to_act','c334_2026_provider','connect_and_mount_meeting_room_equipment','none','general').
et_action_target('c334_2026_norm_0020','connect_and_mount_meeting_room_equipment','customer_it_equipment').
et_clause_scope('c334_2026_norm_0020','general').
instance_of('c334_2026_lm_0020','duty_to_act').
instance_of('c334_2026_lm_0020','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0020','c334_2026_norm_0020').
legal_moment_bearer('c334_2026_lm_0020','c334_2026_provider').
legal_moment_action('c334_2026_lm_0020','connect_and_mount_meeting_room_equipment').
legal_moment_condition('c334_2026_lm_0020','none').
legal_moment_part_of_agreement('c334_2026_lm_0020','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0020','duty_to_act','c334_2026_provider','connect_and_mount_meeting_room_equipment').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0021','Anexo I – item 6.2.3','6.2.3. A Contratada para o Item I deverá prestar serviço de consultoria para a configuração do sistema no portal de administração do Microsoft 365, realizando todos os testes de funcionalidade necessários.').
clause_of('c334_2026_norm_0021','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0021','et_ocs_334_2026',paragraphs([55])).
et_provenance_page('c334_2026_norm_0021','et_ocs_334_2026',pages([26])).
document_unit_parent('c334_2026_norm_0021','c334_2026_et_0055').
action_type('provide_configuration_consultancy_and_functionality_tests').
action_label('provide_configuration_consultancy_and_functionality_tests','provide configuration consultancy and functionality tests').
et_legal_relation('c334_2026_norm_0021','duty_to_act','c334_2026_provider','provide_configuration_consultancy_and_functionality_tests','none','general').
et_action_target('c334_2026_norm_0021','provide_configuration_consultancy_and_functionality_tests','customer_microsoft_365_admin_portal').
et_clause_scope('c334_2026_norm_0021','general').
instance_of('c334_2026_lm_0021','duty_to_act').
instance_of('c334_2026_lm_0021','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0021','c334_2026_norm_0021').
legal_moment_bearer('c334_2026_lm_0021','c334_2026_provider').
legal_moment_action('c334_2026_lm_0021','provide_configuration_consultancy_and_functionality_tests').
legal_moment_condition('c334_2026_lm_0021','none').
legal_moment_part_of_agreement('c334_2026_lm_0021','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0021','duty_to_act','c334_2026_provider','provide_configuration_consultancy_and_functionality_tests').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0022','Anexo I – item 7.4.1','7.4.1. A solução deverá incluir acesso a um software (portal de nuvem) do próprio fabricante do hardware, que permita à equipe de TI do BNDES realizar o gerenciamento centralizado, monitoramento de status, diagnóstico remoto e atualização de firmware de todos os kits MTR.').
clause_of('c334_2026_norm_0022','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0022','et_ocs_334_2026',paragraphs([105])).
et_provenance_page('c334_2026_norm_0022','et_ocs_334_2026',pages([29])).
document_unit_parent('c334_2026_norm_0022','c334_2026_et_0105').
action_type('provide_manufacturer_management_portal_access').
action_label('provide_manufacturer_management_portal_access','provide manufacturer management portal access').
et_legal_relation('c334_2026_norm_0022','duty_to_act','c334_2026_provider','provide_manufacturer_management_portal_access','none','general').
et_action_target('c334_2026_norm_0022','provide_manufacturer_management_portal_access','customer_it_equipment').
et_clause_scope('c334_2026_norm_0022','general').
instance_of('c334_2026_lm_0022','duty_to_act').
instance_of('c334_2026_lm_0022','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0022','c334_2026_norm_0022').
legal_moment_bearer('c334_2026_lm_0022','c334_2026_provider').
legal_moment_action('c334_2026_lm_0022','provide_manufacturer_management_portal_access').
legal_moment_condition('c334_2026_lm_0022','none').
legal_moment_part_of_agreement('c334_2026_lm_0022','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0022','duty_to_act','c334_2026_provider','provide_manufacturer_management_portal_access').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0023','Anexo I – item 8.1.1','8.1.1. A Contratada para o Item I será responsável pela instalação física (in loco) dos kits MTR, incluindo conexão, montagem de acessórios e organização dos cabos.').
clause_of('c334_2026_norm_0023','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0023','et_ocs_334_2026',paragraphs([109])).
et_provenance_page('c334_2026_norm_0023','et_ocs_334_2026',pages([30])).
document_unit_parent('c334_2026_norm_0023','c334_2026_et_0109').
action_type('install_meeting_room_kits').
action_label('install_meeting_room_kits','install meeting room kits').
et_legal_relation('c334_2026_norm_0023','duty_to_act','c334_2026_provider','install_meeting_room_kits','none','general').
et_action_target('c334_2026_norm_0023','install_meeting_room_kits','customer_it_equipment').
et_clause_scope('c334_2026_norm_0023','general').
instance_of('c334_2026_lm_0023','duty_to_act').
instance_of('c334_2026_lm_0023','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0023','c334_2026_norm_0023').
legal_moment_bearer('c334_2026_lm_0023','c334_2026_provider').
legal_moment_action('c334_2026_lm_0023','install_meeting_room_kits').
legal_moment_condition('c334_2026_lm_0023','none').
legal_moment_part_of_agreement('c334_2026_lm_0023','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0023','duty_to_act','c334_2026_provider','install_meeting_room_kits').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0024','Anexo I – item 9.1','9.1. A Contratada para o Item I deverá ministrar, remotamente, treinamentos distintos para a equipe técnica do BNDES (Administradores) e para os usuários finais, conforme o escopo detalhado abaixo.').
clause_of('c334_2026_norm_0024','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0024','et_ocs_334_2026',paragraphs([120])).
et_provenance_page('c334_2026_norm_0024','et_ocs_334_2026',pages([30])).
document_unit_parent('c334_2026_norm_0024','c334_2026_et_0120').
action_type('provide_remote_administrator_and_end_user_training').
action_label('provide_remote_administrator_and_end_user_training','provide remote administrator and end user training').
et_legal_relation('c334_2026_norm_0024','duty_to_act','c334_2026_provider','provide_remote_administrator_and_end_user_training','none','general').
et_action_target('c334_2026_norm_0024','provide_remote_administrator_and_end_user_training','customer_meeting_room_solution').
et_clause_scope('c334_2026_norm_0024','general').
instance_of('c334_2026_lm_0024','duty_to_act').
instance_of('c334_2026_lm_0024','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0024','c334_2026_norm_0024').
legal_moment_bearer('c334_2026_lm_0024','c334_2026_provider').
legal_moment_action('c334_2026_lm_0024','provide_remote_administrator_and_end_user_training').
legal_moment_condition('c334_2026_lm_0024','none').
legal_moment_part_of_agreement('c334_2026_lm_0024','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0024','duty_to_act','c334_2026_provider','provide_remote_administrator_and_end_user_training').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0025','Anexo I – item 9.4.1','9.4.1. Os treinamentos serão ministrados de forma remota (online), em plataforma a ser disponibilizada pela Contratada.').
clause_of('c334_2026_norm_0025','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0025','et_ocs_334_2026',paragraphs([140])).
et_provenance_page('c334_2026_norm_0025','et_ocs_334_2026',pages([31])).
document_unit_parent('c334_2026_norm_0025','c334_2026_et_0140').
action_type('provide_remote_training_platform').
action_label('provide_remote_training_platform','provide remote training platform').
et_legal_relation('c334_2026_norm_0025','duty_to_act','c334_2026_provider','provide_remote_training_platform','none','general').
et_action_target('c334_2026_norm_0025','provide_remote_training_platform','training_services').
et_clause_scope('c334_2026_norm_0025','general').
instance_of('c334_2026_lm_0025','duty_to_act').
instance_of('c334_2026_lm_0025','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0025','c334_2026_norm_0025').
legal_moment_bearer('c334_2026_lm_0025','c334_2026_provider').
legal_moment_action('c334_2026_lm_0025','provide_remote_training_platform').
legal_moment_condition('c334_2026_lm_0025','none').
legal_moment_part_of_agreement('c334_2026_lm_0025','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0025','duty_to_act','c334_2026_provider','provide_remote_training_platform').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0026','Anexo I – item 11.4','11.4. O serviço de garantia será prestado nas instalações do BNDES (“on site”) situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes, estes deverão ser substituídos por soluções compatíveis que não prejudiquem o desempenho dos equipamentos, sem custo adicional para o BNDES e mediante sua prévia aprovação.').
clause_of('c334_2026_norm_0026','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0026','et_ocs_334_2026',paragraphs([156])).
et_provenance_page('c334_2026_norm_0026','et_ocs_334_2026',pages([32])).
document_unit_parent('c334_2026_norm_0026','c334_2026_et_0156').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
et_legal_relation('c334_2026_norm_0026','duty_to_act','c334_2026_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c334_2026_norm_0026','make_technician_available_for_on_site_support','customer_facilities').
et_clause_scope('c334_2026_norm_0026','general').
instance_of('c334_2026_lm_0026','duty_to_act').
instance_of('c334_2026_lm_0026','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0026','c334_2026_norm_0026').
legal_moment_bearer('c334_2026_lm_0026','c334_2026_provider').
legal_moment_action('c334_2026_lm_0026','make_technician_available_for_on_site_support').
legal_moment_condition('c334_2026_lm_0026','none').
legal_moment_part_of_agreement('c334_2026_lm_0026','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0026','duty_to_act','c334_2026_provider','make_technician_available_for_on_site_support').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0027','Anexo I – item 11.4','11.4. O serviço de garantia será prestado nas instalações do BNDES (“on site”) situadas no Rio de Janeiro, em São Paulo, em Brasília e no Recife, com reposição total das peças e/ou equipamentos em caso de defeitos. Na impossibilidade de reposição de peças e/ou componentes, estes deverão ser substituídos por soluções compatíveis que não prejudiquem o desempenho dos equipamentos, sem custo adicional para o BNDES e mediante sua prévia aprovação.').
clause_of('c334_2026_norm_0027','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0027','et_ocs_334_2026',paragraphs([156])).
et_provenance_page('c334_2026_norm_0027','et_ocs_334_2026',pages([32])).
document_unit_parent('c334_2026_norm_0027','c334_2026_et_0156').
action_type('provide_on_site_technical_support').
action_label('provide_on_site_technical_support','provide on site technical support').
et_legal_relation('c334_2026_norm_0027','duty_to_act','c334_2026_provider','provide_on_site_technical_support','none','general').
et_action_target('c334_2026_norm_0027','provide_on_site_technical_support','customer_it_equipment').
et_clause_scope('c334_2026_norm_0027','general').
instance_of('c334_2026_lm_0027','duty_to_act').
instance_of('c334_2026_lm_0027','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0027','c334_2026_norm_0027').
legal_moment_bearer('c334_2026_lm_0027','c334_2026_provider').
legal_moment_action('c334_2026_lm_0027','provide_on_site_technical_support').
legal_moment_condition('c334_2026_lm_0027','none').
legal_moment_part_of_agreement('c334_2026_lm_0027','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0027','duty_to_act','c334_2026_provider','provide_on_site_technical_support').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0028','Anexo I – item 12.4.2','12.4.2. Instalação e Testes de Aceite: Após o Recebimento Provisório, a Contratada deverá seguir o cronograma de implantação para instalar, configurar e realizar os testes funcionais em cada um dos kits.').
clause_of('c334_2026_norm_0028','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0028','et_ocs_334_2026',paragraphs([175])).
et_provenance_page('c334_2026_norm_0028','et_ocs_334_2026',pages([33])).
document_unit_parent('c334_2026_norm_0028','c334_2026_et_0175').
action_type('install_configure_and_test_kits').
action_label('install_configure_and_test_kits','install configure and test kits').
et_legal_relation('c334_2026_norm_0028','duty_to_act','c334_2026_provider','install_configure_and_test_kits','after_provisional_receipt','general').
et_action_target('c334_2026_norm_0028','install_configure_and_test_kits','customer_it_equipment').
et_clause_scope('c334_2026_norm_0028','general').
instance_of('c334_2026_lm_0028','duty_to_act').
instance_of('c334_2026_lm_0028','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0028','c334_2026_norm_0028').
legal_moment_bearer('c334_2026_lm_0028','c334_2026_provider').
legal_moment_action('c334_2026_lm_0028','install_configure_and_test_kits').
legal_moment_condition('c334_2026_lm_0028','after_provisional_receipt').
legal_moment_part_of_agreement('c334_2026_lm_0028','contrato_ocs_334_2026').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0029','Anexo I – item 12.4.6','12.4.6. comprovar que o kit MTR está online e reportando corretamente no Portal de Administração do Microsoft Teams (Teams Admin Center) do BNDES; e • realizar uma videochamada de teste bem-sucedida (interna e externa) a partir do console da sala para validar o funcionamento da câmera, microfones e alto-falantes.').
clause_of('c334_2026_norm_0029','contrato_ocs_334_2026').
et_provenance('c334_2026_norm_0029','et_ocs_334_2026',paragraphs([179])).
et_provenance_page('c334_2026_norm_0029','et_ocs_334_2026',pages([33])).
document_unit_parent('c334_2026_norm_0029','c334_2026_et_0179').
action_type('demonstrate_kit_reporting_in_teams_admin_center').
action_label('demonstrate_kit_reporting_in_teams_admin_center','demonstrate kit reporting in teams admin center').
et_legal_relation('c334_2026_norm_0029','duty_to_act','c334_2026_provider','demonstrate_kit_reporting_in_teams_admin_center','during_acceptance_tests','general').
et_action_target('c334_2026_norm_0029','demonstrate_kit_reporting_in_teams_admin_center','customer_meeting_room_solution').
et_clause_scope('c334_2026_norm_0029','general').
instance_of('c334_2026_lm_0029','duty_to_act').
instance_of('c334_2026_lm_0029','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0029','c334_2026_norm_0029').
legal_moment_bearer('c334_2026_lm_0029','c334_2026_provider').
legal_moment_action('c334_2026_lm_0029','demonstrate_kit_reporting_in_teams_admin_center').
legal_moment_condition('c334_2026_lm_0029','during_acceptance_tests').
legal_moment_part_of_agreement('c334_2026_lm_0029','contrato_ocs_334_2026').
contract_annex('contrato_ocs_334_2026',1,'Termo de Referência / Especificações Técnicas',pages(23,37),'onboarded').
annex_document_status('contrato_ocs_334_2026',1,'executed_contract_annex').
contract_annex('contrato_ocs_334_2026',2,'Proposta',pages(38,46),'supplementary_onboarding').
annex_document_status('contrato_ocs_334_2026',2,'executed_contract_annex').
annex_source_unit('doc_ocs_334_2026',2,'pagina_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 38').
annex_source_unit('doc_ocs_334_2026',2,'pagina_39',[39],'PROPOSTA COMERCIAL DADOS DA EMPRESA Razão Social: PHONOWAY SISTEMAS LTDA ES CNPJ (MF) Nº: 65.414.476/0004-67 Inscrição Estadual nº: 32.900.528.571 - Inscrição Municipal nº: 4689591 Endereço: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES Telefone: (11) 3874-7100 Banco: Banco Bradesco - Agência: 00549 Conta Corrente: 0324066-5 DADOS DO REPRESENTANTE LEGAL PARA O FIM DE APRESENTAÇÃO DA PROPOSTA E ASSINATURA DA ATA E/OU CONTRATO. Nome: Reinaldo Augusto Pires CPF: Cargo ou Função: Sócio Administrador Carteira de Identidade: Expedido por: Nacionalidade: Brasileiro Estado Civil: Telefone: (11) 3874 e-mail: governo@phonoway.com.br São Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Sócio Administrador governo@phonoway.com.br www.phonoway.com.br').
annex_source_unit('doc_ocs_334_2026',2,'pagina_40',[40],'PREGÃO ELETRÔNICO Nº 016/2026 – BNDES ANEXO II –PROPOSTA LICITANTE: PHONOWAY SISTEMAS LTDA ES CNPJ: n° 65.414.476/0004-67 ENDEREÇO: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES TELEFONE: (11) 3874 - E-MAIL: governo@phonoway.com.br REPRESENTANTE LEGAL: REINALDO AUGUSTO PIRES NACIONALIDADE: ESTADO CIVIL: PROFISSÃO: EMPRESÁRIO FUNÇÃO NA SOCIEDADE: SÓCIO ADMINISTRADOR RG: CPF: ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: PHONOWAY SISTEMAS LTDA ES (Filial) - CNPJ: n° 65.414.476/0004-67 ENDEREÇO: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES DESCRIÇÃO DO OBJETO OFERTADO: Contratação de solução Microsoft Teams Room (ITEM I do Pregão Eletrônico nº 016/2026 – BNDES) O Licitante PHONOWAY SISTEMAS LTDA ES (Filial), inscrita sob CNPJ CNPJ: n° 65.414.476/0004-67, declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 2.500.000,00 (DOIS MILHÕES E QUINHENTOS MIL REAIS), observados os valores unitários cotados na tabela de preços a seguir: governo@phonoway.com.br www.phonoway.com.br').
annex_source_unit('doc_ocs_334_2026',2,'pagina_41',[41],'(y Phonoway Marca Od Modelo _| Valor Unitério | _ SUPtets! Item | a. Solu¢do MTR Completa (Kit), incluindo | 35 Mvc s40 RS 28.470,08 | R$ 2.419.956,80 instalaco, garantia e treinamento b. Microfone de expanséo 32 VeM35 RS2.501,35 | RS 80.043,20 Total Geral R$ 2.500.000,00 Declara, ainda, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuicdes, transporte, viagens, seguro e insumos), necessdérios ao cumprimento integral do objeto. Por fim, o Licitante PHONOWAY SISTEMAS LTDA ES informa que a validade da presente proposta é de 60 (sessenta) dias. SAo Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Socio Administrador governo@phonoway.com.br phonoway.com.br').
annex_source_unit('doc_ocs_334_2026',2,'pagina_42',[42],'PREGÃO ELETRÔNICO Nº 016/2026 - BNDES ANEXO V – DECLARAÇÃO MODELO A DECLARAÇÃO DE INEXISTÊNCIA DE IMPEDIMENTOS DE PARTICIPAÇÃO E DE CONTRATAÇÃO PHONOWAY SISTEMAS LTDA ES, CNPJ nº 65.414.476/0004-67, sediada em Endereço: Rua Samuel Meira Brasil, 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, CEP 29167-650 - Cidade: Serra, ES, por intermédio de seu Representante Legal, o(a) Sr(a). Reinaldo Augusto Pires inscrito no CPF sob o nº , DECLARA, sob as penas da lei, a inexistência de impedimentos normativos à contratação com o BNDES ou suas subsidiárias1, declarando ainda que: I. em relação ao art. 38 da Lei n.º 13.303/2016: a) não possui administrador ou sócio detentor de mais de 5% (cinco por cento) do capital social que seja diretor ou empregado do BNDES ou de suas subsidiárias; b) não está cumprindo penalidade de suspensão temporária de participação em licitação e impedimento de contratar com o BNDES ou com suas subsidiárias; c) não foi declarada inidônea pela União, por Estado ou pelo Distrito Federal, enquanto perdurarem os efeitos da sanção; d) não possui sócio ou administrador que seja sócio de outra empresa que está suspensa, impedida ou declarada inidônea; e) não possui sócio ou administrador que tenha sido sócio ou administrador de outra empresa suspensa, impedida ou declarada inidônea, no período dos fatos que deram ensejo à sanção; governo@phonoway.com.br www.phonoway.com.br').
annex_source_unit('doc_ocs_334_2026',2,'pagina_43',[43],'f) que não tem, nos seus quadros de diretoria, pessoa que participou, em razão de vínculo de mesma natureza, de empresa declarada inidônea; g) que não possui sócio que tenha terminado seu prazo de gestão ou rompido seu vínculo com o BNDES ou suas subsidiárias há menos de 6 (seis) meses; e h) não possui administrador ou sócio com poder de direção que seja familiar, até o terceiro grau civil, de detentor de cargo em comissão ou função de confiança que atue na área responsável pela demanda ou contratação ou de autoridade a ele hierarquicamente superior no âmbito do BNDES. II. não está proibido de licitar e contratar com a Administração Pública, bem como de receber incentivos, subsídios, subvenções, doações ou empréstimos de pessoas jurídicas de direito público ou de pessoas jurídicas controladas pelo Poder Público; III. em relação ao art. 48 da Lei n.º 13.303/2016, quando se tratar de obras e serviços de engenharia: a) não elaborou o anteprojeto ou o projeto básico da licitação e/ou contratação, isoladamente ou por meio de consórcio; e b) não possui administrador, controlador, gerente, responsável técnico, subcontratado ou sócio, neste último caso quando a participação superar 5% (cinco por cento) do capital votante, que tenha sido autor do anteprojeto ou do projeto básico da licitação e/ou da contratação. IV. em relação à Política de Equidade de Gênero e Valorização da Diversidade do Sistema BNDES (Res. CA nº 04/2024 - BNDES)3 , inexiste decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pela sociedade ou por seus dirigentes, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em governo@phonoway.com.br www.phonoway.com.br').
annex_source_unit('doc_ocs_334_2026',2,'pagina_44',[44],'condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência, ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição; V. em relação à Política para Transações com Partes Relacionadas (Res. CA nº 17/2023 – BNDES): a) não é controlada por Superintendente, Diretor ou membro de Órgão previsto no estatuto social das empresas do Sistema BNDES; b) não é controlada por cônjuge, companheiro ou parentes, consanguíneos ou afins, até o 2º grau, de qualquer pessoa referida no inciso (i) acima; VI. em relação à Política Corporativa de Prevenção à Lavagem de Dinheiro e ao Financiamento do Terrorismo do Sistema BNDES (Res. CA nº 102/2024 – BNDES), que: a) atua em estrita conformidade com a Política Corporativa de Prevenção à Lavagem de Dinheiro e ao Financiamento do Terrorismo do Sistema BNDES (PPLDT); b) não está envolvido, direta ou indiretamente, em quaisquer atividades ilícitas, incluindo, mas não se limitando a lavagem de dinheiro, financiamento ao terrorismo ou proliferação de armas de destruição em massa; c) não é alvo de sanções internacionais, especialmente aquelas previstas pela Lei nº 13.810/2019 e monitoradas em conformidade com normativos vigentes; d) compromete-se a colaborar com quaisquer diligências solicitadas pelo BNDES para fins de PLDFT, mantendo total transparência e fornecendo informações ou documentos adicionais sempre que necessário. governo@phonoway.com.br www.phonoway.com.br').
annex_source_unit('doc_ocs_334_2026',2,'pagina_45',[45],'VII. não emprega menor de dezoito anos em trabalho noturno, perigoso ou insalubre e não emprega menor de dezesseis anos, salvo na condição de aprendiz a partir dos quatorze anos; VIII. compromete-se a informar ao BNDES, a qualquer tempo, a alteração das condições declaradas acima; IX. está plenamente ciente do teor e da extensão desta declaração e que detém plenos poderes e informações para firmá-la; X. não designará, para a execução dos serviços ora contratados, profissionais que sejam cônjuge, companheiro(a) ou parente, em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau, de empregado ou dirigente do Sistema BNDES. São Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Sócio Administrador governo@phonoway.com.br www.phonoway.com.br').
annex_source_unit('doc_ocs_334_2026',2,'pagina_46',[46],'MODELO C DECLARAÇÃO DE ATENDIMENTO À GARANTIA Referência: 0016/2026 Data: 30/06/2026 Empresa: PHONOWAY SISTEMAS LTDA Declaro, na qualidade de representante legal da empresa PHONOWAY SISTEMAS LTDA, que está contratará, junto ao(s) fabricante(s) dos equipamentos a serem fornecidos, a garantia, nas condições definidas no Anexo I ao Edital, a serem prestados através da rede de assistência técnica autorizada pelo(s) fabricante(s) em território nacional, descrita abaixo, para todo o material e equipamentos fornecidos. PHONOWAY SISTEMAS LTDA Os chamados deverão ser abertos através dos telefones: (11) 3874 Ou através dos e- mails: ticket@phonoway.com.br Já contemplado a garantia técnica 60 (sessenta) meses a partir da data de missão do Termo de Recebimento Provisório São Paulo, 30 de junho de 2026. PHONOWAY SISTEMAS LTDA Reinaldo Augusto Pires Sócio Administrador governo@phonoway.com.br www.phonoway.com.br').
contract_annex('contrato_ocs_334_2026',3,'Matriz de Riscos',pages(47,47),'supplementary_onboarding').
annex_document_status('contrato_ocs_334_2026',3,'executed_contract_annex').
annex_source_unit('doc_ocs_334_2026',3,'pagina_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Anexo III - Matriz de Riscos Categoria Descrição Consequência Medidas Mitigadoras Alocação do Risco do Risco Atraso na entrega dos 85 kits Atraso no cronograma de Exigência de cronograma detalhado; Contratado (importação/logística) ou na instalação física modernização das salas e Aplicação de Glosa (0,5% ao dia) e nas salas por culpa do Contratado. indisponibilidade do serviço para os Multas contratuais; Acompanhamento Risco usuários. fiscalizatório rigoroso. Fatos retardadores ou impeditivos da Atraso na entrega e aumento do Planejamento de estoque e logística pela Contratado Atinente Ao execução próprios do risco ordinário (ex: falta custo operacional da contratada. Contratada; Previsão de prazos realistas Tempo da de componentes no mercado, greve de no Edital (60 dias). Execução alfândega). Atraso na liberação das salas pelo BNDES ou Aumento do custo do serviço Realização de Vistoria Técnica BNDES infraestrutura inadequada (falta de ponto de (equipe parada) e prorrogação de (facultativa) pela licitante; Garantia de rede/elétrica) que impeça a instalação. prazos. infraestrutura pronta pela Área Demandante antes da ordem de serviço. Alteração de enquadramento tributário ou Aumento ou diminuição do lucro do Planejamento tributário da empresa; Contratado erro na avaliação da hipótese de incidência Contratado. Exigência de regularidade fiscal para tributária (especialmente na importação de pagamentos. TI). Variação da taxa de câmbio (Dólar) afetando Diminuição da margem de lucro do Instrumentos financeiros de proteção Contratado o custo de importação dos equipamentos e o Contratado (pois o preço é fixo em cambial (hedge) por parte da Contratada; Risco da custo das licenças Microsoft. Reais). Atividade Elevação dos custos operacionais (mão de Redução da margem de lucro da Planejamento empresarial e adequada Contratado Empresarial obra técnica, deslocamento, insumos) para a contratada. formação de preços pela contratada. execução dos serviços de instalação e garantia on-site. Descontinuidade do modelo de equipamento Impossibilidade de substituição por Exigência de que o produto esteja em Contratado ofertado pelo fabricante durante a vigência do item idêntico em caso de garantia. linha de produção na data da proposta; contrato (End-of-Life). Obrigação de substituir por modelo equivalente ou superior em caso de descontinuidade. Falha na ativação ou mau funcionamento das Inoperância das salas de reunião e Penalidades rigorosas por interrupção de Contratado Risco licenças Microsoft Teams Rooms. prejuízo à atividade fim do BNDES. serviço. Técnico e Danos acidentais aos equipamentos (quedas, Custo inesperado de reposição de Inclusão de cobertura de seguro para Contratado (até o Operacional líquidos) durante o uso pelo BNDES. hardware. danos acidentais na Garantia (limitada a limite de 5%) / 5% do parque). BNDES (excedente) Risco Responsabilização do BNDES por Débito ou crédito tributário ou Retenção de pagamento e compensação Contratado Tributário e recolhimento indevido ou ausência de fiscal. com valores devidos; Verificação rigorosa Fiscal recolhimento tributário. das Notas Fiscais. 47').
contract_annex('contrato_ocs_334_2026',4,'Termo de Confidencialidade para Representante Legal',pages(48,51),'supplementary_onboarding').
annex_document_status('contrato_ocs_334_2026',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_334_2026',4,'pagina_48',[48],'ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL PHONOWAY SISTEMAS LTDA., com sede na Avenida Piraíba, nº 352, Sala Phonoway, Centro Comercial Jubran, Barueri/SP, CEP 06460-121, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0001-14; E FILIAL na Rua Samuel Meira Brasil, nº 394, conjunto C3 parte, B1 a B6 parte, B7 parte a B11 Ecopark Serra, sala 42, Taquara II, Serra/RS, CEP 29167-650, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 65.414.476/0004-67, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 334/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: 48').
annex_source_unit('doc_ocs_334_2026',4,'pagina_49',[49],'I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 334/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 334/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 334/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, 49').
annex_source_unit('doc_ocs_334_2026',4,'pagina_50',[50],'prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 334/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. 50').
annex_source_unit('doc_ocs_334_2026',4,'pagina_51',[51],'a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 334/2026. DE ACORDO, RESPONSÁVEL 51').
annex_source_unit('doc_ocs_334_2026',4,'clausula_primeira',[48],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 334/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
contract_clause('contrato_ocs_334_2026','c334_2026_norm_0030','clausula_primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 334/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c334_2026_norm_0030','contrato_ocs_334_2026').
annex_provenance('c334_2026_norm_0030','doc_ocs_334_2026',4,'clausula_primeira',[48]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c334_2026_norm_0030','duty_to_act','c334_2026_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c334_2026_norm_0030','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
instance_of('c334_2026_lm_0030','duty_to_act').
instance_of('c334_2026_lm_0030','hsp_burden_or_lack').
legal_moment_source('c334_2026_lm_0030','c334_2026_norm_0030').
legal_moment_bearer('c334_2026_lm_0030','c334_2026_provider').
legal_moment_action('c334_2026_lm_0030','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c334_2026_lm_0030','none').
legal_moment_part_of_agreement('c334_2026_lm_0030','contrato_ocs_334_2026').
legal_relation_instance('c334_2026_norm_0030','duty_to_act','c334_2026_provider','maintain_confidentiality_of_private_bndes_system_information').
annex_documentary_assertion('contrato_ocs_334_2026',4,'clausula_primeira','c334_2026_provider','acknowledges_contact_with_bndes_system_private_information').
contract_annex('contrato_ocs_334_2026',5,'Minuta de Termo de Confidencialidade',pages(52,55),'supplementary_onboarding').
annex_document_status('contrato_ocs_334_2026',5,'template_not_executed').
annex_source_unit('doc_ocs_334_2026',5,'pagina_52',[52],'ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 334/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 52').
annex_source_unit('doc_ocs_334_2026',5,'pagina_53',[53],'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 334/2026. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 334/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 334/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 53').
annex_source_unit('doc_ocs_334_2026',5,'pagina_54',[54],'Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 334/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 54').
annex_source_unit('doc_ocs_334_2026',5,'pagina_55',[55],'CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 334/2026, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 55').
contract_annex('contrato_ocs_334_2026',6,'Minuta de Termo de Confidencialidade',pages(56,58),'supplementary_onboarding').
annex_document_status('contrato_ocs_334_2026',6,'template_not_executed').
annex_source_unit('doc_ocs_334_2026',6,'pagina_56',[56],'ANEXO VI - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DO SUBCONTRATADO _____, por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão de sua contratação pela sociedade _____ para a prestação de parcela(s) dos serviços do Contrato OCS nº 334/2026 (SRM 4400007189) às EMPRESAS DO SISTEMA BNDES, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 334/2026. 56').
annex_source_unit('doc_ocs_334_2026',6,'pagina_57',[57],'CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 334/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 334/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 334/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 57').
annex_source_unit('doc_ocs_334_2026',6,'pagina_58',[58],'CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e a sociedade _____ e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Subcontratado: ______________________________ 58').
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_103','Risco Atinente Ao Tempo da Execução','Atraso na entrega dos 85 kits (importação/logística) ou na instalação física nas salas por culpa do Contratado.','Atraso no cronograma de modernização das salas e indisponibilidade do serviço para os usuários.','Exigência de cronograma detalhado; Aplicação de Glosa (0,5% ao dia) e Multas contratuais; Acompanhamento fiscalizatório rigoroso.','Contratado').
contract_risk_allocation_source('c334_2026_risk_47_103','doc_ocs_334_2026',47,103).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_104','Risco Atinente Ao Tempo da Execução','Fatos retardadores ou impeditivos da execução próprios do risco ordinário (ex: falta de componentes no mercado, greve de alfândega).','Atraso na entrega e aumento do custo operacional da contratada.','Planejamento de estoque e logística pela Contratada; Previsão de prazos realistas no Edital (60 dias).','Contratado').
contract_risk_allocation_source('c334_2026_risk_47_104','doc_ocs_334_2026',47,104).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_105','Risco Atinente Ao Tempo da Execução','Atraso na liberação das salas pelo BNDES ou infraestrutura inadequada (falta de ponto de rede/elétrica) que impeça a instalação.','Aumento do custo do serviço (equipe parada) e prorrogação de prazos.','Realização de Vistoria Técnica (facultativa) pela licitante; Garantia de infraestrutura pronta pela Área Demandante antes da ordem de serviço.','BNDES').
contract_risk_allocation_source('c334_2026_risk_47_105','doc_ocs_334_2026',47,105).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_106','Risco da Atividade Empresarial','Alteração de enquadramento tributário ou erro na avaliação da hipótese de incidência tributária (especialmente na importação de TI).','Aumento ou diminuição do lucro do Contratado.','Planejamento tributário da empresa; Exigência de regularidade fiscal para pagamentos.','Contratado').
contract_risk_allocation_source('c334_2026_risk_47_106','doc_ocs_334_2026',47,106).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_107','Risco da Atividade Empresarial','Variação da taxa de câmbio (Dólar) afetando o custo de importação dos equipamentos e o custo das licenças Microsoft.','Diminuição da margem de lucro do Contratado (pois o preço é fixo em Reais).','Instrumentos financeiros de proteção cambial (hedge) por parte da Contratada;','Contratado').
contract_risk_allocation_source('c334_2026_risk_47_107','doc_ocs_334_2026',47,107).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_108','Risco da Atividade Empresarial','Elevação dos custos operacionais (mão de obra técnica, deslocamento, insumos) para a execução dos serviços de instalação e garantia on-site.','Redução da margem de lucro da contratada.','Planejamento empresarial e adequada formação de preços pela contratada.','Contratado').
contract_risk_allocation_source('c334_2026_risk_47_108','doc_ocs_334_2026',47,108).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_109','Risco da Atividade Empresarial','Descontinuidade do modelo de equipamento ofertado pelo fabricante durante a vigência do contrato (End-of-Life).','Impossibilidade de substituição por item idêntico em caso de garantia.','Exigência de que o produto esteja em linha de produção na data da proposta; Obrigação de substituir por modelo equivalente ou superior em caso de descontinuidade.','Contratado').
contract_risk_allocation_source('c334_2026_risk_47_109','doc_ocs_334_2026',47,109).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_111','Risco Técnico e Operacional','Danos acidentais aos equipamentos (quedas, líquidos) durante o uso pelo BNDES.','Custo inesperado de reposição de hardware.','Inclusão de cobertura de seguro para danos acidentais na Garantia (limitada a 5% do parque).','Contratado (até o limite de 5%) / BNDES (excedente)').
contract_risk_allocation_source('c334_2026_risk_47_111','doc_ocs_334_2026',47,111).
contract_risk_allocation('contrato_ocs_334_2026','c334_2026_risk_47_112','Risco Tributário e Fiscal','Responsabilização do BNDES por recolhimento indevido ou ausência de recolhimento tributário.','Débito ou crédito tributário ou fiscal.','Retenção de pagamento e compensação com valores devidos; Verificação rigorosa das Notas Fiscais.','Contratado').
contract_risk_allocation_source('c334_2026_risk_47_112','doc_ocs_334_2026',47,112).
