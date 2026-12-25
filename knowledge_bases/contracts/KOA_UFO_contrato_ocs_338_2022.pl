% KOA | FKM documental autocontido | OCS 338/2022
% TBox congelada: KOA_Service_Contract_TBox.pl. ABox: somente fonte PDF do contrato.
% Escopo: sisbacen_vpn_access_service; general; documentos compartilhados preservados como contexto, posições limitadas ao objeto.
% OCR em páginas de proposta: []; OCR auxiliar de página 20 para OCS 338/2022; extração nativa das unidades normativas; caracteres de controle eliminados.
% Posições jurídicas selecionadas, não exaustivas; condições preservadas; não afirma execução de deveres.
% Matriz de riscos: linha = 100*ordinal da tabela + ordinal da linha.
% Alvo customer_networks: circuitos virtuais VPN diretamente fornecidos ao BNDES (ET 7.2, 7.6); não a LAN própria do Banco. Proibição de intervenção na LAN representada separadamente.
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
onboarding_source('doc_ocs_338_2022','Contrato_OCS_338_2022.pdf','f56a06f9d53ae0b9fcb8e7522a9ee9ff2b5ac62498f450c5c851184aef784869',49).
fkm_document_for_contract('doc_ocs_338_2022','contrato_ocs_338_2022').
source_page('doc_ocs_338_2022',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 338/2022 CONTRATO SAP Nº 4400005296 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, com sede em São Paulo, São Paulo, na Rua Líbero Badaró, nº 377, 11º e 26º andares, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.341.541/0001-71 e com filial na Av. República do Chile n° 230, 7° andar, Centro, Rio de Janeiro, CEP 20021-170, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.341.541/0002-52, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 41/2022 - BNDES, autorizado em 16/11/2022, por intermédio da IP ATI/DESET nº 32/2022 de 11/11/2022, conforme previsão orçamentária sob rubrica n° 3101300003, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos das Empresas Integrantes do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de acesso ao Sistema de Informações do Banco Central - SISBACEN, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 41/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração: 1').
source_page('doc_ocs_338_2022',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 (i) de até 3 meses, a contar da data de sua assinatura, para a implantação, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo; e (ii) 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo, no que concerne à prestação continuada do serviço objeto do Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 127.800,00 (cento e vinte e sete mil e oitocentos reais) conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. 2').
source_page('doc_ocs_338_2022',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao serviço de implantação em parcela única, após a emissão do Termo de Recebimento Definitivo; e o serviço de acesso ao SISBACEN, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último 3').
source_page('doc_ocs_338_2022',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício 4').
source_page('doc_ocs_338_2022',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. 5').
source_page('doc_ocs_338_2022',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 05/12/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação ICTI - Índice de Custo de Tecnologia da Informação divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. 6').
source_page('doc_ocs_338_2022',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. 7').
source_page('doc_ocs_338_2022',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; 8').
source_page('doc_ocs_338_2022',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XII. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência); XIII. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência); XIV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência); XV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; XVI. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; XVII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência); XVIII. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017; CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; 9').
source_page('doc_ocs_338_2022',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; 10').
source_page('doc_ocs_338_2022',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; 11').
source_page('doc_ocs_338_2022',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. 12').
source_page('doc_ocs_338_2022',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de 13').
source_page('doc_ocs_338_2022',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, José Wilson Freire de Oliveira, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. 14').
source_page('doc_ocs_338_2022',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. 15').
source_page('doc_ocs_338_2022',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). 16').
source_page('doc_ocs_338_2022',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; 17').
source_page('doc_ocs_338_2022',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal 18').
source_page('doc_ocs_338_2022',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA Testemunhas: _______________________________ _______________________________ 19').
source_page('doc_ocs_338_2022',20,'Classiicagio: Documenta Cantrolado Le 13.303/2016) Unidade Gestora: ATU/DESET ANEXO | - ESPECIFICACOES TECNICAS 1. OBJETO 1.1. Contratagao do servigo de acesso ao Sistema de Informagées do Banco Central — SISBACEN, através de uma conexdo segura e privada — VPN, utilizando 0 protocolo SSH (Secure Socket Shell), incluindo o servigo de ativagao a partir das dependéncias do BNDES, conforme estas Especificagées Técnicas. 2. UNIDADES FUNCIONAIS DO BNDES. 2.1. O-BNDES possui seu datacenter principal e alternativo no Rio de Janeiro, onde deverao ser prestados os servicos objeto desta especificagao técnica, conforme tabela abaixo. A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 - Datacenter principal do BNDES Endereco: EDSER) - Edificio de Servicos do BNDES Avenida Republica do Chile 100 Centro - CEP: 2031-917 - Rio de Janeiro - RJ B. Rio de Janeiro (datacenter alternativo e sala de operaces) DC2 = Datacenter alternativo do BNDES Endereco: TIVIT RIO - Estrada dos Bandeirantes, 10.916, Vargem Pequena - Jacarepagua CEP: 22783-111 - Rio de Janeiro - RJ 2.2. | Emrelagao ao datacenter alternativo (B), podera haver alteragao de enderego dentro do municipio do Rio de Janeiro na vigéncia do Contrato, devendo ser mantidas as obrigagdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES. 3. CONDIGOES GERAIS 3.1. Poderdo participar da licitagao somente as empresas credenciadas pelo Banco Central do Brasil, estando relacionadas no seu sitio na Internet ou que apresentem, conforme disposto no item 6.3.3, o documento de credenciamento emitido por aquela instituigao. 20').
source_page('doc_ocs_338_2022',21,'! " " # " " $ %& !#!% 3.2. As especificações descritas ao longo deste documento representam os requisitos essenciais exigidos pelo BNDES, cabendo à CONTRATADA prover todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam utilizados, sem ônus adicional para o BNDES, recursos adicionais e até mesmo superiores para execução dos serviços contratados, desde que não haja prejuízo aos requisitos especificados neste Anexo. 3.3. Os serviços em tela visam manter o acesso do BNDES ao Banco Central do Brasil, através da contratação de empresa especializada e credenciada na prestação dos serviços de conexão, na modalidade Service Bureau, incluído o estabelecimento de circuitos virtuais do tipo VPN - Virtual Private Networks, via Internet, e os serviços de ativação, suporte e manutenção dos recursos destinado a conexão lógica do BNDES ao Banco Central do Brasil, possibilitando utilizar o sistema SISBACEN. 3.4. O serviço prestado pela CONTRATADA via VPN será utilizado pelo BNDES a partir de qualquer uma de suas unidades funcionais com acesso à Internet, inclusive via conexão remota de seus empregados. 4. PROPOSTA DE PREÇOS 4.1. A LICITANTE deverá cotar, em valores unitários e globais, o serviço do objeto da licitação, de acordo com as exigências do edital e seus anexos. 4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados: 4.2.1. Descrição do OBJETO. 4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ. 4.2.3. Identificação do responsável, com seu CPF e e-mail. 4.2.4. Data e assinatura do responsável. 4.2.5. Prazo de validade da proposta. 4.2.6. Descrição do serviço, topologia de rede VPN que será implantada e topologia dos servidores de acesso ao SISBACEN.').
source_page('doc_ocs_338_2022',22,'! " " # " " $ %& !#!% 4.2.7. Planilhas com as cotações, conforme arquivo digital em formato Excel disponibilizado junto ao edital. 4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE. 4.4. As descrições constantes no modelo de planilha de preço, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços a serem fornecidos. 4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis. 4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta. 4.8. O valor global da proposta comercial corresponderá ao somatório dos preços unitários, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel. 4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES. 5. REQUISITOS PARA HABILITAÇÃO 5.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
source_page('doc_ocs_338_2022',23,'! " " # " " $ %& !#!% 5.1.1. Atestado de Capacidade Técnica, emitido por cliente, que comprove que o LICITANTE presta ou prestou o serviço de acesso ao SISBACEN via TCP/IP, pelo período mínimo de 1 (um) ano. 5.1.2. Não será aceito somatório de atestados. 5.2. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação. 6. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA 6.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais. 6.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 6.3. Serão exigidos, para aceitação da proposta, os seguintes requisitos: 6.3.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas. 6.3.2. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel; 6.3.3. Documento de credenciamento emitido pelo Banco Central do Brasil caso a licitante não esteja relacionada no seu sítio na Internet como autorizada a prestar o serviço objeto desta especificação. 6.4. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados.').
source_page('doc_ocs_338_2022',24,'! " " # " " $ %& !#!% 7. ESPECIFICAÇÕES DO SERVIÇO 7.1. O serviço contratado será prestado em regime "24x7" - 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana. 7.2. A CONTRATADA deverá fornecer toda infraestrutura e todo o suporte necessário à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos serviços, assegurando os níveis de serviço especificados no item 10 deste Anexo, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES. 7.3. Todos os custos com os recursos necessários ao estabelecimento da comunicação entre a Rede do BNDES e o SISBACEN (Sistema do Banco Central) serão de responsabilidade da CONTRATADA. 7.4. A CONTRATADA deverá disponibilizar todas as informações necessárias para que a "Equipe Técnica de Acompanhamento dos Serviços" do BNDES, responsável pelo gerenciamento dos serviços contratados, possa fazer o acompanhamento do Contrato. 7.5. A CONTRATADA deverá possuir instalações redundantes e procedimentos automáticos e de manutenção em caso de desastre (Disaster Recovery System - DRS). 7.5.1. Os 2 (dois) ambientes de processamento das aplicações utilizadas na solução de acesso ao SISBACEN serão consideradas como os ambientes de produção e redundância da produção (Disaster Recovery em outra instalação física). 7.5.2. Os circuitos virtuais fornecidos deverão ser terminados em datacenters diversos da CONTRATADA (ambiente de produção e redundância), de forma que nenhum datacenter da CONTRATADA concentre mais de 50% (cinquenta por cento) dos circuitos virtuais fornecidos. 7.6. O acesso para os terminais virtuais se dará através do estabelecimento 4 (quatro) circuitos virtuais (VPNs simultâneos via Internet), através do protocolo IPsec, entre os datacenters do BNDES e os datacenters da CONTRATADA, utilizando os firewalls e circuitos de Internet do BNDES como origem e os equipamentos e circuitos de Internet da CONTRATADA como destino. 7.7. Os circuitos virtuais (VPNs) deverão utilizar, no mínimo, criptografia AES com chave de 256 bits e autenticação SHA2. @').
source_page('doc_ocs_338_2022',25,'! " " # " " $ %& !#!% 7.8. Os firewalls do BNDES são multihomed. Desta forma, a CONTRATADA deverá permitir, automaticamente, que os endereços de origem para formação dos túneis VPN sejam alterados pelo BNDES a qualquer momento, dentro das faixas de endereçamento utilizadas pelo AS (Autonomous System) do BNDES. 7.8.1. ASN: 270694, bloco IPv4: 200.225.100/22, bloco IPv6: 2804:1f42::/32 (caso, ao longo da vigência do Contrato, a CONTRATADA tenha disponibilidade de IPV6). 7.9. Os circuitos virtuais (VPNs) deverão funcionar sem a necessidade de instalação de roteadores ou outros equipamentos ou softwares nas instalações do BNDES. Portanto, o serviço de ativação compreenderá, apenas, a configuração lógica da VPN e dos terminais virtuais. 7.10. A CONTRATADA deverá possuir, no mínimo, 2 (duas) conexões com a Internet, em datacenters diversos (produção e contingência), com capacidade livre e reservada para o BNDES de, no mínimo, 2 (dois) Mbps em cada, por operadoras de telecomunicações e backbones distintos, e dois hosts/firewalls distintos, ligados às respectivas conexões, de forma que o BNDES possa estabelecer os túneis VPN com a CONTRATADA através de circuitos distintos e independentes. 7.11. A CONTRATADA deverá disponibilizar, no mínimo, 25 (vinte e cinco) terminais de acesso ao SISBACEN alocados dinamicamente para os usuários do BNDES. 7.11.1. Esses terminais serão utilizados pelo BNDES nos ambientes de produção e homologação/teste do SISBACEN disponibilizados pelo Banco Central. Caso o Banco Central venha a disponibilizar outros ambientes, durante a vigência do Contrato, caberá a CONTRATADA disponibilizar o acesso aos novos ambientes, utilizando a infraestrutura contratada de VPN, sem ônus adicional para o BNDES. 7.12. O BNDES poderá utilizar simultaneamente qualquer um dos circuitos virtuais (VPNs) para acessar os terminais virtuais que permitem o acesso ao SISBACEN. 7.13. O BNDES definirá os endereços IP que serão utilizados pelos servidores de terminais para o acesso ao SISBACEN, de modo a preservar as configurações atualmente em utilização no BNDES. Poderão ser solicitados até 10 (dez) endereços IP diferentes. Caberá a CONTRATADA configurar os NATs adequados em sua rede. A').
source_page('doc_ocs_338_2022',26,'! " " # " " $ %& !#!% 7.13.1. Todos os demais endereços IP/NATs a serem utilizados pela CONTRATADA deverão ser previamente aprovados pelo BNDES a fim de evitar possíveis conflitos com endereços IP já utilizados em suas redes locais. 7.14. O acesso ao SISBACEN será feito por SSH diretamente a partir da rede do BNDES sem a instalação de nenhum outro software que não seja o cliente SSH (Putty, por exemplo), sendo necessário apenas a configuração do endereço IP do servidor de comunicação, previamente definido pelo BNDES. A alocação e a desalocação dos terminais nos servidores da CONTRATADA deverá ocorrer de forma dinâmica e automática. 8. REQUISITOS PARA O SUPORTE AO SERVIÇO 8.1. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados. 8.1.1. Será responsabilidade da CONTRATADA disponibilizar, sem ônus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solução de problemas que afetem a disponibilidade do serviço e na implantação de melhorias ao serviço prestado. 8.1.2. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e-mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES (Tempo Máximo de Resolução, conforme item 10.5). 8.2. A implantação de melhorias ao serviço prestado deverá ser sempre previamente acordada entre o BNDES e a CONTRATADA. 8.3. Durante a vigência do Contrato, todas as despesas que se fizerem necessárias para a correção de problemas técnicos e indisponibilidades do serviço contratado, causados por falhas de responsabilidade da CONTRATADA, correrão por sua conta e sob sua exclusiva responsabilidade. 8.4. A CONTRATADA deverá emitir relatório de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as').
source_page('doc_ocs_338_2022',27,'! " " # " " $ %& !#!% ações tomadas para a sua solução, sempre que o BNDES abrir um chamado técnico e demandar o relatório. 8.4.1. O relatório de atendimento técnico deverá ser enviado ao gestor do Contrato, ou a outro empregado do BNDES indicado por aquele, através de correio eletrônico, em até 7 (sete) dias após o fechamento do chamado (Prioridade de nível 3). 8.5. Caso haja necessidade de interrupções programadas no serviço, estas deverão ser solicitadas pela CONTRATADA ao BNDES, com antecedência mínima de 5 (cinco) dias úteis e respeitar as janelas de operação do Sistema Financeiro Nacional e do Banco Central do Brasil. 8.6. Fazem parte do suporte ao serviço de acesso ao Sistema de Informações do Banco Central - SISBACEN, entre outras, as seguintes atividades: 8.6.1. A restauração de falhas que impossibilitem ou degradem a utilização do serviço; 8.6.2. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração do serviço; 8.6.3. A mudança nas configurações dos equipamentos e softwares da CONTRATADA, quando solicitado pelo BNDES, que se façam necessárias para o correto funcionamento e monitoração do serviço; e 8.6.4. A elaboração de relatórios e demais levantamentos históricos de informações sobre a prestação do serviço, quando solicitado pelo BNDES. 9. IMPLANTAÇÃO DO SERVIÇO 9.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação dos serviços em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES. 9.2. O BNDES poderá aguardar o prazo de até 1 (um) mês para convocar a CONTRATADA para iniciar a implantação do serviço. 9.2.1. Caso a CONTRATADA seja a mesma empresa que atualmente presta esse serviço para o BNDES, o BNDES terá até 1 (um) mês para emissão do Termo de Recebimento Definitivo do Serviço. O custo informado pela CONTRATADA para implantação deverá ser igual a zero. 6').
source_page('doc_ocs_338_2022',28,'! " " # " " $ %& !#!% 9.3. Quando convocada, a CONTRATADA deverá apresentar, em até 10 (dez) dias corridos, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos: 9.3.1. O cronograma com as datas e ações necessárias para implantação do serviço; 9.3.2. Os dados de contato e escalation list de atendimento da Central de Atendimento; 9.3.3. Os dados para configuração dos softwares necessários no estabelecimento das VPNs e Terminais virtuais (protocolos de configurações de VPN, etc); 9.3.4. Endereços IP necessários à utilização e monitoração do serviço; 9.3.5. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e 9.3.6. Indicação dos técnicos responsáveis pela implantação do serviço, incluindo informações necessárias para realizar os contatos. 9.4. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 9.3, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções. 9.5. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA, juntamente com a nova avaliação do BNDES. 9.6. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 9.3 quando a CONTRATADA terá até 20 (vinte) dias corridos para implantar o serviço previsto nestas especificações técnicas. 9.7. As configurações para ativação do serviço deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES. Atividades a serem realizadas fora deste horário estarão sujeitas à aprovação prévia da equipe do BNDES. ?').
source_page('doc_ocs_338_2022',29,'! " " # " " $ %& !#!% 9.8. A implantação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 5 (cinco) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço somente quando o acesso ao sistema SISBACEN e requisitos do item 7 estiverem atendidos. 9.9. Incorreções na implantação do serviço detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas à CONTRATADA, para que proceda com as correções em até 5 (cinco) dias corridos, juntamente com a nova avaliação do BNDES, a contar da solicitação de correção encaminhada pelo BNDES. 9.10. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, conforme item 9.8. 9.11. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo. 10. NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO 10.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 10.2. A violação de qualquer um dos níveis de serviço, definidos no Contrato que vier a ser firmado, só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir: 10.2.1. Falha em algum equipamento de propriedade do BNDES; 10.2.2. Falha decorrente de procedimentos operacionais do BNDES; 5').
source_page('doc_ocs_338_2022',30,'! " " # " " $ %& !#!% 10.2.3. Falha comprovadamente ocasionada pelo provedor do serviço SISBACEN (Banco Central); 10.2.4. Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre as partes. 10.3. Na hipótese do não atendimento dos prazos estabelecidos no item 9, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa prevista no item 13.1.2. 10.4. Os ajustes de pagamento estabelecidos no subitem 10.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o respectivo Termo de Recebimento Definitivo do Serviço. 10.5. Para os chamados de suporte técnico, definidos no item 8, os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados no instante de sua abertura, bem como os prazos para resolução de cada tipo de chamado são apresentados na tabela a seguir: Prioridade Evento gerador Tempo Máximo de Resolução Nível 0 Falhas que impossibilitem a Até 2 (duas) horas corridas utilização do serviço Nível 1 Falhas que não impossibilitem a Até 6 (seis) horas corridas utilização do serviço Nível 2 Necessidade de mudança em Até 3 (três) dias corridos configurações não relacionadas à interrupção do serviço Nível 3 Outras necessidades de atuação Até 7 (sete) dias corridos técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e outras Até 30 (trinta) dias corridos necessidades administrativas relativas à gestão do contrato/ prestação do serviço;').
source_page('doc_ocs_338_2022',31,'! " " # " " $ %& !#!% 10.6. A coluna “Tempo Máximo de Resolução” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade. 10.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 10.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada. 10.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 10.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 10.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 10.8. Os prazos de solução serão contados a partir do momento de abertura do chamado técnico junto à central de atendimento da CONTRATADA, por e-mail ou telefone, e de forma independente para cada um dos chamados abertos, ainda que estes ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serão aplicados a cada evento de descumprimento, considerando cada prazo descumprido para a conclusão de um chamado, ainda que estes tenham ocorrido em intervalos de tempo concomitantes. 10.9. Chamados de suporte técnico que tenham seu prazo descumprido para além do mês de abertura terão seu descumprimento calculado e descontado em cada mês até seu fechamento. 10.10. A conclusão de um chamado - fim da contagem do tempo de atendimento – se dará, cumulativamente: 10.10.1. Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, sobre a conclusão do chamado; e 10.10.2. Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada.').
source_page('doc_ocs_338_2022',32,'! " " # " " $ %& !#!% 10.11. Na hipótese de a CONTRATADA deixar de garantir os níveis mínimos de serviço previstos no item 10.5, deste Anexo, por problemas alheios ao BNDES, ficará sujeita à aplicação, em fatura mensal, dos ajustes de pagamento descritos na tabela abaixo: Período de Ajuste no pagamento do valor mensal do serviço por Prioridade descumprimento descumprimento do item 10.5 De 1 (uma) até 10 (dez) Redução de 3% (três por cento) do pagamento referente horas corridas de atraso ao valor mensal do serviço por hora corrida ou fração de atraso. Nível 0 e Nível 1 Superior a 10 (dez) horas Redução de 30% (trinta por cento) do pagamento corridas de atraso referente ao valor mensal do serviço, referente às 10 primeiras horas corridas de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 5 (cinco) dias Redução de 6% (seis por cento) do pagamento referente corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 2 e Nível 3 Superior a 5 (cinco) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 5 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 30 (trinta) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 4 Superior a 30 (trinta) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. 10.12. A CONTRATADA deverá garantir um Índice de Disponibilidade Mensal do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN de, no mínimo, 90% (noventa por cento), a ser calculada a cada mês de faturamento. 10.13. O Índice de Disponibilidade Mensal do serviço será calculado através da seguinte fórmula: Ti D = 1 − × 100 Tm : . B " C " " + "" , !-D # E " 4 1 " & " ; "; " + " + "D ! % % C " "; F" 0').
source_page('doc_ocs_338_2022',33,'! " " # " " $ %& !#!% 10.14. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN será considerado indisponível durante o tempo em que ocorrer qualquer um dos problemas abaixo: 10.14.1. Não for possível estabelecer os túneis VPN devido a erro de negociação do IPSec ou indisponibilidade do host responsável por estabelecer a VPN. 10.14.2. Não for possível monitorar via ICMP (ping) os hosts internos da CONTRATADA (servidores dos terminais virtuais) via circuito virtual (VPN). 10.14.3. Não for possível a utilização do Sistema de Informações do Banco Central – SISBACEN (terminais virtuais) através dos circuitos virtuais (VPN). 10.15. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade do Serviço estabelecida no subitem 10.12, por problemas alheios ao BNDES, ficará sujeita à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Índice de Disponibilidade do Serviço Ajuste no pagamento do valor mensal do serviço por descumprimento do item 10.12 Redução de 20% (vinte por cento) do pagamento Maior ou igual a 80% e menor que 90% referente ao valor mensal do serviço. Redução de 25% (vinte e cinco por cento) do Maior ou igual a 70% e menor que 80% pagamento referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Maior ou igual a 60% e menor que 70% referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Menor que 60% referente ao valor mensal do serviço e sujeição de aplicação das penalidades previstas no item13.1.2. 10.16. Os descontos previstos nos itens 10.11 e 10.15 serão aplicados em fatura mensal posterior àquela da ocorrência de violação dos níveis de serviço, de forma que seja possível à CONTRATADA apresentar sua justificativa. 10.16.1. Violações nos Níveis de Serviço identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados serão validadas e contempladas em faturas subsequentes. 10.17. O somatório dos percentuais de desconto não poderá ser superior a 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes. Caso o somatório dos percentuais de desconto').
source_page('doc_ocs_338_2022',34,'! " " # " " $ %& !#!% ultrapasse esse percentual, a CONTRATADA ficará sujeita, além dos ajustes de pagamentos, à multa prevista no item 13.1.2, de acordo com manifestação motivada do Gestor do Contrato, a qual considerará os seguintes fatores, individual ou conjuntamente: 10.17.1. O prejuízo causado ao BNDES tenha superado a esfera potencial; 10.17.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado. 11. PAGAMENTOS 11.1. Após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, a CONTRATADA poderá realizar o faturamento único do serviço de implantação, considerando o possível desconto previsto no item 10.3. 11.2. Também após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, deverá ser iniciado o serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, a contar da data de emissão do referido termo, até o termo final do prazo de vigência contratual 11.3. O valor correspondente ao serviço, considerando os possíveis descontos previstos nos itens 10.11 e 10.15, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; 11.3.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 11.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data @').
source_page('doc_ocs_338_2022',35,'! " " # " " $ %& !#!% de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 11.5. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato. 11.6. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF, com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 12. CRONOGRAMA Para implantação e início da prestação do serviço após convocação pelo BNDES, item 9.2: Descrição das Atividades Dias Corridos 5 10 15 20 25 30 35 40 45 50 Plano de Implantação 10 Aprovação do Plano 5 Ajustes/Nova Aprovação no 5 Plano Implantação do Serviço 20 Aprovação da Implantação 5 Ajustes na Implantação/Nova 5 Aprovação da Implantação 13. PENALIDADES 13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 13.1.1. Advertência; A').
source_page('doc_ocs_338_2022',36,'! " " # " " $ %& !#!% 13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos; 13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e 13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida. 13.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa. 13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual. 13.5. A aplicação das sanções previstas não impede a rescisão unilateral do Contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo. 14. PRAZO DE VIGÊNCIA DO CONTRATO 14.1. A vigência do Contrato será composta da seguinte forma: 14.1.1. Até 3 (três) meses, contados da assinatura do Contrato, para implantação pela CONTRATADA, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo do Serviço 14.1.2. 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, conforme consta nestas Especificações Técnicas.').
source_page('doc_ocs_338_2022',37,'! " " # " " $ %& !#!% 14.1.3. Caso a futura CONTRATADA seja a atual prestadora do serviço, RTM – Rede de Telecomunicações para o Mercado LTDA, não haverá prazo de implantação e pagamento do referido serviço, conforme disposto no item 14.1.1, e a vigência do contrato, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, se iniciará em 27/03/2023, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 60 (sessenta) meses. 15. EQUILÍBRIO ECONÔMICO-FINANCEIRO 15.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI 15.2. O Contrato poderá ser reajustado anualmente como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. 16. GARANTIA CONTRATUAL E TERMO DE CONFIDENCIALIDADE 16.1. Considerando o que dispõe o art.103, inciso I do Regulamento de Licitações, a exigência de garantia será dispensada nessa licitação visto que o valor máximo da garantia (5% do valor estimado da contratação) é menor que o limite de dispensa de licitação indicado no inciso II do artigo 91. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo: 16.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora, no prazo máximo de 6').
source_page('doc_ocs_338_2022',38,'! " " # " " $ %& !#!% até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. 16.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. Atenção: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um. 17. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 17.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA: 17.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5); 17.1.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5); 17.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5); 17.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 17.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo ?').
source_page('doc_ocs_338_2022',39,'! " " # " " $ %& !#!% vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 17.1.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade - Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; 17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 17.1.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 17.1.9. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 17.1.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5); 17.1.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto; 17.1.12. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017; 17.1.13. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES; 17.1.14. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado; 17.1.15. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA; 5').
source_page('doc_ocs_338_2022',40,'! " " # " " $ %& !#!% 18. VALOR ESTIMADO DA CONTRATAÇÃO 18.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Descrição Quantidade Valor Unitário Valor Total 1. Serviço de Implantação dos acessos ao Sistema de Informações do Banco Central – 1 R$ 3.000,00 R$ 3.000,00 SISBACEN 2. Serviço mensal de acesso ao Sistema de 60 meses R$ 3.082,00 R$ 184.920,00 Informações do Banco Central – SISBACEN Valor Total R$ 187.920,00 @').
source_page('doc_ocs_338_2022',41,'DocuSign Envelope ID: 23968B1A-82F5-4523-B15B-CC537EF73E1E PREGÃO ELETRÔNICO Nº 41/2022 – BNDES LICITANTE: RTM – Rede de Telecomunicações para o Mercado Ltda CNPJ: 03.341.541/0001-71 ENDEREÇO: Rua Líbero Badaró, nº 377, 11º e 26º andares, São Paulo/SP CEP 01009-000 TELEFONE: (11) 2102-7860 E-MAIL: comercial@rtm.net.br REPRESENTANTE LEGAL: ADRIANE DOS SANTOS REGO NACIONALIDADE: Brasileiro (a) ESTADO CIVIL: Solteira PROFISSÃO: Administradora FUNÇÃO NA SOCIEDADE: Diretora de Negócios RG: 05.935.277-3 IFP/RJ CPF: 757.526.977-00 REPRESENTANTE LEGAL: MARCELO HENRIQUES DE CASTRO NACIONALIDADE: Brasileiro (a) ESTADO CIVIL: Casado PROFISSÃO: Economista FUNÇÃO NA SOCIEDADE: Diretor Corporativo RG: 06.280.423-2 Detran/RJ CPF: 871.254.477-91 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃOSOCIAL: RTM – Rede de Telecomunicações para o Mercado Ltda. CNPJ: 03.341.541/0001-71 ENDEREÇO: Rua Líbero Badaró, nº 377, 11º e 26º andares, São Paulo/SP CEP 01009-000 RAZÃO SOCIAL: RTM – Rede de Telecomunicações para o Mercado Ltda. CNPJ: 03.341.541.0002-52 ENDEREÇO: Av. República do Chile, nº 230, 7º andar, Centro, Rio de Janeiro/RJ, CEP 20031-170 DESCRIÇÃO DO OBJETO OFERTADO: Contratação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, através de uma conexão segura e privada – VPN, utilizando o protocolo IPSEC, incluindo o serviço de ativação a partir das dependências do BNDES.').
source_page('doc_ocs_338_2022',42,'DocuSign Envelope ID: 23968B1A-82F5-4523-B15B-CC537EF73E1E Planilha de Formação de Preços Planilha de Formação de Preços Descrição Quantidade Valor Unitário Valor Total 1. Serviço de Implantação dos acessos ao Sistema de Informações do Banco Central – 1 R$ 0,00 R$ 0,00 SISBACEN 2. Serviço mensal de acesso ao Sistema de 60 R$ 2.130,00 R$ 127.800,00 Informações do Banco Central – SISBACEN Valor Total R$ 127.800,00 Valor Global por Extenso: Cento e vinte e sete mil e oitocentos reais O Licitante RTM – Rede de Telecomunicações para o Mercado Ltda. declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 127.800,00 (Cento e vinte e sete mil e oitocentos reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante RTM – Rede de Telecomunicações para o Mercado Ltda. informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro, 05 de dezembro de 2022. ______________________________ ADRIANE DOS SANTOS REGO ______________________________ MARCELO HENRIQUES DE CASTRO').
source_page('doc_ocs_338_2022',43,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Diligência da Atraso na execução do Período sem o Contratada na objeto contratual por culpa serviços e aplicação Contratada execução da Contratada. de penalidades. contratual. Fatos retardadores ou impeditivos da execução do Período sem o Planejamento Contrato próprios do risco Contratada serviço. empresarial. ordinário da atividade empresarial ou da execução. Cumprimento pelo BNDES das Atraso na execução do Período sem o atividades objeto contratual por culpa BNDES Risco Atinente Ao serviço. necessárias a do BNDES Tempo da regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso Aumento do custo fortuito ou de força maior, do produto e/ou do Revisão de preço. BNDES bem como o retardamento serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do Risco da resultado ou de mudança da Aumento ou Planejamento Atividade atividade empresarial, bem diminuição do lucro Contratada tributário. Empresarial como por erro da Contratada da Contratada. na avaliação da hipótese de incidência tributária. 43').
source_page('doc_ocs_338_2022',44,'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Instrumentos Aumento do custo financeiros de Variação da taxa de câmbio do produto e/ou do Contratada proteção cambial serviço. (hedge). Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em Aumento do custo Reajuste anual de geral e para a execução do do produto e/ou do BNDES preço. objeto em particular, tais serviço. como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando Aumento do custo Planejamento superior ao índice de do produto e/ou do Contratado empresarial. reajuste previsto na Cláusula serviço. de Equilíbrio Econômico- Financeiro do Contrato. Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários para pagamento e Riscos trabalhistas e previdenciárias o BNDES, além de compensação com Trabalhista e dos profissionais da eventuais Contratada valores a esta Previdenciário Contratada alocados na honorários devidos, da execução do objeto advocatícios, multas quantia contratual. e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor ou pagamento e Risco Tributário e Débito ou crédito maior que o necessário, ou compensação com Fiscal (não tributário ou fiscal Contratada ainda de ausência de valores a esta tributário). (não tributário). recolhimento, quando devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES. 44').
source_page('doc_ocs_338_2022',45,'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - MINUTA DE TERMO DE CONFIDENCIALIDADE RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, CNPJ n° 03.341.541/0001-71, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 338/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas;').
source_page('doc_ocs_338_2022',46,'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 338/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 338/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 338/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de').
source_page('doc_ocs_338_2022',47,'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 338/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das').
source_page('doc_ocs_338_2022',48,'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 338/2022. De Acordo, Representante Legal do Contratado: ______________________________').
source_page('doc_ocs_338_2022',49,'Lista de Assinaturas Sistema SMD / Trâmite: 90409').
instance_of('contrato_ocs_338_2022','legal_service_agreement').
instance_of('c338_2022_provider','agent').
instance_of('c338_2022_customer','agent').
contract('contrato_ocs_338_2022').
plays_role('c338_2022_provider','hired_service_provider_role','contrato_ocs_338_2022').
plays_role('c338_2022_customer','service_customer_role','contrato_ocs_338_2022').
contract_metadata('contrato_ocs_338_2022','numero_ocs','338/2022').
contract_metadata_source('contrato_ocs_338_2022','numero_ocs','doc_ocs_338_2022',1).
contract_metadata('contrato_ocs_338_2022','numero_sap','4400005296').
contract_metadata_source('contrato_ocs_338_2022','numero_sap','doc_ocs_338_2022',1).
contract_metadata('contrato_ocs_338_2022','contratado','RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA').
contract_metadata_source('contrato_ocs_338_2022','contratado','doc_ocs_338_2022',1).
contract_metadata('contrato_ocs_338_2022','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_338_2022','contratante','doc_ocs_338_2022',1).
contract_metadata('contrato_ocs_338_2022','tipo_contrato','CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source('contrato_ocs_338_2022','tipo_contrato','doc_ocs_338_2022',1).
contract_metadata('contrato_ocs_338_2022','escopo','sisbacen_vpn_access_service').
contract_metadata_source('contrato_ocs_338_2022','escopo','doc_ocs_338_2022',1).
onboarding_scope('doc_ocs_338_2022',pages(1,19),'contract_body').
onboarding_scope('doc_ocs_338_2022',pages(20,40),'technical_specification').
onboarding_scope('doc_ocs_338_2022',pages(41,42),'proposal').
onboarding_scope('doc_ocs_338_2022',pages(43,44),'risk_matrix').
et_document('et_ocs_338_2022','Contrato_OCS_338_2022.pdf','f56a06f9d53ae0b9fcb8e7522a9ee9ff2b5ac62498f450c5c851184aef784869').
et_document_title('et_ocs_338_2022','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_338_2022','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_338_2022','contrato_ocs_338_2022').
et_document_pdf_pages('et_ocs_338_2022',[20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40]).
contract_source_unit('doc_ocs_338_2022',1,'preamble','CONTRATO SAP Nº 4400005296').
contract_source_location('doc_ocs_338_2022',1,[1]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0001','preamble','CONTRATO SAP Nº 4400005296').
clause_of('c338_2022_main_0001','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0001','doc_ocs_338_2022',paragraphs([1])).
contract_provenance_page('c338_2022_main_0001','doc_ocs_338_2022',pages([1])).
contract_source_unit('doc_ocs_338_2022',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_338_2022',2,[1]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, NA FORMA ABAIXO:').
clause_of('c338_2022_main_0002','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0002','doc_ocs_338_2022',paragraphs([2])).
contract_provenance_page('c338_2022_main_0002','doc_ocs_338_2022',pages([1])).
contract_source_unit('doc_ocs_338_2022',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, com sede em São Paulo, São Paulo, na Rua Líbero Badaró, nº 377, 11º e 26º andares, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.341.541/0001-71 e com filial na Av. República do Chile n° 230, 7° andar, Centro, Rio de Janeiro, CEP 20021-170, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.341.541/0002-52, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 41/2022 - BNDES, autorizado em 16/11/2022, por intermédio da IP ATI/DESET nº 32/2022 de 11/11/2022, conforme previsão orçamentária sob rubrica n° 3101300003, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos das Empresas Integrantes do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_338_2022',3,[1]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, com sede em São Paulo, São Paulo, na Rua Líbero Badaró, nº 377, 11º e 26º andares, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.341.541/0001-71 e com filial na Av. República do Chile n° 230, 7° andar, Centro, Rio de Janeiro, CEP 20021-170, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.341.541/0002-52, doravante denominada simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 41/2022 - BNDES, autorizado em 16/11/2022, por intermédio da IP ATI/DESET nº 32/2022 de 11/11/2022, conforme previsão orçamentária sob rubrica n° 3101300003, centro de custo nº BN00004000 – CC TI, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos das Empresas Integrantes do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c338_2022_main_0003','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0003','doc_ocs_338_2022',paragraphs([3])).
contract_provenance_page('c338_2022_main_0003','doc_ocs_338_2022',pages([1])).
contract_source_unit('doc_ocs_338_2022',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de acesso ao Sistema de Informações do Banco Central - SISBACEN, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 41/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_338_2022',4,[1]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de acesso ao Sistema de Informações do Banco Central - SISBACEN, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 41/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c338_2022_main_0004','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0004','doc_ocs_338_2022',paragraphs([4])).
contract_provenance_page('c338_2022_main_0004','doc_ocs_338_2022',pages([1])).
contract_source_unit('doc_ocs_338_2022',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração:').
contract_source_location('doc_ocs_338_2022',5,[1]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração:').
clause_of('c338_2022_main_0005','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0005','doc_ocs_338_2022',paragraphs([5])).
contract_provenance_page('c338_2022_main_0005','doc_ocs_338_2022',pages([1])).
contract_source_unit('doc_ocs_338_2022',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','(i) de até 3 meses, a contar da data de sua assinatura, para a implantação, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo; e (ii) 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo, no que concerne à prestação continuada do serviço objeto do Contrato.').
contract_source_location('doc_ocs_338_2022',6,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0006','CLÁUSULA SEGUNDA – VIGÊNCIA','(i) de até 3 meses, a contar da data de sua assinatura, para a implantação, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo; e (ii) 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo, no que concerne à prestação continuada do serviço objeto do Contrato.').
clause_of('c338_2022_main_0006','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0006','doc_ocs_338_2022',paragraphs([6])).
contract_provenance_page('c338_2022_main_0006','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',7,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_338_2022',7,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0007','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c338_2022_main_0007','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0007','doc_ocs_338_2022',paragraphs([7])).
contract_provenance_page('c338_2022_main_0007','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_338_2022',8,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c338_2022_main_0008','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0008','doc_ocs_338_2022',paragraphs([8])).
contract_provenance_page('c338_2022_main_0008','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',9,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_338_2022',9,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0009','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c338_2022_main_0009','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0009','doc_ocs_338_2022',paragraphs([9])).
contract_provenance_page('c338_2022_main_0009','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',10,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_338_2022',10,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0010','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio da Comissão de Recebimento, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c338_2022_main_0010','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0010','doc_ocs_338_2022',paragraphs([10])).
contract_provenance_page('c338_2022_main_0010','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',11,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 127.800,00 (cento e vinte e sete mil e oitocentos reais) conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_338_2022',11,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0011','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 127.800,00 (cento e vinte e sete mil e oitocentos reais) conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c338_2022_main_0011','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0011','doc_ocs_338_2022',paragraphs([11])).
contract_provenance_page('c338_2022_main_0011','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',12,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_338_2022',12,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0012','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c338_2022_main_0012','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0012','doc_ocs_338_2022',paragraphs([12])).
contract_provenance_page('c338_2022_main_0012','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',13,'CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_338_2022',13,[2]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0013','CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c338_2022_main_0013','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0013','doc_ocs_338_2022',paragraphs([13])).
contract_provenance_page('c338_2022_main_0013','doc_ocs_338_2022',pages([2])).
contract_source_unit('doc_ocs_338_2022',14,'CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_338_2022',14,[3]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0014','CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c338_2022_main_0014','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0014','doc_ocs_338_2022',paragraphs([14])).
contract_provenance_page('c338_2022_main_0014','doc_ocs_338_2022',pages([3])).
contract_source_unit('doc_ocs_338_2022',15,'CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_338_2022',15,[3]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0015','CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c338_2022_main_0015','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0015','doc_ocs_338_2022',paragraphs([15])).
contract_provenance_page('c338_2022_main_0015','doc_ocs_338_2022',pages([3])).
contract_source_unit('doc_ocs_338_2022',16,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao serviço de implantação em parcela única, após a emissão do Termo de Recebimento Definitivo; e o serviço de acesso ao SISBACEN, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_338_2022',16,[3]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0016','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao serviço de implantação em parcela única, após a emissão do Termo de Recebimento Definitivo; e o serviço de acesso ao SISBACEN, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c338_2022_main_0016','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0016','doc_ocs_338_2022',paragraphs([16])).
contract_provenance_page('c338_2022_main_0016','doc_ocs_338_2022',pages([3])).
contract_source_unit('doc_ocs_338_2022',17,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_338_2022',17,[3]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0017','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c338_2022_main_0017','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0017','doc_ocs_338_2022',paragraphs([17])).
contract_provenance_page('c338_2022_main_0017','doc_ocs_338_2022',pages([3])).
contract_source_unit('doc_ocs_338_2022',18,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_338_2022',18,[3]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0018','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c338_2022_main_0018','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0018','doc_ocs_338_2022',paragraphs([18])).
contract_provenance_page('c338_2022_main_0018','doc_ocs_338_2022',pages([3])).
contract_source_unit('doc_ocs_338_2022',19,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_338_2022',19,[3]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0019','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c338_2022_main_0019','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0019','doc_ocs_338_2022',paragraphs([19])).
contract_provenance_page('c338_2022_main_0019','doc_ocs_338_2022',pages([3])).
contract_source_unit('doc_ocs_338_2022',20,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último').
contract_source_location('doc_ocs_338_2022',20,[3]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0020','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último').
clause_of('c338_2022_main_0020','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0020','doc_ocs_338_2022',paragraphs([20])).
contract_provenance_page('c338_2022_main_0020','doc_ocs_338_2022',pages([3])).
contract_source_unit('doc_ocs_338_2022',21,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_338_2022',21,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0021','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c338_2022_main_0021','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0021','doc_ocs_338_2022',paragraphs([21])).
contract_provenance_page('c338_2022_main_0021','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',22,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_338_2022',22,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0022','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c338_2022_main_0022','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0022','doc_ocs_338_2022',paragraphs([22])).
contract_provenance_page('c338_2022_main_0022','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',23,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_338_2022',23,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0023','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c338_2022_main_0023','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0023','doc_ocs_338_2022',paragraphs([23])).
contract_provenance_page('c338_2022_main_0023','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',24,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_338_2022',24,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0024','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c338_2022_main_0024','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0024','doc_ocs_338_2022',paragraphs([24])).
contract_provenance_page('c338_2022_main_0024','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',25,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / II.','II. número SAP do Contrato;').
contract_source_location('doc_ocs_338_2022',25,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0025','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / II.','II. número SAP do Contrato;').
clause_of('c338_2022_main_0025','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0025','doc_ocs_338_2022',paragraphs([25])).
contract_provenance_page('c338_2022_main_0025','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',26,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_338_2022',26,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0026','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c338_2022_main_0026','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0026','doc_ocs_338_2022',paragraphs([26])).
contract_provenance_page('c338_2022_main_0026','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',27,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_338_2022',27,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0027','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c338_2022_main_0027','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0027','doc_ocs_338_2022',paragraphs([27])).
contract_provenance_page('c338_2022_main_0027','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',28,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_338_2022',28,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0028','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c338_2022_main_0028','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0028','doc_ocs_338_2022',paragraphs([28])).
contract_provenance_page('c338_2022_main_0028','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',29,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VI.','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_338_2022',29,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0029','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VI.','VI. período de referência da execução do objeto;').
clause_of('c338_2022_main_0029','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0029','doc_ocs_338_2022',paragraphs([29])).
contract_provenance_page('c338_2022_main_0029','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',30,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_338_2022',30,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0030','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c338_2022_main_0030','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0030','doc_ocs_338_2022',paragraphs([30])).
contract_provenance_page('c338_2022_main_0030','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',31,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_338_2022',31,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0031','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c338_2022_main_0031','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0031','doc_ocs_338_2022',paragraphs([31])).
contract_provenance_page('c338_2022_main_0031','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',32,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_338_2022',32,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0032','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c338_2022_main_0032','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0032','doc_ocs_338_2022',paragraphs([32])).
contract_provenance_page('c338_2022_main_0032','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',33,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_338_2022',33,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0033','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c338_2022_main_0033','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0033','doc_ocs_338_2022',paragraphs([33])).
contract_provenance_page('c338_2022_main_0033','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',34,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_338_2022',34,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0034','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c338_2022_main_0034','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0034','doc_ocs_338_2022',paragraphs([34])).
contract_provenance_page('c338_2022_main_0034','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',35,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_338_2022',35,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0035','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c338_2022_main_0035','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0035','doc_ocs_338_2022',paragraphs([35])).
contract_provenance_page('c338_2022_main_0035','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',36,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_338_2022',36,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0036','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c338_2022_main_0036','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0036','doc_ocs_338_2022',paragraphs([36])).
contract_provenance_page('c338_2022_main_0036','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',37,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_338_2022',37,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0037','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c338_2022_main_0037','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0037','doc_ocs_338_2022',paragraphs([37])).
contract_provenance_page('c338_2022_main_0037','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',38,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_338_2022',38,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0038','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c338_2022_main_0038','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0038','doc_ocs_338_2022',paragraphs([38])).
contract_provenance_page('c338_2022_main_0038','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',39,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício').
contract_source_location('doc_ocs_338_2022',39,[4]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0039','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício').
clause_of('c338_2022_main_0039','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0039','doc_ocs_338_2022',paragraphs([39])).
contract_provenance_page('c338_2022_main_0039','doc_ocs_338_2022',pages([4])).
contract_source_unit('doc_ocs_338_2022',40,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_338_2022',40,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0040','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c338_2022_main_0040','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0040','doc_ocs_338_2022',paragraphs([40])).
contract_provenance_page('c338_2022_main_0040','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',41,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_338_2022',41,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0041','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c338_2022_main_0041','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0041','doc_ocs_338_2022',paragraphs([41])).
contract_provenance_page('c338_2022_main_0041','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',42,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_338_2022',42,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0042','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c338_2022_main_0042','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0042','doc_ocs_338_2022',paragraphs([42])).
contract_provenance_page('c338_2022_main_0042','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',43,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_338_2022',43,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0043','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c338_2022_main_0043','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0043','doc_ocs_338_2022',paragraphs([43])).
contract_provenance_page('c338_2022_main_0043','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',44,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_338_2022',44,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0044','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c338_2022_main_0044','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0044','doc_ocs_338_2022',paragraphs([44])).
contract_provenance_page('c338_2022_main_0044','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',45,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_338_2022',45,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0045','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c338_2022_main_0045','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0045','doc_ocs_338_2022',paragraphs([45])).
contract_provenance_page('c338_2022_main_0045','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',46,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_338_2022',46,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0046','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c338_2022_main_0046','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0046','doc_ocs_338_2022',paragraphs([46])).
contract_provenance_page('c338_2022_main_0046','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',47,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_338_2022',47,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0047','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c338_2022_main_0047','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0047','doc_ocs_338_2022',paragraphs([47])).
contract_provenance_page('c338_2022_main_0047','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',48,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_338_2022',48,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0048','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c338_2022_main_0048','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0048','doc_ocs_338_2022',paragraphs([48])).
contract_provenance_page('c338_2022_main_0048','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',49,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_338_2022',49,[5]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0049','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c338_2022_main_0049','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0049','doc_ocs_338_2022',paragraphs([49])).
contract_provenance_page('c338_2022_main_0049','doc_ocs_338_2022',pages([5])).
contract_source_unit('doc_ocs_338_2022',50,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_338_2022',50,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0050','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c338_2022_main_0050','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0050','doc_ocs_338_2022',paragraphs([50])).
contract_provenance_page('c338_2022_main_0050','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',51,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_338_2022',51,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0051','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c338_2022_main_0051','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0051','doc_ocs_338_2022',paragraphs([51])).
contract_provenance_page('c338_2022_main_0051','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_338_2022',52,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c338_2022_main_0052','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0052','doc_ocs_338_2022',paragraphs([52])).
contract_provenance_page('c338_2022_main_0052','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 05/12/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação ICTI - Índice de Custo de Tecnologia da Informação divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA ou outro índice que vier a substituí-lo, sobre o preço referido na').
contract_source_location('doc_ocs_338_2022',53,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 05/12/2022, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação ICTI - Índice de Custo de Tecnologia da Informação divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA ou outro índice que vier a substituí-lo, sobre o preço referido na').
clause_of('c338_2022_main_0053','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0053','doc_ocs_338_2022',paragraphs([53])).
contract_provenance_page('c338_2022_main_0053','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',54,'Cláusula de Preço deste Instrumento. / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_338_2022',54,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0054','Cláusula de Preço deste Instrumento. / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c338_2022_main_0054','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0054','doc_ocs_338_2022',paragraphs([54])).
contract_provenance_page('c338_2022_main_0054','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',55,'Cláusula de Preço deste Instrumento. / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_338_2022',55,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0055','Cláusula de Preço deste Instrumento. / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c338_2022_main_0055','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0055','doc_ocs_338_2022',paragraphs([55])).
contract_provenance_page('c338_2022_main_0055','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',56,'Cláusula de Preço deste Instrumento. / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_338_2022',56,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0056','Cláusula de Preço deste Instrumento. / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c338_2022_main_0056','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0056','doc_ocs_338_2022',paragraphs([56])).
contract_provenance_page('c338_2022_main_0056','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',57,'Cláusula de Preço deste Instrumento. / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_338_2022',57,[6]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0057','Cláusula de Preço deste Instrumento. / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c338_2022_main_0057','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0057','doc_ocs_338_2022',paragraphs([57])).
contract_provenance_page('c338_2022_main_0057','doc_ocs_338_2022',pages([6])).
contract_source_unit('doc_ocs_338_2022',58,'Cláusula de Preço deste Instrumento. / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_338_2022',58,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0058','Cláusula de Preço deste Instrumento. / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c338_2022_main_0058','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0058','doc_ocs_338_2022',paragraphs([58])).
contract_provenance_page('c338_2022_main_0058','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',59,'Cláusula de Preço deste Instrumento. / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_338_2022',59,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0059','Cláusula de Preço deste Instrumento. / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c338_2022_main_0059','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0059','doc_ocs_338_2022',paragraphs([59])).
contract_provenance_page('c338_2022_main_0059','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',60,'Cláusula de Preço deste Instrumento. / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_338_2022',60,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0060','Cláusula de Preço deste Instrumento. / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c338_2022_main_0060','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0060','doc_ocs_338_2022',paragraphs([60])).
contract_provenance_page('c338_2022_main_0060','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',61,'Cláusula de Preço deste Instrumento. / Parágrafo Quarto / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_338_2022',61,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0061','Cláusula de Preço deste Instrumento. / Parágrafo Quarto / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c338_2022_main_0061','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0061','doc_ocs_338_2022',paragraphs([61])).
contract_provenance_page('c338_2022_main_0061','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',62,'Cláusula de Preço deste Instrumento. / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_338_2022',62,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0062','Cláusula de Preço deste Instrumento. / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c338_2022_main_0062','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0062','doc_ocs_338_2022',paragraphs([62])).
contract_provenance_page('c338_2022_main_0062','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',63,'Cláusula de Preço deste Instrumento. / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_338_2022',63,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0063','Cláusula de Preço deste Instrumento. / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c338_2022_main_0063','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0063','doc_ocs_338_2022',paragraphs([63])).
contract_provenance_page('c338_2022_main_0063','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',64,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_338_2022',64,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0064','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c338_2022_main_0064','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0064','doc_ocs_338_2022',paragraphs([64])).
contract_provenance_page('c338_2022_main_0064','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',65,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_338_2022',65,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0065','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c338_2022_main_0065','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0065','doc_ocs_338_2022',paragraphs([65])).
contract_provenance_page('c338_2022_main_0065','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',66,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_338_2022',66,[7]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0066','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c338_2022_main_0066','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0066','doc_ocs_338_2022',paragraphs([66])).
contract_provenance_page('c338_2022_main_0066','doc_ocs_338_2022',pages([7])).
contract_source_unit('doc_ocs_338_2022',67,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_338_2022',67,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0067','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c338_2022_main_0067','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0067','doc_ocs_338_2022',paragraphs([67])).
contract_provenance_page('c338_2022_main_0067','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',68,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_338_2022',68,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0068','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c338_2022_main_0068','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0068','doc_ocs_338_2022',paragraphs([68])).
contract_provenance_page('c338_2022_main_0068','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',69,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_338_2022',69,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0069','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c338_2022_main_0069','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0069','doc_ocs_338_2022',paragraphs([69])).
contract_provenance_page('c338_2022_main_0069','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',70,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_338_2022',70,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0070','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c338_2022_main_0070','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0070','doc_ocs_338_2022',paragraphs([70])).
contract_provenance_page('c338_2022_main_0070','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',71,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_338_2022',71,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0071','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c338_2022_main_0071','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0071','doc_ocs_338_2022',paragraphs([71])).
contract_provenance_page('c338_2022_main_0071','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',72,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_338_2022',72,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0072','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c338_2022_main_0072','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0072','doc_ocs_338_2022',paragraphs([72])).
contract_provenance_page('c338_2022_main_0072','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',73,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_338_2022',73,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0073','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c338_2022_main_0073','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0073','doc_ocs_338_2022',paragraphs([73])).
contract_provenance_page('c338_2022_main_0073','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',74,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_338_2022',74,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0074','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c338_2022_main_0074','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0074','doc_ocs_338_2022',paragraphs([74])).
contract_provenance_page('c338_2022_main_0074','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',75,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_338_2022',75,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0075','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c338_2022_main_0075','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0075','doc_ocs_338_2022',paragraphs([75])).
contract_provenance_page('c338_2022_main_0075','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',76,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_338_2022',76,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0076','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c338_2022_main_0076','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0076','doc_ocs_338_2022',paragraphs([76])).
contract_provenance_page('c338_2022_main_0076','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',77,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_338_2022',77,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0077','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c338_2022_main_0077','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0077','doc_ocs_338_2022',paragraphs([77])).
contract_provenance_page('c338_2022_main_0077','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',78,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_338_2022',78,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0078','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c338_2022_main_0078','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0078','doc_ocs_338_2022',paragraphs([78])).
contract_provenance_page('c338_2022_main_0078','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',79,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_338_2022',79,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0079','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c338_2022_main_0079','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0079','doc_ocs_338_2022',paragraphs([79])).
contract_provenance_page('c338_2022_main_0079','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',80,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_338_2022',80,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0080','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c338_2022_main_0080','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0080','doc_ocs_338_2022',paragraphs([80])).
contract_provenance_page('c338_2022_main_0080','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',81,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_338_2022',81,[8]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0081','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c338_2022_main_0081','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0081','doc_ocs_338_2022',paragraphs([81])).
contract_provenance_page('c338_2022_main_0081','doc_ocs_338_2022',pages([8])).
contract_source_unit('doc_ocs_338_2022',82,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
contract_source_location('doc_ocs_338_2022',82,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0082','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
clause_of('c338_2022_main_0082','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0082','doc_ocs_338_2022',paragraphs([82])).
contract_provenance_page('c338_2022_main_0082','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',83,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
contract_source_location('doc_ocs_338_2022',83,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0083','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
clause_of('c338_2022_main_0083','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0083','doc_ocs_338_2022',paragraphs([83])).
contract_provenance_page('c338_2022_main_0083','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',84,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
contract_source_location('doc_ocs_338_2022',84,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0084','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
clause_of('c338_2022_main_0084','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0084','doc_ocs_338_2022',paragraphs([84])).
contract_provenance_page('c338_2022_main_0084','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',85,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_338_2022',85,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0085','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c338_2022_main_0085','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0085','doc_ocs_338_2022',paragraphs([85])).
contract_provenance_page('c338_2022_main_0085','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',86,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
contract_source_location('doc_ocs_338_2022',86,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0086','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c338_2022_main_0086','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0086','doc_ocs_338_2022',paragraphs([86])).
contract_provenance_page('c338_2022_main_0086','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',87,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
contract_source_location('doc_ocs_338_2022',87,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0087','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5 do Termo de Referência);').
clause_of('c338_2022_main_0087','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0087','doc_ocs_338_2022',paragraphs([87])).
contract_provenance_page('c338_2022_main_0087','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',88,'CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
contract_source_location('doc_ocs_338_2022',88,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0088','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
clause_of('c338_2022_main_0088','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0088','doc_ocs_338_2022',paragraphs([88])).
contract_provenance_page('c338_2022_main_0088','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',89,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_338_2022',89,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0089','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c338_2022_main_0089','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0089','doc_ocs_338_2022',paragraphs([89])).
contract_provenance_page('c338_2022_main_0089','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',90,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_338_2022',90,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0090','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c338_2022_main_0090','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0090','doc_ocs_338_2022',paragraphs([90])).
contract_provenance_page('c338_2022_main_0090','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',91,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_338_2022',91,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0091','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c338_2022_main_0091','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0091','doc_ocs_338_2022',paragraphs([91])).
contract_provenance_page('c338_2022_main_0091','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',92,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_338_2022',92,[9]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0092','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c338_2022_main_0092','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0092','doc_ocs_338_2022',paragraphs([92])).
contract_provenance_page('c338_2022_main_0092','doc_ocs_338_2022',pages([9])).
contract_source_unit('doc_ocs_338_2022',93,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_338_2022',93,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0093','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c338_2022_main_0093','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0093','doc_ocs_338_2022',paragraphs([93])).
contract_provenance_page('c338_2022_main_0093','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',94,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_338_2022',94,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0094','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c338_2022_main_0094','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0094','doc_ocs_338_2022',paragraphs([94])).
contract_provenance_page('c338_2022_main_0094','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',95,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_338_2022',95,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0095','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c338_2022_main_0095','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0095','doc_ocs_338_2022',paragraphs([95])).
contract_provenance_page('c338_2022_main_0095','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',96,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_338_2022',96,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0096','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c338_2022_main_0096','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0096','doc_ocs_338_2022',paragraphs([96])).
contract_provenance_page('c338_2022_main_0096','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',97,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_338_2022',97,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0097','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c338_2022_main_0097','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0097','doc_ocs_338_2022',paragraphs([97])).
contract_provenance_page('c338_2022_main_0097','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',98,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_338_2022',98,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0098','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c338_2022_main_0098','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0098','doc_ocs_338_2022',paragraphs([98])).
contract_provenance_page('c338_2022_main_0098','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',99,'CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_338_2022',99,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0099','CLÁUSULA DÉCIMA PRIMEIRA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c338_2022_main_0099','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0099','doc_ocs_338_2022',paragraphs([99])).
contract_provenance_page('c338_2022_main_0099','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',100,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_338_2022',100,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0100','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c338_2022_main_0100','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0100','doc_ocs_338_2022',paragraphs([100])).
contract_provenance_page('c338_2022_main_0100','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',101,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_338_2022',101,[10]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0101','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c338_2022_main_0101','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0101','doc_ocs_338_2022',paragraphs([101])).
contract_provenance_page('c338_2022_main_0101','doc_ocs_338_2022',pages([10])).
contract_source_unit('doc_ocs_338_2022',102,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_338_2022',102,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0102','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c338_2022_main_0102','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0102','doc_ocs_338_2022',paragraphs([102])).
contract_provenance_page('c338_2022_main_0102','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',103,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_338_2022',103,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0103','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c338_2022_main_0103','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0103','doc_ocs_338_2022',paragraphs([103])).
contract_provenance_page('c338_2022_main_0103','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',104,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_338_2022',104,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0104','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c338_2022_main_0104','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0104','doc_ocs_338_2022',paragraphs([104])).
contract_provenance_page('c338_2022_main_0104','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',105,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_338_2022',105,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0105','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c338_2022_main_0105','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0105','doc_ocs_338_2022',paragraphs([105])).
contract_provenance_page('c338_2022_main_0105','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',106,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_338_2022',106,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0106','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c338_2022_main_0106','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0106','doc_ocs_338_2022',paragraphs([106])).
contract_provenance_page('c338_2022_main_0106','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',107,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_338_2022',107,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0107','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c338_2022_main_0107','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0107','doc_ocs_338_2022',paragraphs([107])).
contract_provenance_page('c338_2022_main_0107','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',108,'CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / V.','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_338_2022',108,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0108','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / V.','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c338_2022_main_0108','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0108','doc_ocs_338_2022',paragraphs([108])).
contract_provenance_page('c338_2022_main_0108','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',109,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_338_2022',109,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0109','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c338_2022_main_0109','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0109','doc_ocs_338_2022',paragraphs([109])).
contract_provenance_page('c338_2022_main_0109','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',110,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / I.','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_338_2022',110,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0110','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / I.','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c338_2022_main_0110','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0110','doc_ocs_338_2022',paragraphs([110])).
contract_provenance_page('c338_2022_main_0110','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',111,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / II.','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_338_2022',111,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0111','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / II.','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c338_2022_main_0111','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0111','doc_ocs_338_2022',paragraphs([111])).
contract_provenance_page('c338_2022_main_0111','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',112,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / III.','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_338_2022',112,[11]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0112','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / III.','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c338_2022_main_0112','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0112','doc_ocs_338_2022',paragraphs([112])).
contract_provenance_page('c338_2022_main_0112','doc_ocs_338_2022',pages([11])).
contract_source_unit('doc_ocs_338_2022',113,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IV.','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_338_2022',113,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0113','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IV.','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c338_2022_main_0113','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0113','doc_ocs_338_2022',paragraphs([113])).
contract_provenance_page('c338_2022_main_0113','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',114,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / V.','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_338_2022',114,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0114','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / V.','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c338_2022_main_0114','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0114','doc_ocs_338_2022',paragraphs([114])).
contract_provenance_page('c338_2022_main_0114','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',115,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VI.','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_338_2022',115,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0115','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VI.','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c338_2022_main_0115','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0115','doc_ocs_338_2022',paragraphs([115])).
contract_provenance_page('c338_2022_main_0115','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',116,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VII.','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_338_2022',116,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0116','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VII.','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c338_2022_main_0116','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0116','doc_ocs_338_2022',paragraphs([116])).
contract_provenance_page('c338_2022_main_0116','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',117,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VIII.','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_338_2022',117,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0117','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / VIII.','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c338_2022_main_0117','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0117','doc_ocs_338_2022',paragraphs([117])).
contract_provenance_page('c338_2022_main_0117','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',118,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IX.','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_338_2022',118,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0118','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / IX.','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c338_2022_main_0118','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0118','doc_ocs_338_2022',paragraphs([118])).
contract_provenance_page('c338_2022_main_0118','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',119,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / X.','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_338_2022',119,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0119','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / X.','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c338_2022_main_0119','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0119','doc_ocs_338_2022',paragraphs([119])).
contract_provenance_page('c338_2022_main_0119','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',120,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XI.','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_338_2022',120,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0120','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XI.','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c338_2022_main_0120','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0120','doc_ocs_338_2022',paragraphs([120])).
contract_provenance_page('c338_2022_main_0120','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',121,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XII.','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_338_2022',121,[12]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0121','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XII.','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c338_2022_main_0121','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0121','doc_ocs_338_2022',paragraphs([121])).
contract_provenance_page('c338_2022_main_0121','doc_ocs_338_2022',pages([12])).
contract_source_unit('doc_ocs_338_2022',122,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIII.','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_338_2022',122,[13]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0122','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIII.','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c338_2022_main_0122','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0122','doc_ocs_338_2022',paragraphs([122])).
contract_provenance_page('c338_2022_main_0122','doc_ocs_338_2022',pages([13])).
contract_source_unit('doc_ocs_338_2022',123,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIV.','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_338_2022',123,[13]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0123','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / XIV.','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c338_2022_main_0123','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0123','doc_ocs_338_2022',paragraphs([123])).
contract_provenance_page('c338_2022_main_0123','doc_ocs_338_2022',pages([13])).
contract_source_unit('doc_ocs_338_2022',124,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_338_2022',124,[13]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0124','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c338_2022_main_0124','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0124','doc_ocs_338_2022',paragraphs([124])).
contract_provenance_page('c338_2022_main_0124','doc_ocs_338_2022',pages([13])).
contract_source_unit('doc_ocs_338_2022',125,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_338_2022',125,[13]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0125','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c338_2022_main_0125','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0125','doc_ocs_338_2022',paragraphs([125])).
contract_provenance_page('c338_2022_main_0125','doc_ocs_338_2022',pages([13])).
contract_source_unit('doc_ocs_338_2022',126,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_338_2022',126,[13]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0126','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c338_2022_main_0126','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0126','doc_ocs_338_2022',paragraphs([126])).
contract_provenance_page('c338_2022_main_0126','doc_ocs_338_2022',pages([13])).
contract_source_unit('doc_ocs_338_2022',127,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_338_2022',127,[13]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0127','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c338_2022_main_0127','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0127','doc_ocs_338_2022',paragraphs([127])).
contract_provenance_page('c338_2022_main_0127','doc_ocs_338_2022',pages([13])).
contract_source_unit('doc_ocs_338_2022',128,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de').
contract_source_location('doc_ocs_338_2022',128,[13]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0128','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de').
clause_of('c338_2022_main_0128','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0128','doc_ocs_338_2022',paragraphs([128])).
contract_provenance_page('c338_2022_main_0128','doc_ocs_338_2022',pages([13])).
contract_source_unit('doc_ocs_338_2022',129,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_338_2022',129,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0129','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c338_2022_main_0129','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0129','doc_ocs_338_2022',paragraphs([129])).
contract_provenance_page('c338_2022_main_0129','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',130,'CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_338_2022',130,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0130','CLÁUSULA DÉCIMA TERCEIRA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei no 13.709/2018 (Lei Geral de Proteção de Dados-LGPD), bem como informar os titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c338_2022_main_0130','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0130','doc_ocs_338_2022',paragraphs([130])).
contract_provenance_page('c338_2022_main_0130','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',131,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_338_2022',131,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0131','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c338_2022_main_0131','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0131','doc_ocs_338_2022',paragraphs([131])).
contract_provenance_page('c338_2022_main_0131','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',132,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_338_2022',132,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0132','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c338_2022_main_0132','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0132','doc_ocs_338_2022',paragraphs([132])).
contract_provenance_page('c338_2022_main_0132','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',133,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, José Wilson Freire de Oliveira, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_338_2022',133,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0133','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, José Wilson Freire de Oliveira, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c338_2022_main_0133','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0133','doc_ocs_338_2022',paragraphs([133])).
contract_provenance_page('c338_2022_main_0133','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',134,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / III.','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_338_2022',134,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0134','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / III.','III. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c338_2022_main_0134','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0134','doc_ocs_338_2022',paragraphs([134])).
contract_provenance_page('c338_2022_main_0134','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',135,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / IV.','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_338_2022',135,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0135','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / IV.','IV. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c338_2022_main_0135','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0135','doc_ocs_338_2022',paragraphs([135])).
contract_provenance_page('c338_2022_main_0135','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',136,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / V.','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_338_2022',136,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0136','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / V.','V. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c338_2022_main_0136','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0136','doc_ocs_338_2022',paragraphs([136])).
contract_provenance_page('c338_2022_main_0136','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',137,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_338_2022',137,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0137','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c338_2022_main_0137','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0137','doc_ocs_338_2022',paragraphs([137])).
contract_provenance_page('c338_2022_main_0137','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',138,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_338_2022',138,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0138','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c338_2022_main_0138','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0138','doc_ocs_338_2022',paragraphs([138])).
contract_provenance_page('c338_2022_main_0138','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',139,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_338_2022',139,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0139','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
clause_of('c338_2022_main_0139','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0139','doc_ocs_338_2022',paragraphs([139])).
contract_provenance_page('c338_2022_main_0139','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',140,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_338_2022',140,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0140','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c338_2022_main_0140','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0140','doc_ocs_338_2022',paragraphs([140])).
contract_provenance_page('c338_2022_main_0140','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',141,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_338_2022',141,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0141','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c338_2022_main_0141','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0141','doc_ocs_338_2022',paragraphs([141])).
contract_provenance_page('c338_2022_main_0141','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',142,'CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_338_2022',142,[14]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0142','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c338_2022_main_0142','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0142','doc_ocs_338_2022',paragraphs([142])).
contract_provenance_page('c338_2022_main_0142','doc_ocs_338_2022',pages([14])).
contract_source_unit('doc_ocs_338_2022',143,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_338_2022',143,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0143','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, trabalho infantil ou trabalho escravo, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c338_2022_main_0143','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0143','doc_ocs_338_2022',paragraphs([143])).
contract_provenance_page('c338_2022_main_0143','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',144,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_338_2022',144,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0144','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c338_2022_main_0144','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0144','doc_ocs_338_2022',paragraphs([144])).
contract_provenance_page('c338_2022_main_0144','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',145,'CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_338_2022',145,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0145','CLÁUSULA DÉCIMA QUINTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c338_2022_main_0145','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0145','doc_ocs_338_2022',paragraphs([145])).
contract_provenance_page('c338_2022_main_0145','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',146,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_338_2022',146,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0146','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c338_2022_main_0146','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0146','doc_ocs_338_2022',paragraphs([146])).
contract_provenance_page('c338_2022_main_0146','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',147,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_338_2022',147,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0147','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c338_2022_main_0147','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0147','doc_ocs_338_2022',paragraphs([147])).
contract_provenance_page('c338_2022_main_0147','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',148,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_338_2022',148,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0148','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c338_2022_main_0148','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0148','doc_ocs_338_2022',paragraphs([148])).
contract_provenance_page('c338_2022_main_0148','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',149,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_338_2022',149,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0149','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c338_2022_main_0149','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0149','doc_ocs_338_2022',paragraphs([149])).
contract_provenance_page('c338_2022_main_0149','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',150,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_338_2022',150,[15]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0150','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c338_2022_main_0150','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0150','doc_ocs_338_2022',paragraphs([150])).
contract_provenance_page('c338_2022_main_0150','doc_ocs_338_2022',pages([15])).
contract_source_unit('doc_ocs_338_2022',151,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_338_2022',151,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0151','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c338_2022_main_0151','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0151','doc_ocs_338_2022',paragraphs([151])).
contract_provenance_page('c338_2022_main_0151','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',152,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_338_2022',152,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0152','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c338_2022_main_0152','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0152','doc_ocs_338_2022',paragraphs([152])).
contract_provenance_page('c338_2022_main_0152','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',153,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_338_2022',153,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0153','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / I.','I. advertência;').
clause_of('c338_2022_main_0153','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0153','doc_ocs_338_2022',paragraphs([153])).
contract_provenance_page('c338_2022_main_0153','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',154,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_338_2022',154,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0154','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c338_2022_main_0154','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0154','doc_ocs_338_2022',paragraphs([154])).
contract_provenance_page('c338_2022_main_0154','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',155,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_338_2022',155,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0155','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c338_2022_main_0155','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0155','doc_ocs_338_2022',paragraphs([155])).
contract_provenance_page('c338_2022_main_0155','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',156,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_338_2022',156,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0156','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c338_2022_main_0156','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0156','doc_ocs_338_2022',paragraphs([156])).
contract_provenance_page('c338_2022_main_0156','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',157,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_338_2022',157,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0157','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c338_2022_main_0157','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0157','doc_ocs_338_2022',paragraphs([157])).
contract_provenance_page('c338_2022_main_0157','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',158,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_338_2022',158,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0158','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c338_2022_main_0158','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0158','doc_ocs_338_2022',paragraphs([158])).
contract_provenance_page('c338_2022_main_0158','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',159,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_338_2022',159,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0159','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c338_2022_main_0159','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0159','doc_ocs_338_2022',paragraphs([159])).
contract_provenance_page('c338_2022_main_0159','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',160,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_338_2022',160,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0160','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c338_2022_main_0160','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0160','doc_ocs_338_2022',paragraphs([160])).
contract_provenance_page('c338_2022_main_0160','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',161,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_338_2022',161,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0161','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c338_2022_main_0161','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0161','doc_ocs_338_2022',paragraphs([161])).
contract_provenance_page('c338_2022_main_0161','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',162,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_338_2022',162,[16]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0162','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c338_2022_main_0162','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0162','doc_ocs_338_2022',paragraphs([162])).
contract_provenance_page('c338_2022_main_0162','doc_ocs_338_2022',pages([16])).
contract_source_unit('doc_ocs_338_2022',163,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_338_2022',163,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0163','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c338_2022_main_0163','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0163','doc_ocs_338_2022',paragraphs([163])).
contract_provenance_page('c338_2022_main_0163','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',164,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_338_2022',164,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0164','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c338_2022_main_0164','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0164','doc_ocs_338_2022',paragraphs([164])).
contract_provenance_page('c338_2022_main_0164','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',165,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_338_2022',165,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0165','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c338_2022_main_0165','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0165','doc_ocs_338_2022',paragraphs([165])).
contract_provenance_page('c338_2022_main_0165','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',166,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_338_2022',166,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0166','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c338_2022_main_0166','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0166','doc_ocs_338_2022',paragraphs([166])).
contract_provenance_page('c338_2022_main_0166','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',167,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_338_2022',167,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0167','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c338_2022_main_0167','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0167','doc_ocs_338_2022',paragraphs([167])).
contract_provenance_page('c338_2022_main_0167','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',168,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_338_2022',168,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0168','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c338_2022_main_0168','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0168','doc_ocs_338_2022',paragraphs([168])).
contract_provenance_page('c338_2022_main_0168','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',169,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_338_2022',169,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0169','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c338_2022_main_0169','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0169','doc_ocs_338_2022',paragraphs([169])).
contract_provenance_page('c338_2022_main_0169','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',170,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_338_2022',170,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0170','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c338_2022_main_0170','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0170','doc_ocs_338_2022',paragraphs([170])).
contract_provenance_page('c338_2022_main_0170','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',171,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_338_2022',171,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0171','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c338_2022_main_0171','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0171','doc_ocs_338_2022',paragraphs([171])).
contract_provenance_page('c338_2022_main_0171','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',172,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_338_2022',172,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0172','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c338_2022_main_0172','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0172','doc_ocs_338_2022',paragraphs([172])).
contract_provenance_page('c338_2022_main_0172','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',173,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_338_2022',173,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0173','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c338_2022_main_0173','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0173','doc_ocs_338_2022',paragraphs([173])).
contract_provenance_page('c338_2022_main_0173','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',174,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / I.','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_338_2022',174,[17]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0174','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / I.','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c338_2022_main_0174','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0174','doc_ocs_338_2022',paragraphs([174])).
contract_provenance_page('c338_2022_main_0174','doc_ocs_338_2022',pages([17])).
contract_source_unit('doc_ocs_338_2022',175,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_338_2022',175,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0175','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c338_2022_main_0175','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0175','doc_ocs_338_2022',paragraphs([175])).
contract_provenance_page('c338_2022_main_0175','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',176,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / II.','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_338_2022',176,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0176','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / II.','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c338_2022_main_0176','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0176','doc_ocs_338_2022',paragraphs([176])).
contract_provenance_page('c338_2022_main_0176','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',177,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / III.','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_338_2022',177,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0177','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / III.','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c338_2022_main_0177','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0177','doc_ocs_338_2022',paragraphs([177])).
contract_provenance_page('c338_2022_main_0177','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',178,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IV.','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_338_2022',178,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0178','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IV.','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c338_2022_main_0178','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0178','doc_ocs_338_2022',paragraphs([178])).
contract_provenance_page('c338_2022_main_0178','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',179,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / V.','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_338_2022',179,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0179','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / V.','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c338_2022_main_0179','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0179','doc_ocs_338_2022',paragraphs([179])).
contract_provenance_page('c338_2022_main_0179','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',180,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VI.','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_338_2022',180,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0180','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VI.','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c338_2022_main_0180','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0180','doc_ocs_338_2022',paragraphs([180])).
contract_provenance_page('c338_2022_main_0180','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',181,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VII.','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_338_2022',181,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0181','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VII.','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c338_2022_main_0181','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0181','doc_ocs_338_2022',paragraphs([181])).
contract_provenance_page('c338_2022_main_0181','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',182,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VIII.','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_338_2022',182,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0182','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / VIII.','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c338_2022_main_0182','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0182','doc_ocs_338_2022',paragraphs([182])).
contract_provenance_page('c338_2022_main_0182','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',183,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IX.','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_338_2022',183,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0183','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / IX.','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c338_2022_main_0183','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0183','doc_ocs_338_2022',paragraphs([183])).
contract_provenance_page('c338_2022_main_0183','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',184,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / X.','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_338_2022',184,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0184','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / X.','X. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c338_2022_main_0184','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0184','doc_ocs_338_2022',paragraphs([184])).
contract_provenance_page('c338_2022_main_0184','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',185,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_338_2022',185,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0185','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c338_2022_main_0185','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0185','doc_ocs_338_2022',paragraphs([185])).
contract_provenance_page('c338_2022_main_0185','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_338_2022',186,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c338_2022_main_0186','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0186','doc_ocs_338_2022',paragraphs([186])).
contract_provenance_page('c338_2022_main_0186','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',187,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_338_2022',187,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0187','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c338_2022_main_0187','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0187','doc_ocs_338_2022',paragraphs([187])).
contract_provenance_page('c338_2022_main_0187','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',188,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_338_2022',188,[18]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0188','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c338_2022_main_0188','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0188','doc_ocs_338_2022',paragraphs([188])).
contract_provenance_page('c338_2022_main_0188','doc_ocs_338_2022',pages([18])).
contract_source_unit('doc_ocs_338_2022',189,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_338_2022',189,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0189','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c338_2022_main_0189','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0189','doc_ocs_338_2022',paragraphs([189])).
contract_provenance_page('c338_2022_main_0189','doc_ocs_338_2022',pages([19])).
contract_source_unit('doc_ocs_338_2022',190,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_338_2022',190,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0190','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c338_2022_main_0190','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0190','doc_ocs_338_2022',paragraphs([190])).
contract_provenance_page('c338_2022_main_0190','doc_ocs_338_2022',pages([19])).
contract_source_unit('doc_ocs_338_2022',191,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_338_2022',191,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0191','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c338_2022_main_0191','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0191','doc_ocs_338_2022',paragraphs([191])).
contract_provenance_page('c338_2022_main_0191','doc_ocs_338_2022',pages([19])).
contract_source_unit('doc_ocs_338_2022',192,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_338_2022',192,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0192','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste contrato foram conferidas por Marcio Oliveira da Rocha advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c338_2022_main_0192','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0192','doc_ocs_338_2022',paragraphs([192])).
contract_provenance_page('c338_2022_main_0192','doc_ocs_338_2022',pages([19])).
contract_source_unit('doc_ocs_338_2022',193,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_338_2022',193,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0193','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c338_2022_main_0193','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0193','doc_ocs_338_2022',paragraphs([193])).
contract_provenance_page('c338_2022_main_0193','doc_ocs_338_2022',pages([19])).
contract_source_unit('doc_ocs_338_2022',194,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA').
contract_source_location('doc_ocs_338_2022',194,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0194','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA').
clause_of('c338_2022_main_0194','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0194','doc_ocs_338_2022',paragraphs([194])).
contract_provenance_page('c338_2022_main_0194','doc_ocs_338_2022',pages([19])).
contract_source_unit('doc_ocs_338_2022',195,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_338_2022',195,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0195','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
clause_of('c338_2022_main_0195','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0195','doc_ocs_338_2022',paragraphs([195])).
contract_provenance_page('c338_2022_main_0195','doc_ocs_338_2022',pages([19])).
contract_source_unit('doc_ocs_338_2022',196,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_______________________________ _______________________________').
contract_source_location('doc_ocs_338_2022',196,[19]).
contract_clause('contrato_ocs_338_2022','c338_2022_main_0196','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_______________________________ _______________________________').
clause_of('c338_2022_main_0196','contrato_ocs_338_2022').
contract_provenance('c338_2022_main_0196','doc_ocs_338_2022',paragraphs([196])).
contract_provenance_page('c338_2022_main_0196','doc_ocs_338_2022',pages([19])).
et_source_paragraph('et_ocs_338_2022',1,'ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_338_2022',1,'preamble').
et_source_location('et_ocs_338_2022',1,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0001','Anexo I – item preamble','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
clause_of('c338_2022_et_0001','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0001','et_ocs_338_2022',paragraphs([1])).
et_provenance_page('c338_2022_et_0001','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',1,'sisbacen_vpn_access_service','documented_item','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_source_paragraph('et_ocs_338_2022',2,'1. OBJETO').
et_source_item('et_ocs_338_2022',2,'1').
et_source_location('et_ocs_338_2022',2,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0002','Anexo I – item 1','1. OBJETO').
clause_of('c338_2022_et_0002','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0002','et_ocs_338_2022',paragraphs([2])).
et_provenance_page('c338_2022_et_0002','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',2,'sisbacen_vpn_access_service','documented_item','1. OBJETO').
et_source_paragraph('et_ocs_338_2022',3,'1.1. Contratação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, através de uma conexão segura e privada – VPN, utilizando o protocolo SSH (Secure Socket Shell), incluindo o serviço de ativação a partir das dependências do BNDES, conforme estas Especificações Técnicas.').
et_source_item('et_ocs_338_2022',3,'1.1').
et_source_location('et_ocs_338_2022',3,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0003','Anexo I – item 1.1','1.1. Contratação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, através de uma conexão segura e privada – VPN, utilizando o protocolo SSH (Secure Socket Shell), incluindo o serviço de ativação a partir das dependências do BNDES, conforme estas Especificações Técnicas.').
clause_of('c338_2022_et_0003','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0003','et_ocs_338_2022',paragraphs([3])).
et_provenance_page('c338_2022_et_0003','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',3,'sisbacen_vpn_access_service','documented_item','1.1. Contratação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, através de uma conexão segura e privada – VPN, utilizando o protocolo SSH (Secure Socket Shell), incluindo o serviço de ativação a partir das dependências do BNDES, conforme estas Especificações Técnicas.').
et_source_paragraph('et_ocs_338_2022',4,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_338_2022',4,'2').
et_source_location('et_ocs_338_2022',4,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0004','Anexo I – item 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c338_2022_et_0004','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0004','et_ocs_338_2022',paragraphs([4])).
et_provenance_page('c338_2022_et_0004','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',4,'sisbacen_vpn_access_service','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_source_paragraph('et_ocs_338_2022',5,'2.1. O BNDES possui seu datacenter principal e alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo.').
et_source_item('et_ocs_338_2022',5,'2.1').
et_source_location('et_ocs_338_2022',5,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0005','Anexo I – item 2.1','2.1. O BNDES possui seu datacenter principal e alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo.').
clause_of('c338_2022_et_0005','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0005','et_ocs_338_2022',paragraphs([5])).
et_provenance_page('c338_2022_et_0005','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',5,'sisbacen_vpn_access_service','documented_item','2.1. O BNDES possui seu datacenter principal e alternativo no Rio de Janeiro, onde deverão ser prestados os serviços objeto desta especificação técnica, conforme tabela abaixo.').
et_source_paragraph('et_ocs_338_2022',6,'2.2. Em relação ao datacenter alternativo (B), poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do Contrato, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_338_2022',6,'2.2').
et_source_location('et_ocs_338_2022',6,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0006','Anexo I – item 2.2','2.2. Em relação ao datacenter alternativo (B), poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do Contrato, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
clause_of('c338_2022_et_0006','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0006','et_ocs_338_2022',paragraphs([6])).
et_provenance_page('c338_2022_et_0006','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',6,'sisbacen_vpn_access_service','documented_item','2.2. Em relação ao datacenter alternativo (B), poderá haver alteração de endereço dentro do município do Rio de Janeiro na vigência do Contrato, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_source_paragraph('et_ocs_338_2022',7,'3. CONDIÇÕES GERAIS').
et_source_item('et_ocs_338_2022',7,'3').
et_source_location('et_ocs_338_2022',7,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0007','Anexo I – item 3','3. CONDIÇÕES GERAIS').
clause_of('c338_2022_et_0007','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0007','et_ocs_338_2022',paragraphs([7])).
et_provenance_page('c338_2022_et_0007','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',7,'sisbacen_vpn_access_service','documented_item','3. CONDIÇÕES GERAIS').
et_source_paragraph('et_ocs_338_2022',8,'3.1. Poderão participar da licitação somente as empresas credenciadas pelo Banco Central do Brasil, estando relacionadas no seu sítio na Internet ou que apresentem, conforme disposto no item 6.3.3, o documento de credenciamento emitido por aquela instituição.').
et_source_item('et_ocs_338_2022',8,'3.1').
et_source_location('et_ocs_338_2022',8,pages([20])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0008','Anexo I – item 3.1','3.1. Poderão participar da licitação somente as empresas credenciadas pelo Banco Central do Brasil, estando relacionadas no seu sítio na Internet ou que apresentem, conforme disposto no item 6.3.3, o documento de credenciamento emitido por aquela instituição.').
clause_of('c338_2022_et_0008','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0008','et_ocs_338_2022',paragraphs([8])).
et_provenance_page('c338_2022_et_0008','et_ocs_338_2022',pages([20])).
et_specification('et_ocs_338_2022',8,'sisbacen_vpn_access_service','documented_item','3.1. Poderão participar da licitação somente as empresas credenciadas pelo Banco Central do Brasil, estando relacionadas no seu sítio na Internet ou que apresentem, conforme disposto no item 6.3.3, o documento de credenciamento emitido por aquela instituição.').
et_source_paragraph('et_ocs_338_2022',9,'3.2. As especificações descritas ao longo deste documento representam os requisitos essenciais exigidos pelo BNDES, cabendo à CONTRATADA prover todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam utilizados, sem ônus adicional para o BNDES, recursos adicionais e até mesmo superiores para execução dos serviços contratados, desde que não haja prejuízo aos requisitos especificados neste Anexo.').
et_source_item('et_ocs_338_2022',9,'3.2').
et_source_location('et_ocs_338_2022',9,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0009','Anexo I – item 3.2','3.2. As especificações descritas ao longo deste documento representam os requisitos essenciais exigidos pelo BNDES, cabendo à CONTRATADA prover todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam utilizados, sem ônus adicional para o BNDES, recursos adicionais e até mesmo superiores para execução dos serviços contratados, desde que não haja prejuízo aos requisitos especificados neste Anexo.').
clause_of('c338_2022_et_0009','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0009','et_ocs_338_2022',paragraphs([9])).
et_provenance_page('c338_2022_et_0009','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',9,'sisbacen_vpn_access_service','documented_item','3.2. As especificações descritas ao longo deste documento representam os requisitos essenciais exigidos pelo BNDES, cabendo à CONTRATADA prover todos os recursos necessários ao atendimento dos referidos requisitos, sem exceção, nada impedindo, entretanto, que sejam utilizados, sem ônus adicional para o BNDES, recursos adicionais e até mesmo superiores para execução dos serviços contratados, desde que não haja prejuízo aos requisitos especificados neste Anexo.').
et_source_paragraph('et_ocs_338_2022',10,'3.3. Os serviços em tela visam manter o acesso do BNDES ao Banco Central do Brasil, através da contratação de empresa especializada e credenciada na prestação dos serviços de conexão, na modalidade Service Bureau, incluído o estabelecimento de circuitos virtuais do tipo VPN - Virtual Private Networks, via Internet, e os serviços de ativação, suporte e manutenção dos recursos destinado a conexão lógica do BNDES ao Banco Central do Brasil, possibilitando utilizar o sistema SISBACEN.').
et_source_item('et_ocs_338_2022',10,'3.3').
et_source_location('et_ocs_338_2022',10,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0010','Anexo I – item 3.3','3.3. Os serviços em tela visam manter o acesso do BNDES ao Banco Central do Brasil, através da contratação de empresa especializada e credenciada na prestação dos serviços de conexão, na modalidade Service Bureau, incluído o estabelecimento de circuitos virtuais do tipo VPN - Virtual Private Networks, via Internet, e os serviços de ativação, suporte e manutenção dos recursos destinado a conexão lógica do BNDES ao Banco Central do Brasil, possibilitando utilizar o sistema SISBACEN.').
clause_of('c338_2022_et_0010','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0010','et_ocs_338_2022',paragraphs([10])).
et_provenance_page('c338_2022_et_0010','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',10,'sisbacen_vpn_access_service','documented_item','3.3. Os serviços em tela visam manter o acesso do BNDES ao Banco Central do Brasil, através da contratação de empresa especializada e credenciada na prestação dos serviços de conexão, na modalidade Service Bureau, incluído o estabelecimento de circuitos virtuais do tipo VPN - Virtual Private Networks, via Internet, e os serviços de ativação, suporte e manutenção dos recursos destinado a conexão lógica do BNDES ao Banco Central do Brasil, possibilitando utilizar o sistema SISBACEN.').
et_source_paragraph('et_ocs_338_2022',11,'3.4. O serviço prestado pela CONTRATADA via VPN será utilizado pelo BNDES a partir de qualquer uma de suas unidades funcionais com acesso à Internet, inclusive via conexão remota de seus empregados.').
et_source_item('et_ocs_338_2022',11,'3.4').
et_source_location('et_ocs_338_2022',11,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0011','Anexo I – item 3.4','3.4. O serviço prestado pela CONTRATADA via VPN será utilizado pelo BNDES a partir de qualquer uma de suas unidades funcionais com acesso à Internet, inclusive via conexão remota de seus empregados.').
clause_of('c338_2022_et_0011','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0011','et_ocs_338_2022',paragraphs([11])).
et_provenance_page('c338_2022_et_0011','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',11,'sisbacen_vpn_access_service','documented_item','3.4. O serviço prestado pela CONTRATADA via VPN será utilizado pelo BNDES a partir de qualquer uma de suas unidades funcionais com acesso à Internet, inclusive via conexão remota de seus empregados.').
et_source_paragraph('et_ocs_338_2022',12,'4. PROPOSTA DE PREÇOS').
et_source_item('et_ocs_338_2022',12,'4').
et_source_location('et_ocs_338_2022',12,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0012','Anexo I – item 4','4. PROPOSTA DE PREÇOS').
clause_of('c338_2022_et_0012','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0012','et_ocs_338_2022',paragraphs([12])).
et_provenance_page('c338_2022_et_0012','et_ocs_338_2022',pages([21])).
et_tender_requirement('et_ocs_338_2022',12,'4. PROPOSTA DE PREÇOS').
et_source_paragraph('et_ocs_338_2022',13,'4.1. A LICITANTE deverá cotar, em valores unitários e globais, o serviço do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_338_2022',13,'4.1').
et_source_location('et_ocs_338_2022',13,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0013','Anexo I – item 4.1','4.1. A LICITANTE deverá cotar, em valores unitários e globais, o serviço do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
clause_of('c338_2022_et_0013','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0013','et_ocs_338_2022',paragraphs([13])).
et_provenance_page('c338_2022_et_0013','et_ocs_338_2022',pages([21])).
et_tender_requirement('et_ocs_338_2022',13,'4.1. A LICITANTE deverá cotar, em valores unitários e globais, o serviço do objeto da licitação, de acordo com as exigências do edital e seus anexos.').
et_source_paragraph('et_ocs_338_2022',14,'4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_item('et_ocs_338_2022',14,'4.2').
et_source_location('et_ocs_338_2022',14,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0014','Anexo I – item 4.2','4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
clause_of('c338_2022_et_0014','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0014','et_ocs_338_2022',paragraphs([14])).
et_provenance_page('c338_2022_et_0014','et_ocs_338_2022',pages([21])).
et_tender_requirement('et_ocs_338_2022',14,'4.2. A Proposta de Preços deverá conter obrigatoriamente os seguintes itens abaixo relacionados:').
et_source_paragraph('et_ocs_338_2022',15,'4.2.1. Descrição do OBJETO.').
et_source_item('et_ocs_338_2022',15,'4.2.1').
et_source_location('et_ocs_338_2022',15,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0015','Anexo I – item 4.2.1','4.2.1. Descrição do OBJETO.').
clause_of('c338_2022_et_0015','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0015','et_ocs_338_2022',paragraphs([15])).
et_provenance_page('c338_2022_et_0015','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',15,'sisbacen_vpn_access_service','documented_item','4.2.1. Descrição do OBJETO.').
et_source_paragraph('et_ocs_338_2022',16,'4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_item('et_ocs_338_2022',16,'4.2.2').
et_source_location('et_ocs_338_2022',16,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0016','Anexo I – item 4.2.2','4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
clause_of('c338_2022_et_0016','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0016','et_ocs_338_2022',paragraphs([16])).
et_provenance_page('c338_2022_et_0016','et_ocs_338_2022',pages([21])).
et_tender_requirement('et_ocs_338_2022',16,'4.2.2. Identificação da LICITANTE: nome, endereço completo, CEP e CNPJ.').
et_source_paragraph('et_ocs_338_2022',17,'4.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_item('et_ocs_338_2022',17,'4.2.3').
et_source_location('et_ocs_338_2022',17,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0017','Anexo I – item 4.2.3','4.2.3. Identificação do responsável, com seu CPF e e-mail.').
clause_of('c338_2022_et_0017','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0017','et_ocs_338_2022',paragraphs([17])).
et_provenance_page('c338_2022_et_0017','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',17,'sisbacen_vpn_access_service','documented_item','4.2.3. Identificação do responsável, com seu CPF e e-mail.').
et_source_paragraph('et_ocs_338_2022',18,'4.2.4. Data e assinatura do responsável.').
et_source_item('et_ocs_338_2022',18,'4.2.4').
et_source_location('et_ocs_338_2022',18,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0018','Anexo I – item 4.2.4','4.2.4. Data e assinatura do responsável.').
clause_of('c338_2022_et_0018','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0018','et_ocs_338_2022',paragraphs([18])).
et_provenance_page('c338_2022_et_0018','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',18,'sisbacen_vpn_access_service','documented_item','4.2.4. Data e assinatura do responsável.').
et_source_paragraph('et_ocs_338_2022',19,'4.2.5. Prazo de validade da proposta.').
et_source_item('et_ocs_338_2022',19,'4.2.5').
et_source_location('et_ocs_338_2022',19,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0019','Anexo I – item 4.2.5','4.2.5. Prazo de validade da proposta.').
clause_of('c338_2022_et_0019','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0019','et_ocs_338_2022',paragraphs([19])).
et_provenance_page('c338_2022_et_0019','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',19,'sisbacen_vpn_access_service','documented_item','4.2.5. Prazo de validade da proposta.').
et_source_paragraph('et_ocs_338_2022',20,'4.2.6. Descrição do serviço, topologia de rede VPN que será implantada e topologia dos servidores de acesso ao SISBACEN.').
et_source_item('et_ocs_338_2022',20,'4.2.6').
et_source_location('et_ocs_338_2022',20,pages([21])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0020','Anexo I – item 4.2.6','4.2.6. Descrição do serviço, topologia de rede VPN que será implantada e topologia dos servidores de acesso ao SISBACEN.').
clause_of('c338_2022_et_0020','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0020','et_ocs_338_2022',paragraphs([20])).
et_provenance_page('c338_2022_et_0020','et_ocs_338_2022',pages([21])).
et_specification('et_ocs_338_2022',20,'sisbacen_vpn_access_service','documented_item','4.2.6. Descrição do serviço, topologia de rede VPN que será implantada e topologia dos servidores de acesso ao SISBACEN.').
et_source_paragraph('et_ocs_338_2022',21,'4.2.7. Planilhas com as cotações, conforme arquivo digital em formato Excel disponibilizado junto ao edital.').
et_source_item('et_ocs_338_2022',21,'4.2.7').
et_source_location('et_ocs_338_2022',21,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0021','Anexo I – item 4.2.7','4.2.7. Planilhas com as cotações, conforme arquivo digital em formato Excel disponibilizado junto ao edital.').
clause_of('c338_2022_et_0021','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0021','et_ocs_338_2022',paragraphs([21])).
et_provenance_page('c338_2022_et_0021','et_ocs_338_2022',pages([22])).
et_specification('et_ocs_338_2022',21,'sisbacen_vpn_access_service','documented_item','4.2.7. Planilhas com as cotações, conforme arquivo digital em formato Excel disponibilizado junto ao edital.').
et_source_paragraph('et_ocs_338_2022',22,'4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_item('et_ocs_338_2022',22,'4.3').
et_source_location('et_ocs_338_2022',22,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0022','Anexo I – item 4.3','4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
clause_of('c338_2022_et_0022','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0022','et_ocs_338_2022',paragraphs([22])).
et_provenance_page('c338_2022_et_0022','et_ocs_338_2022',pages([22])).
et_tender_requirement('et_ocs_338_2022',22,'4.3. Os preços deverão ser preenchidos obrigatoriamente conforme o respectivo modelo de planilha disponibilizado, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela LICITANTE.').
et_source_paragraph('et_ocs_338_2022',23,'4.4. As descrições constantes no modelo de planilha de preço, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços a serem fornecidos.').
et_source_item('et_ocs_338_2022',23,'4.4').
et_source_location('et_ocs_338_2022',23,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0023','Anexo I – item 4.4','4.4. As descrições constantes no modelo de planilha de preço, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços a serem fornecidos.').
clause_of('c338_2022_et_0023','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0023','et_ocs_338_2022',paragraphs([23])).
et_provenance_page('c338_2022_et_0023','et_ocs_338_2022',pages([22])).
et_specification('et_ocs_338_2022',23,'sisbacen_vpn_access_service','documented_item','4.4. As descrições constantes no modelo de planilha de preço, estão apresentadas sob forma resumida, sendo obrigatória, portanto, a consulta às respectivas especificações neste documento, para a correta definição dos serviços a serem fornecidos.').
et_source_paragraph('et_ocs_338_2022',24,'4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_item('et_ocs_338_2022',24,'4.5').
et_source_location('et_ocs_338_2022',24,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0024','Anexo I – item 4.5','4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
clause_of('c338_2022_et_0024','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0024','et_ocs_338_2022',paragraphs([24])).
et_provenance_page('c338_2022_et_0024','et_ocs_338_2022',pages([22])).
et_specification('et_ocs_338_2022',24,'sisbacen_vpn_access_service','documented_item','4.5. Nos preços cotados deverão estar incluídas todas as despesas com salários, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis.').
et_source_paragraph('et_ocs_338_2022',25,'4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_338_2022',25,'4.6').
et_source_location('et_ocs_338_2022',25,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0025','Anexo I – item 4.6','4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c338_2022_et_0025','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0025','et_ocs_338_2022',paragraphs([25])).
et_provenance_page('c338_2022_et_0025','et_ocs_338_2022',pages([22])).
et_specification('et_ocs_338_2022',25,'sisbacen_vpn_access_service','documented_item','4.6. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_paragraph('et_ocs_338_2022',26,'4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta.').
et_source_item('et_ocs_338_2022',26,'4.7').
et_source_location('et_ocs_338_2022',26,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0026','Anexo I – item 4.7','4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta.').
clause_of('c338_2022_et_0026','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0026','et_ocs_338_2022',paragraphs([26])).
et_provenance_page('c338_2022_et_0026','et_ocs_338_2022',pages([22])).
et_specification('et_ocs_338_2022',26,'sisbacen_vpn_access_service','documented_item','4.7. A Proposta deverá ter prazo de validade não inferior a 60 dias corridos, a partir da data de abertura da proposta.').
et_source_paragraph('et_ocs_338_2022',27,'4.8. O valor global da proposta comercial corresponderá ao somatório dos preços unitários, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_item('et_ocs_338_2022',27,'4.8').
et_source_location('et_ocs_338_2022',27,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0027','Anexo I – item 4.8','4.8. O valor global da proposta comercial corresponderá ao somatório dos preços unitários, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
clause_of('c338_2022_et_0027','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0027','et_ocs_338_2022',paragraphs([27])).
et_provenance_page('c338_2022_et_0027','et_ocs_338_2022',pages([22])).
et_specification('et_ocs_338_2022',27,'sisbacen_vpn_access_service','documented_item','4.8. O valor global da proposta comercial corresponderá ao somatório dos preços unitários, conforme a Planilha de Formação de Preços disponibilizada em arquivo digital no formato Excel.').
et_source_paragraph('et_ocs_338_2022',28,'4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_item('et_ocs_338_2022',28,'4.9').
et_source_location('et_ocs_338_2022',28,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0028','Anexo I – item 4.9','4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
clause_of('c338_2022_et_0028','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0028','et_ocs_338_2022',paragraphs([28])).
et_provenance_page('c338_2022_et_0028','et_ocs_338_2022',pages([22])).
et_tender_requirement('et_ocs_338_2022',28,'4.9. As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços sem anuência do BNDES.').
et_source_paragraph('et_ocs_338_2022',29,'5. REQUISITOS PARA HABILITAÇÃO').
et_source_item('et_ocs_338_2022',29,'5').
et_source_location('et_ocs_338_2022',29,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0029','Anexo I – item 5','5. REQUISITOS PARA HABILITAÇÃO').
clause_of('c338_2022_et_0029','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0029','et_ocs_338_2022',paragraphs([29])).
et_provenance_page('c338_2022_et_0029','et_ocs_338_2022',pages([22])).
et_tender_requirement('et_ocs_338_2022',29,'5. REQUISITOS PARA HABILITAÇÃO').
et_source_paragraph('et_ocs_338_2022',30,'5.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
et_source_item('et_ocs_338_2022',30,'5.1').
et_source_location('et_ocs_338_2022',30,pages([22])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0030','Anexo I – item 5.1','5.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
clause_of('c338_2022_et_0030','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0030','et_ocs_338_2022',paragraphs([30])).
et_provenance_page('c338_2022_et_0030','et_ocs_338_2022',pages([22])).
et_specification('et_ocs_338_2022',30,'sisbacen_vpn_access_service','documented_item','5.1. Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
et_source_paragraph('et_ocs_338_2022',31,'5.1.1. Atestado de Capacidade Técnica, emitido por cliente, que comprove que o LICITANTE presta ou prestou o serviço de acesso ao SISBACEN via TCP/IP, pelo período mínimo de 1 (um) ano.').
et_source_item('et_ocs_338_2022',31,'5.1.1').
et_source_location('et_ocs_338_2022',31,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0031','Anexo I – item 5.1.1','5.1.1. Atestado de Capacidade Técnica, emitido por cliente, que comprove que o LICITANTE presta ou prestou o serviço de acesso ao SISBACEN via TCP/IP, pelo período mínimo de 1 (um) ano.').
clause_of('c338_2022_et_0031','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0031','et_ocs_338_2022',paragraphs([31])).
et_provenance_page('c338_2022_et_0031','et_ocs_338_2022',pages([23])).
et_tender_requirement('et_ocs_338_2022',31,'5.1.1. Atestado de Capacidade Técnica, emitido por cliente, que comprove que o LICITANTE presta ou prestou o serviço de acesso ao SISBACEN via TCP/IP, pelo período mínimo de 1 (um) ano.').
et_source_paragraph('et_ocs_338_2022',32,'5.1.2. Não será aceito somatório de atestados.').
et_source_item('et_ocs_338_2022',32,'5.1.2').
et_source_location('et_ocs_338_2022',32,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0032','Anexo I – item 5.1.2','5.1.2. Não será aceito somatório de atestados.').
clause_of('c338_2022_et_0032','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0032','et_ocs_338_2022',paragraphs([32])).
et_provenance_page('c338_2022_et_0032','et_ocs_338_2022',pages([23])).
et_specification('et_ocs_338_2022',32,'sisbacen_vpn_access_service','documented_item','5.1.2. Não será aceito somatório de atestados.').
et_source_paragraph('et_ocs_338_2022',33,'5.2. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_source_item('et_ocs_338_2022',33,'5.2').
et_source_location('et_ocs_338_2022',33,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0033','Anexo I – item 5.2','5.2. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
clause_of('c338_2022_et_0033','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0033','et_ocs_338_2022',paragraphs([33])).
et_provenance_page('c338_2022_et_0033','et_ocs_338_2022',pages([23])).
et_tender_requirement('et_ocs_338_2022',33,'5.2. Considerando a relevância dos serviços para o BNDES, serão exigidos os índices econômico-financeiros usualmente adotados no âmbito das contratações públicas, quais sejam: Liquidez Geral (LG), Liquidez Corrente (LC) e Solvência Geral (SG), observando-se que, caso os índices apresentem resultado inferior a 1, o Licitante deverá comprovar que possui patrimônio líquido ou capital social de, no mínimo, 10% (dez por cento) do valor da contratação.').
et_source_paragraph('et_ocs_338_2022',34,'6. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_item('et_ocs_338_2022',34,'6').
et_source_location('et_ocs_338_2022',34,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0034','Anexo I – item 6','6. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
clause_of('c338_2022_et_0034','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0034','et_ocs_338_2022',paragraphs([34])).
et_provenance_page('c338_2022_et_0034','et_ocs_338_2022',pages([23])).
et_specification('et_ocs_338_2022',34,'sisbacen_vpn_access_service','documented_item','6. REQUISITOS PARA ACEITAÇÃO DA PROPOSTA').
et_source_paragraph('et_ocs_338_2022',35,'6.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais.').
et_source_item('et_ocs_338_2022',35,'6.1').
et_source_location('et_ocs_338_2022',35,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0035','Anexo I – item 6.1','6.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais.').
clause_of('c338_2022_et_0035','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0035','et_ocs_338_2022',paragraphs([35])).
et_provenance_page('c338_2022_et_0035','et_ocs_338_2022',pages([23])).
et_tender_requirement('et_ocs_338_2022',35,'6.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo disponibilizado junto com o edital, contendo valores unitários mensais e totais.').
et_source_paragraph('et_ocs_338_2022',36,'6.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_item('et_ocs_338_2022',36,'6.2').
et_source_location('et_ocs_338_2022',36,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0036','Anexo I – item 6.2','6.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
clause_of('c338_2022_et_0036','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0036','et_ocs_338_2022',paragraphs([36])).
et_provenance_page('c338_2022_et_0036','et_ocs_338_2022',pages([23])).
et_specification('et_ocs_338_2022',36,'sisbacen_vpn_access_service','documented_item','6.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_paragraph('et_ocs_338_2022',37,'6.3. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_338_2022',37,'6.3').
et_source_location('et_ocs_338_2022',37,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0037','Anexo I – item 6.3','6.3. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c338_2022_et_0037','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0037','et_ocs_338_2022',paragraphs([37])).
et_provenance_page('c338_2022_et_0037','et_ocs_338_2022',pages([23])).
et_specification('et_ocs_338_2022',37,'sisbacen_vpn_access_service','documented_item','6.3. Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_paragraph('et_ocs_338_2022',38,'6.3.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
et_source_item('et_ocs_338_2022',38,'6.3.1').
et_source_location('et_ocs_338_2022',38,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0038','Anexo I – item 6.3.1','6.3.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
clause_of('c338_2022_et_0038','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0038','et_ocs_338_2022',paragraphs([38])).
et_provenance_page('c338_2022_et_0038','et_ocs_338_2022',pages([23])).
et_specification('et_ocs_338_2022',38,'sisbacen_vpn_access_service','documented_item','6.3.1. Declaração de que a proposta comercial atende a todos os prazos, requisitos e especificações técnicas.').
et_source_paragraph('et_ocs_338_2022',39,'6.3.2. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel;').
et_source_item('et_ocs_338_2022',39,'6.3.2').
et_source_location('et_ocs_338_2022',39,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0039','Anexo I – item 6.3.2','6.3.2. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel;').
clause_of('c338_2022_et_0039','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0039','et_ocs_338_2022',paragraphs([39])).
et_provenance_page('c338_2022_et_0039','et_ocs_338_2022',pages([23])).
et_specification('et_ocs_338_2022',39,'sisbacen_vpn_access_service','documented_item','6.3.2. Planilha de preços, conforme modelo de planilha disponibilizada em arquivo digital no formato Excel;').
et_source_paragraph('et_ocs_338_2022',40,'6.3.3. Documento de credenciamento emitido pelo Banco Central do Brasil caso a licitante não esteja relacionada no seu sítio na Internet como autorizada a prestar o serviço objeto desta especificação.').
et_source_item('et_ocs_338_2022',40,'6.3.3').
et_source_location('et_ocs_338_2022',40,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0040','Anexo I – item 6.3.3','6.3.3. Documento de credenciamento emitido pelo Banco Central do Brasil caso a licitante não esteja relacionada no seu sítio na Internet como autorizada a prestar o serviço objeto desta especificação.').
clause_of('c338_2022_et_0040','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0040','et_ocs_338_2022',paragraphs([40])).
et_provenance_page('c338_2022_et_0040','et_ocs_338_2022',pages([23])).
et_tender_requirement('et_ocs_338_2022',40,'6.3.3. Documento de credenciamento emitido pelo Banco Central do Brasil caso a licitante não esteja relacionada no seu sítio na Internet como autorizada a prestar o serviço objeto desta especificação.').
et_source_paragraph('et_ocs_338_2022',41,'6.4. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_338_2022',41,'6.4').
et_source_location('et_ocs_338_2022',41,pages([23])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0041','Anexo I – item 6.4','6.4. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados.').
clause_of('c338_2022_et_0041','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0041','et_ocs_338_2022',paragraphs([41])).
et_provenance_page('c338_2022_et_0041','et_ocs_338_2022',pages([23])).
et_tender_requirement('et_ocs_338_2022',41,'6.4. É facultada ao BNDES a instauração de diligência destinada a esclarecer, detalhar e ou confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta e de eventuais documentos a ela anexados.').
et_source_paragraph('et_ocs_338_2022',42,'7. ESPECIFICAÇÕES DO SERVIÇO').
et_source_item('et_ocs_338_2022',42,'7').
et_source_location('et_ocs_338_2022',42,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0042','Anexo I – item 7','7. ESPECIFICAÇÕES DO SERVIÇO').
clause_of('c338_2022_et_0042','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0042','et_ocs_338_2022',paragraphs([42])).
et_provenance_page('c338_2022_et_0042','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',42,'sisbacen_vpn_access_service','documented_item','7. ESPECIFICAÇÕES DO SERVIÇO').
et_source_paragraph('et_ocs_338_2022',43,'7.1. O serviço contratado será prestado em regime "24x7" - 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana.').
et_source_item('et_ocs_338_2022',43,'7.1').
et_source_location('et_ocs_338_2022',43,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0043','Anexo I – item 7.1','7.1. O serviço contratado será prestado em regime "24x7" - 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana.').
clause_of('c338_2022_et_0043','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0043','et_ocs_338_2022',paragraphs([43])).
et_provenance_page('c338_2022_et_0043','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',43,'sisbacen_vpn_access_service','documented_item','7.1. O serviço contratado será prestado em regime "24x7" - 24 (vinte e quatro) horas por dia e 7 (sete) dias por semana.').
et_source_paragraph('et_ocs_338_2022',44,'7.2. A CONTRATADA deverá fornecer toda infraestrutura e todo o suporte necessário à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos serviços, assegurando os níveis de serviço especificados no item 10 deste Anexo, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
et_source_item('et_ocs_338_2022',44,'7.2').
et_source_location('et_ocs_338_2022',44,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0044','Anexo I – item 7.2','7.2. A CONTRATADA deverá fornecer toda infraestrutura e todo o suporte necessário à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos serviços, assegurando os níveis de serviço especificados no item 10 deste Anexo, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c338_2022_et_0044','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0044','et_ocs_338_2022',paragraphs([44])).
et_provenance_page('c338_2022_et_0044','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',44,'sisbacen_vpn_access_service','documented_item','7.2. A CONTRATADA deverá fornecer toda infraestrutura e todo o suporte necessário à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos serviços, assegurando os níveis de serviço especificados no item 10 deste Anexo, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
et_source_paragraph('et_ocs_338_2022',45,'7.3. Todos os custos com os recursos necessários ao estabelecimento da comunicação entre a Rede do BNDES e o SISBACEN (Sistema do Banco Central) serão de responsabilidade da CONTRATADA.').
et_source_item('et_ocs_338_2022',45,'7.3').
et_source_location('et_ocs_338_2022',45,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0045','Anexo I – item 7.3','7.3. Todos os custos com os recursos necessários ao estabelecimento da comunicação entre a Rede do BNDES e o SISBACEN (Sistema do Banco Central) serão de responsabilidade da CONTRATADA.').
clause_of('c338_2022_et_0045','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0045','et_ocs_338_2022',paragraphs([45])).
et_provenance_page('c338_2022_et_0045','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',45,'sisbacen_vpn_access_service','documented_item','7.3. Todos os custos com os recursos necessários ao estabelecimento da comunicação entre a Rede do BNDES e o SISBACEN (Sistema do Banco Central) serão de responsabilidade da CONTRATADA.').
et_source_paragraph('et_ocs_338_2022',46,'7.4. A CONTRATADA deverá disponibilizar todas as informações necessárias para que a "Equipe Técnica de Acompanhamento dos Serviços" do BNDES, responsável pelo gerenciamento dos serviços contratados, possa fazer o acompanhamento do Contrato.').
et_source_item('et_ocs_338_2022',46,'7.4').
et_source_location('et_ocs_338_2022',46,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0046','Anexo I – item 7.4','7.4. A CONTRATADA deverá disponibilizar todas as informações necessárias para que a "Equipe Técnica de Acompanhamento dos Serviços" do BNDES, responsável pelo gerenciamento dos serviços contratados, possa fazer o acompanhamento do Contrato.').
clause_of('c338_2022_et_0046','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0046','et_ocs_338_2022',paragraphs([46])).
et_provenance_page('c338_2022_et_0046','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',46,'sisbacen_vpn_access_service','documented_item','7.4. A CONTRATADA deverá disponibilizar todas as informações necessárias para que a "Equipe Técnica de Acompanhamento dos Serviços" do BNDES, responsável pelo gerenciamento dos serviços contratados, possa fazer o acompanhamento do Contrato.').
et_source_paragraph('et_ocs_338_2022',47,'7.5. A CONTRATADA deverá possuir instalações redundantes e procedimentos automáticos e de manutenção em caso de desastre (Disaster Recovery System - DRS).').
et_source_item('et_ocs_338_2022',47,'7.5').
et_source_location('et_ocs_338_2022',47,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0047','Anexo I – item 7.5','7.5. A CONTRATADA deverá possuir instalações redundantes e procedimentos automáticos e de manutenção em caso de desastre (Disaster Recovery System - DRS).').
clause_of('c338_2022_et_0047','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0047','et_ocs_338_2022',paragraphs([47])).
et_provenance_page('c338_2022_et_0047','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',47,'sisbacen_vpn_access_service','documented_item','7.5. A CONTRATADA deverá possuir instalações redundantes e procedimentos automáticos e de manutenção em caso de desastre (Disaster Recovery System - DRS).').
et_source_paragraph('et_ocs_338_2022',48,'7.5.1. Os 2 (dois) ambientes de processamento das aplicações utilizadas na solução de acesso ao SISBACEN serão consideradas como os ambientes de produção e redundância da produção (Disaster Recovery em outra instalação física).').
et_source_item('et_ocs_338_2022',48,'7.5.1').
et_source_location('et_ocs_338_2022',48,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0048','Anexo I – item 7.5.1','7.5.1. Os 2 (dois) ambientes de processamento das aplicações utilizadas na solução de acesso ao SISBACEN serão consideradas como os ambientes de produção e redundância da produção (Disaster Recovery em outra instalação física).').
clause_of('c338_2022_et_0048','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0048','et_ocs_338_2022',paragraphs([48])).
et_provenance_page('c338_2022_et_0048','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',48,'sisbacen_vpn_access_service','documented_item','7.5.1. Os 2 (dois) ambientes de processamento das aplicações utilizadas na solução de acesso ao SISBACEN serão consideradas como os ambientes de produção e redundância da produção (Disaster Recovery em outra instalação física).').
et_source_paragraph('et_ocs_338_2022',49,'7.5.2. Os circuitos virtuais fornecidos deverão ser terminados em datacenters diversos da CONTRATADA (ambiente de produção e redundância), de forma que nenhum datacenter da CONTRATADA concentre mais de 50% (cinquenta por cento) dos circuitos virtuais fornecidos.').
et_source_item('et_ocs_338_2022',49,'7.5.2').
et_source_location('et_ocs_338_2022',49,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0049','Anexo I – item 7.5.2','7.5.2. Os circuitos virtuais fornecidos deverão ser terminados em datacenters diversos da CONTRATADA (ambiente de produção e redundância), de forma que nenhum datacenter da CONTRATADA concentre mais de 50% (cinquenta por cento) dos circuitos virtuais fornecidos.').
clause_of('c338_2022_et_0049','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0049','et_ocs_338_2022',paragraphs([49])).
et_provenance_page('c338_2022_et_0049','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',49,'sisbacen_vpn_access_service','documented_item','7.5.2. Os circuitos virtuais fornecidos deverão ser terminados em datacenters diversos da CONTRATADA (ambiente de produção e redundância), de forma que nenhum datacenter da CONTRATADA concentre mais de 50% (cinquenta por cento) dos circuitos virtuais fornecidos.').
et_source_paragraph('et_ocs_338_2022',50,'7.6. O acesso para os terminais virtuais se dará através do estabelecimento 4 (quatro) circuitos virtuais (VPNs simultâneos via Internet), através do protocolo IPsec, entre os datacenters do BNDES e os datacenters da CONTRATADA, utilizando os firewalls e circuitos de Internet do BNDES como origem e os equipamentos e circuitos de Internet da CONTRATADA como destino.').
et_source_item('et_ocs_338_2022',50,'7.6').
et_source_location('et_ocs_338_2022',50,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0050','Anexo I – item 7.6','7.6. O acesso para os terminais virtuais se dará através do estabelecimento 4 (quatro) circuitos virtuais (VPNs simultâneos via Internet), através do protocolo IPsec, entre os datacenters do BNDES e os datacenters da CONTRATADA, utilizando os firewalls e circuitos de Internet do BNDES como origem e os equipamentos e circuitos de Internet da CONTRATADA como destino.').
clause_of('c338_2022_et_0050','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0050','et_ocs_338_2022',paragraphs([50])).
et_provenance_page('c338_2022_et_0050','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',50,'sisbacen_vpn_access_service','documented_item','7.6. O acesso para os terminais virtuais se dará através do estabelecimento 4 (quatro) circuitos virtuais (VPNs simultâneos via Internet), através do protocolo IPsec, entre os datacenters do BNDES e os datacenters da CONTRATADA, utilizando os firewalls e circuitos de Internet do BNDES como origem e os equipamentos e circuitos de Internet da CONTRATADA como destino.').
et_source_paragraph('et_ocs_338_2022',51,'7.7. Os circuitos virtuais (VPNs) deverão utilizar, no mínimo, criptografia AES com chave de 256 bits e autenticação SHA2.').
et_source_item('et_ocs_338_2022',51,'7.7').
et_source_location('et_ocs_338_2022',51,pages([24])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0051','Anexo I – item 7.7','7.7. Os circuitos virtuais (VPNs) deverão utilizar, no mínimo, criptografia AES com chave de 256 bits e autenticação SHA2.').
clause_of('c338_2022_et_0051','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0051','et_ocs_338_2022',paragraphs([51])).
et_provenance_page('c338_2022_et_0051','et_ocs_338_2022',pages([24])).
et_specification('et_ocs_338_2022',51,'sisbacen_vpn_access_service','documented_item','7.7. Os circuitos virtuais (VPNs) deverão utilizar, no mínimo, criptografia AES com chave de 256 bits e autenticação SHA2.').
et_source_paragraph('et_ocs_338_2022',52,'7.8. Os firewalls do BNDES são multihomed. Desta forma, a CONTRATADA deverá permitir, automaticamente, que os endereços de origem para formação dos túneis VPN sejam alterados pelo BNDES a qualquer momento, dentro das faixas de endereçamento utilizadas pelo AS (Autonomous System) do BNDES.').
et_source_item('et_ocs_338_2022',52,'7.8').
et_source_location('et_ocs_338_2022',52,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0052','Anexo I – item 7.8','7.8. Os firewalls do BNDES são multihomed. Desta forma, a CONTRATADA deverá permitir, automaticamente, que os endereços de origem para formação dos túneis VPN sejam alterados pelo BNDES a qualquer momento, dentro das faixas de endereçamento utilizadas pelo AS (Autonomous System) do BNDES.').
clause_of('c338_2022_et_0052','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0052','et_ocs_338_2022',paragraphs([52])).
et_provenance_page('c338_2022_et_0052','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',52,'sisbacen_vpn_access_service','documented_item','7.8. Os firewalls do BNDES são multihomed. Desta forma, a CONTRATADA deverá permitir, automaticamente, que os endereços de origem para formação dos túneis VPN sejam alterados pelo BNDES a qualquer momento, dentro das faixas de endereçamento utilizadas pelo AS (Autonomous System) do BNDES.').
et_source_paragraph('et_ocs_338_2022',53,'7.8.1. ASN: 270694, bloco IPv4: 200.225.100/22, bloco IPv6: 2804:1f42::/32 (caso, ao longo da vigência do Contrato, a CONTRATADA tenha disponibilidade de IPV6).').
et_source_item('et_ocs_338_2022',53,'7.8.1').
et_source_location('et_ocs_338_2022',53,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0053','Anexo I – item 7.8.1','7.8.1. ASN: 270694, bloco IPv4: 200.225.100/22, bloco IPv6: 2804:1f42::/32 (caso, ao longo da vigência do Contrato, a CONTRATADA tenha disponibilidade de IPV6).').
clause_of('c338_2022_et_0053','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0053','et_ocs_338_2022',paragraphs([53])).
et_provenance_page('c338_2022_et_0053','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',53,'sisbacen_vpn_access_service','documented_item','7.8.1. ASN: 270694, bloco IPv4: 200.225.100/22, bloco IPv6: 2804:1f42::/32 (caso, ao longo da vigência do Contrato, a CONTRATADA tenha disponibilidade de IPV6).').
et_source_paragraph('et_ocs_338_2022',54,'7.9. Os circuitos virtuais (VPNs) deverão funcionar sem a necessidade de instalação de roteadores ou outros equipamentos ou softwares nas instalações do BNDES. Portanto, o serviço de ativação compreenderá, apenas, a configuração lógica da VPN e dos terminais virtuais.').
et_source_item('et_ocs_338_2022',54,'7.9').
et_source_location('et_ocs_338_2022',54,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0054','Anexo I – item 7.9','7.9. Os circuitos virtuais (VPNs) deverão funcionar sem a necessidade de instalação de roteadores ou outros equipamentos ou softwares nas instalações do BNDES. Portanto, o serviço de ativação compreenderá, apenas, a configuração lógica da VPN e dos terminais virtuais.').
clause_of('c338_2022_et_0054','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0054','et_ocs_338_2022',paragraphs([54])).
et_provenance_page('c338_2022_et_0054','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',54,'sisbacen_vpn_access_service','documented_item','7.9. Os circuitos virtuais (VPNs) deverão funcionar sem a necessidade de instalação de roteadores ou outros equipamentos ou softwares nas instalações do BNDES. Portanto, o serviço de ativação compreenderá, apenas, a configuração lógica da VPN e dos terminais virtuais.').
et_source_paragraph('et_ocs_338_2022',55,'7.10. A CONTRATADA deverá possuir, no mínimo, 2 (duas) conexões com a Internet, em datacenters diversos (produção e contingência), com capacidade livre e reservada para o BNDES de, no mínimo, 2 (dois) Mbps em cada, por operadoras de telecomunicações e backbones distintos, e dois hosts/firewalls distintos, ligados às respectivas conexões, de forma que o BNDES possa estabelecer os túneis VPN com a CONTRATADA através de circuitos distintos e independentes.').
et_source_item('et_ocs_338_2022',55,'7.10').
et_source_location('et_ocs_338_2022',55,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0055','Anexo I – item 7.10','7.10. A CONTRATADA deverá possuir, no mínimo, 2 (duas) conexões com a Internet, em datacenters diversos (produção e contingência), com capacidade livre e reservada para o BNDES de, no mínimo, 2 (dois) Mbps em cada, por operadoras de telecomunicações e backbones distintos, e dois hosts/firewalls distintos, ligados às respectivas conexões, de forma que o BNDES possa estabelecer os túneis VPN com a CONTRATADA através de circuitos distintos e independentes.').
clause_of('c338_2022_et_0055','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0055','et_ocs_338_2022',paragraphs([55])).
et_provenance_page('c338_2022_et_0055','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',55,'sisbacen_vpn_access_service','documented_item','7.10. A CONTRATADA deverá possuir, no mínimo, 2 (duas) conexões com a Internet, em datacenters diversos (produção e contingência), com capacidade livre e reservada para o BNDES de, no mínimo, 2 (dois) Mbps em cada, por operadoras de telecomunicações e backbones distintos, e dois hosts/firewalls distintos, ligados às respectivas conexões, de forma que o BNDES possa estabelecer os túneis VPN com a CONTRATADA através de circuitos distintos e independentes.').
et_source_paragraph('et_ocs_338_2022',56,'7.11. A CONTRATADA deverá disponibilizar, no mínimo, 25 (vinte e cinco) terminais de acesso ao SISBACEN alocados dinamicamente para os usuários do BNDES.').
et_source_item('et_ocs_338_2022',56,'7.11').
et_source_location('et_ocs_338_2022',56,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0056','Anexo I – item 7.11','7.11. A CONTRATADA deverá disponibilizar, no mínimo, 25 (vinte e cinco) terminais de acesso ao SISBACEN alocados dinamicamente para os usuários do BNDES.').
clause_of('c338_2022_et_0056','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0056','et_ocs_338_2022',paragraphs([56])).
et_provenance_page('c338_2022_et_0056','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',56,'sisbacen_vpn_access_service','documented_item','7.11. A CONTRATADA deverá disponibilizar, no mínimo, 25 (vinte e cinco) terminais de acesso ao SISBACEN alocados dinamicamente para os usuários do BNDES.').
et_source_paragraph('et_ocs_338_2022',57,'7.11.1. Esses terminais serão utilizados pelo BNDES nos ambientes de produção e homologação/teste do SISBACEN disponibilizados pelo Banco Central. Caso o Banco Central venha a disponibilizar outros ambientes, durante a vigência do Contrato, caberá a CONTRATADA disponibilizar o acesso aos novos ambientes, utilizando a infraestrutura contratada de VPN, sem ônus adicional para o BNDES.').
et_source_item('et_ocs_338_2022',57,'7.11.1').
et_source_location('et_ocs_338_2022',57,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0057','Anexo I – item 7.11.1','7.11.1. Esses terminais serão utilizados pelo BNDES nos ambientes de produção e homologação/teste do SISBACEN disponibilizados pelo Banco Central. Caso o Banco Central venha a disponibilizar outros ambientes, durante a vigência do Contrato, caberá a CONTRATADA disponibilizar o acesso aos novos ambientes, utilizando a infraestrutura contratada de VPN, sem ônus adicional para o BNDES.').
clause_of('c338_2022_et_0057','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0057','et_ocs_338_2022',paragraphs([57])).
et_provenance_page('c338_2022_et_0057','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',57,'sisbacen_vpn_access_service','documented_item','7.11.1. Esses terminais serão utilizados pelo BNDES nos ambientes de produção e homologação/teste do SISBACEN disponibilizados pelo Banco Central. Caso o Banco Central venha a disponibilizar outros ambientes, durante a vigência do Contrato, caberá a CONTRATADA disponibilizar o acesso aos novos ambientes, utilizando a infraestrutura contratada de VPN, sem ônus adicional para o BNDES.').
et_source_paragraph('et_ocs_338_2022',58,'7.12. O BNDES poderá utilizar simultaneamente qualquer um dos circuitos virtuais (VPNs) para acessar os terminais virtuais que permitem o acesso ao SISBACEN.').
et_source_item('et_ocs_338_2022',58,'7.12').
et_source_location('et_ocs_338_2022',58,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0058','Anexo I – item 7.12','7.12. O BNDES poderá utilizar simultaneamente qualquer um dos circuitos virtuais (VPNs) para acessar os terminais virtuais que permitem o acesso ao SISBACEN.').
clause_of('c338_2022_et_0058','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0058','et_ocs_338_2022',paragraphs([58])).
et_provenance_page('c338_2022_et_0058','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',58,'sisbacen_vpn_access_service','documented_item','7.12. O BNDES poderá utilizar simultaneamente qualquer um dos circuitos virtuais (VPNs) para acessar os terminais virtuais que permitem o acesso ao SISBACEN.').
et_source_paragraph('et_ocs_338_2022',59,'7.13. O BNDES definirá os endereços IP que serão utilizados pelos servidores de terminais para o acesso ao SISBACEN, de modo a preservar as configurações atualmente em utilização no BNDES. Poderão ser solicitados até 10 (dez) endereços IP diferentes. Caberá a CONTRATADA configurar os NATs adequados em sua rede.').
et_source_item('et_ocs_338_2022',59,'7.13').
et_source_location('et_ocs_338_2022',59,pages([25])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0059','Anexo I – item 7.13','7.13. O BNDES definirá os endereços IP que serão utilizados pelos servidores de terminais para o acesso ao SISBACEN, de modo a preservar as configurações atualmente em utilização no BNDES. Poderão ser solicitados até 10 (dez) endereços IP diferentes. Caberá a CONTRATADA configurar os NATs adequados em sua rede.').
clause_of('c338_2022_et_0059','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0059','et_ocs_338_2022',paragraphs([59])).
et_provenance_page('c338_2022_et_0059','et_ocs_338_2022',pages([25])).
et_specification('et_ocs_338_2022',59,'sisbacen_vpn_access_service','documented_item','7.13. O BNDES definirá os endereços IP que serão utilizados pelos servidores de terminais para o acesso ao SISBACEN, de modo a preservar as configurações atualmente em utilização no BNDES. Poderão ser solicitados até 10 (dez) endereços IP diferentes. Caberá a CONTRATADA configurar os NATs adequados em sua rede.').
et_source_paragraph('et_ocs_338_2022',60,'7.13.1. Todos os demais endereços IP/NATs a serem utilizados pela CONTRATADA deverão ser previamente aprovados pelo BNDES a fim de evitar possíveis conflitos com endereços IP já utilizados em suas redes locais.').
et_source_item('et_ocs_338_2022',60,'7.13.1').
et_source_location('et_ocs_338_2022',60,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0060','Anexo I – item 7.13.1','7.13.1. Todos os demais endereços IP/NATs a serem utilizados pela CONTRATADA deverão ser previamente aprovados pelo BNDES a fim de evitar possíveis conflitos com endereços IP já utilizados em suas redes locais.').
clause_of('c338_2022_et_0060','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0060','et_ocs_338_2022',paragraphs([60])).
et_provenance_page('c338_2022_et_0060','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',60,'sisbacen_vpn_access_service','documented_item','7.13.1. Todos os demais endereços IP/NATs a serem utilizados pela CONTRATADA deverão ser previamente aprovados pelo BNDES a fim de evitar possíveis conflitos com endereços IP já utilizados em suas redes locais.').
et_source_paragraph('et_ocs_338_2022',61,'7.14. O acesso ao SISBACEN será feito por SSH diretamente a partir da rede do BNDES sem a instalação de nenhum outro software que não seja o cliente SSH (Putty, por exemplo), sendo necessário apenas a configuração do endereço IP do servidor de comunicação, previamente definido pelo BNDES. A alocação e a desalocação dos terminais nos servidores da CONTRATADA deverá ocorrer de forma dinâmica e automática.').
et_source_item('et_ocs_338_2022',61,'7.14').
et_source_location('et_ocs_338_2022',61,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0061','Anexo I – item 7.14','7.14. O acesso ao SISBACEN será feito por SSH diretamente a partir da rede do BNDES sem a instalação de nenhum outro software que não seja o cliente SSH (Putty, por exemplo), sendo necessário apenas a configuração do endereço IP do servidor de comunicação, previamente definido pelo BNDES. A alocação e a desalocação dos terminais nos servidores da CONTRATADA deverá ocorrer de forma dinâmica e automática.').
clause_of('c338_2022_et_0061','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0061','et_ocs_338_2022',paragraphs([61])).
et_provenance_page('c338_2022_et_0061','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',61,'sisbacen_vpn_access_service','documented_item','7.14. O acesso ao SISBACEN será feito por SSH diretamente a partir da rede do BNDES sem a instalação de nenhum outro software que não seja o cliente SSH (Putty, por exemplo), sendo necessário apenas a configuração do endereço IP do servidor de comunicação, previamente definido pelo BNDES. A alocação e a desalocação dos terminais nos servidores da CONTRATADA deverá ocorrer de forma dinâmica e automática.').
et_source_paragraph('et_ocs_338_2022',62,'8. REQUISITOS PARA O SUPORTE AO SERVIÇO').
et_source_item('et_ocs_338_2022',62,'8').
et_source_location('et_ocs_338_2022',62,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0062','Anexo I – item 8','8. REQUISITOS PARA O SUPORTE AO SERVIÇO').
clause_of('c338_2022_et_0062','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0062','et_ocs_338_2022',paragraphs([62])).
et_provenance_page('c338_2022_et_0062','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',62,'sisbacen_vpn_access_service','documented_item','8. REQUISITOS PARA O SUPORTE AO SERVIÇO').
et_source_paragraph('et_ocs_338_2022',63,'8.1. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_source_item('et_ocs_338_2022',63,'8.1').
et_source_location('et_ocs_338_2022',63,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0063','Anexo I – item 8.1','8.1. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
clause_of('c338_2022_et_0063','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0063','et_ocs_338_2022',paragraphs([63])).
et_provenance_page('c338_2022_et_0063','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',63,'sisbacen_vpn_access_service','documented_item','8.1. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_source_paragraph('et_ocs_338_2022',64,'8.1.1. Será responsabilidade da CONTRATADA disponibilizar, sem ônus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solução de problemas que afetem a disponibilidade do serviço e na implantação de melhorias ao serviço prestado.').
et_source_item('et_ocs_338_2022',64,'8.1.1').
et_source_location('et_ocs_338_2022',64,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0064','Anexo I – item 8.1.1','8.1.1. Será responsabilidade da CONTRATADA disponibilizar, sem ônus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solução de problemas que afetem a disponibilidade do serviço e na implantação de melhorias ao serviço prestado.').
clause_of('c338_2022_et_0064','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0064','et_ocs_338_2022',paragraphs([64])).
et_provenance_page('c338_2022_et_0064','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',64,'sisbacen_vpn_access_service','documented_item','8.1.1. Será responsabilidade da CONTRATADA disponibilizar, sem ônus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solução de problemas que afetem a disponibilidade do serviço e na implantação de melhorias ao serviço prestado.').
et_source_paragraph('et_ocs_338_2022',65,'8.1.2. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e-mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES (Tempo Máximo de Resolução, conforme item 10.5).').
et_source_item('et_ocs_338_2022',65,'8.1.2').
et_source_location('et_ocs_338_2022',65,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0065','Anexo I – item 8.1.2','8.1.2. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e-mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES (Tempo Máximo de Resolução, conforme item 10.5).').
clause_of('c338_2022_et_0065','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0065','et_ocs_338_2022',paragraphs([65])).
et_provenance_page('c338_2022_et_0065','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',65,'sisbacen_vpn_access_service','documented_item','8.1.2. Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e-mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES (Tempo Máximo de Resolução, conforme item 10.5).').
et_source_paragraph('et_ocs_338_2022',66,'8.2. A implantação de melhorias ao serviço prestado deverá ser sempre previamente acordada entre o BNDES e a CONTRATADA.').
et_source_item('et_ocs_338_2022',66,'8.2').
et_source_location('et_ocs_338_2022',66,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0066','Anexo I – item 8.2','8.2. A implantação de melhorias ao serviço prestado deverá ser sempre previamente acordada entre o BNDES e a CONTRATADA.').
clause_of('c338_2022_et_0066','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0066','et_ocs_338_2022',paragraphs([66])).
et_provenance_page('c338_2022_et_0066','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',66,'sisbacen_vpn_access_service','documented_item','8.2. A implantação de melhorias ao serviço prestado deverá ser sempre previamente acordada entre o BNDES e a CONTRATADA.').
et_source_paragraph('et_ocs_338_2022',67,'8.3. Durante a vigência do Contrato, todas as despesas que se fizerem necessárias para a correção de problemas técnicos e indisponibilidades do serviço contratado, causados por falhas de responsabilidade da CONTRATADA, correrão por sua conta e sob sua exclusiva responsabilidade.').
et_source_item('et_ocs_338_2022',67,'8.3').
et_source_location('et_ocs_338_2022',67,pages([26])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0067','Anexo I – item 8.3','8.3. Durante a vigência do Contrato, todas as despesas que se fizerem necessárias para a correção de problemas técnicos e indisponibilidades do serviço contratado, causados por falhas de responsabilidade da CONTRATADA, correrão por sua conta e sob sua exclusiva responsabilidade.').
clause_of('c338_2022_et_0067','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0067','et_ocs_338_2022',paragraphs([67])).
et_provenance_page('c338_2022_et_0067','et_ocs_338_2022',pages([26])).
et_specification('et_ocs_338_2022',67,'sisbacen_vpn_access_service','documented_item','8.3. Durante a vigência do Contrato, todas as despesas que se fizerem necessárias para a correção de problemas técnicos e indisponibilidades do serviço contratado, causados por falhas de responsabilidade da CONTRATADA, correrão por sua conta e sob sua exclusiva responsabilidade.').
et_source_paragraph('et_ocs_338_2022',68,'8.4. A CONTRATADA deverá emitir relatório de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as ações tomadas para a sua solução, sempre que o BNDES abrir um chamado técnico e demandar o relatório.').
et_source_item('et_ocs_338_2022',68,'8.4').
et_source_location('et_ocs_338_2022',68,pages([26,27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0068','Anexo I – item 8.4','8.4. A CONTRATADA deverá emitir relatório de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as ações tomadas para a sua solução, sempre que o BNDES abrir um chamado técnico e demandar o relatório.').
clause_of('c338_2022_et_0068','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0068','et_ocs_338_2022',paragraphs([68])).
et_provenance_page('c338_2022_et_0068','et_ocs_338_2022',pages([26,27])).
et_specification('et_ocs_338_2022',68,'sisbacen_vpn_access_service','documented_item','8.4. A CONTRATADA deverá emitir relatório de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as ações tomadas para a sua solução, sempre que o BNDES abrir um chamado técnico e demandar o relatório.').
et_source_paragraph('et_ocs_338_2022',69,'8.4.1. O relatório de atendimento técnico deverá ser enviado ao gestor do Contrato, ou a outro empregado do BNDES indicado por aquele, através de correio eletrônico, em até 7 (sete) dias após o fechamento do chamado (Prioridade de nível 3).').
et_source_item('et_ocs_338_2022',69,'8.4.1').
et_source_location('et_ocs_338_2022',69,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0069','Anexo I – item 8.4.1','8.4.1. O relatório de atendimento técnico deverá ser enviado ao gestor do Contrato, ou a outro empregado do BNDES indicado por aquele, através de correio eletrônico, em até 7 (sete) dias após o fechamento do chamado (Prioridade de nível 3).').
clause_of('c338_2022_et_0069','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0069','et_ocs_338_2022',paragraphs([69])).
et_provenance_page('c338_2022_et_0069','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',69,'sisbacen_vpn_access_service','documented_item','8.4.1. O relatório de atendimento técnico deverá ser enviado ao gestor do Contrato, ou a outro empregado do BNDES indicado por aquele, através de correio eletrônico, em até 7 (sete) dias após o fechamento do chamado (Prioridade de nível 3).').
et_source_paragraph('et_ocs_338_2022',70,'8.5. Caso haja necessidade de interrupções programadas no serviço, estas deverão ser solicitadas pela CONTRATADA ao BNDES, com antecedência mínima de 5 (cinco) dias úteis e respeitar as janelas de operação do Sistema Financeiro Nacional e do Banco Central do Brasil.').
et_source_item('et_ocs_338_2022',70,'8.5').
et_source_location('et_ocs_338_2022',70,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0070','Anexo I – item 8.5','8.5. Caso haja necessidade de interrupções programadas no serviço, estas deverão ser solicitadas pela CONTRATADA ao BNDES, com antecedência mínima de 5 (cinco) dias úteis e respeitar as janelas de operação do Sistema Financeiro Nacional e do Banco Central do Brasil.').
clause_of('c338_2022_et_0070','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0070','et_ocs_338_2022',paragraphs([70])).
et_provenance_page('c338_2022_et_0070','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',70,'sisbacen_vpn_access_service','documented_item','8.5. Caso haja necessidade de interrupções programadas no serviço, estas deverão ser solicitadas pela CONTRATADA ao BNDES, com antecedência mínima de 5 (cinco) dias úteis e respeitar as janelas de operação do Sistema Financeiro Nacional e do Banco Central do Brasil.').
et_source_paragraph('et_ocs_338_2022',71,'8.6. Fazem parte do suporte ao serviço de acesso ao Sistema de Informações do Banco Central - SISBACEN, entre outras, as seguintes atividades:').
et_source_item('et_ocs_338_2022',71,'8.6').
et_source_location('et_ocs_338_2022',71,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0071','Anexo I – item 8.6','8.6. Fazem parte do suporte ao serviço de acesso ao Sistema de Informações do Banco Central - SISBACEN, entre outras, as seguintes atividades:').
clause_of('c338_2022_et_0071','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0071','et_ocs_338_2022',paragraphs([71])).
et_provenance_page('c338_2022_et_0071','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',71,'sisbacen_vpn_access_service','documented_item','8.6. Fazem parte do suporte ao serviço de acesso ao Sistema de Informações do Banco Central - SISBACEN, entre outras, as seguintes atividades:').
et_source_paragraph('et_ocs_338_2022',72,'8.6.1. A restauração de falhas que impossibilitem ou degradem a utilização do serviço;').
et_source_item('et_ocs_338_2022',72,'8.6.1').
et_source_location('et_ocs_338_2022',72,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0072','Anexo I – item 8.6.1','8.6.1. A restauração de falhas que impossibilitem ou degradem a utilização do serviço;').
clause_of('c338_2022_et_0072','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0072','et_ocs_338_2022',paragraphs([72])).
et_provenance_page('c338_2022_et_0072','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',72,'sisbacen_vpn_access_service','documented_item','8.6.1. A restauração de falhas que impossibilitem ou degradem a utilização do serviço;').
et_source_paragraph('et_ocs_338_2022',73,'8.6.2. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração do serviço;').
et_source_item('et_ocs_338_2022',73,'8.6.2').
et_source_location('et_ocs_338_2022',73,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0073','Anexo I – item 8.6.2','8.6.2. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração do serviço;').
clause_of('c338_2022_et_0073','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0073','et_ocs_338_2022',paragraphs([73])).
et_provenance_page('c338_2022_et_0073','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',73,'sisbacen_vpn_access_service','documented_item','8.6.2. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração do serviço;').
et_source_paragraph('et_ocs_338_2022',74,'8.6.3. A mudança nas configurações dos equipamentos e softwares da CONTRATADA, quando solicitado pelo BNDES, que se façam necessárias para o correto funcionamento e monitoração do serviço; e').
et_source_item('et_ocs_338_2022',74,'8.6.3').
et_source_location('et_ocs_338_2022',74,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0074','Anexo I – item 8.6.3','8.6.3. A mudança nas configurações dos equipamentos e softwares da CONTRATADA, quando solicitado pelo BNDES, que se façam necessárias para o correto funcionamento e monitoração do serviço; e').
clause_of('c338_2022_et_0074','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0074','et_ocs_338_2022',paragraphs([74])).
et_provenance_page('c338_2022_et_0074','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',74,'sisbacen_vpn_access_service','documented_item','8.6.3. A mudança nas configurações dos equipamentos e softwares da CONTRATADA, quando solicitado pelo BNDES, que se façam necessárias para o correto funcionamento e monitoração do serviço; e').
et_source_paragraph('et_ocs_338_2022',75,'8.6.4. A elaboração de relatórios e demais levantamentos históricos de informações sobre a prestação do serviço, quando solicitado pelo BNDES.').
et_source_item('et_ocs_338_2022',75,'8.6.4').
et_source_location('et_ocs_338_2022',75,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0075','Anexo I – item 8.6.4','8.6.4. A elaboração de relatórios e demais levantamentos históricos de informações sobre a prestação do serviço, quando solicitado pelo BNDES.').
clause_of('c338_2022_et_0075','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0075','et_ocs_338_2022',paragraphs([75])).
et_provenance_page('c338_2022_et_0075','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',75,'sisbacen_vpn_access_service','documented_item','8.6.4. A elaboração de relatórios e demais levantamentos históricos de informações sobre a prestação do serviço, quando solicitado pelo BNDES.').
et_source_paragraph('et_ocs_338_2022',76,'9. IMPLANTAÇÃO DO SERVIÇO').
et_source_item('et_ocs_338_2022',76,'9').
et_source_location('et_ocs_338_2022',76,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0076','Anexo I – item 9','9. IMPLANTAÇÃO DO SERVIÇO').
clause_of('c338_2022_et_0076','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0076','et_ocs_338_2022',paragraphs([76])).
et_provenance_page('c338_2022_et_0076','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',76,'sisbacen_vpn_access_service','documented_item','9. IMPLANTAÇÃO DO SERVIÇO').
et_source_paragraph('et_ocs_338_2022',77,'9.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação dos serviços em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES.').
et_source_item('et_ocs_338_2022',77,'9.1').
et_source_location('et_ocs_338_2022',77,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0077','Anexo I – item 9.1','9.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação dos serviços em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES.').
clause_of('c338_2022_et_0077','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0077','et_ocs_338_2022',paragraphs([77])).
et_provenance_page('c338_2022_et_0077','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',77,'sisbacen_vpn_access_service','documented_item','9.1. A implantação constitui-se na execução de todas as atividades necessárias à colocação dos serviços em funcionamento, obedecendo às características técnicas especificadas e configurações fornecidas pelo BNDES.').
et_source_paragraph('et_ocs_338_2022',78,'9.2. O BNDES poderá aguardar o prazo de até 1 (um) mês para convocar a CONTRATADA para iniciar a implantação do serviço.').
et_source_item('et_ocs_338_2022',78,'9.2').
et_source_location('et_ocs_338_2022',78,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0078','Anexo I – item 9.2','9.2. O BNDES poderá aguardar o prazo de até 1 (um) mês para convocar a CONTRATADA para iniciar a implantação do serviço.').
clause_of('c338_2022_et_0078','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0078','et_ocs_338_2022',paragraphs([78])).
et_provenance_page('c338_2022_et_0078','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',78,'sisbacen_vpn_access_service','documented_item','9.2. O BNDES poderá aguardar o prazo de até 1 (um) mês para convocar a CONTRATADA para iniciar a implantação do serviço.').
et_source_paragraph('et_ocs_338_2022',79,'9.2.1. Caso a CONTRATADA seja a mesma empresa que atualmente presta esse serviço para o BNDES, o BNDES terá até 1 (um) mês para emissão do Termo de Recebimento Definitivo do Serviço. O custo informado pela CONTRATADA para implantação deverá ser igual a zero.').
et_source_item('et_ocs_338_2022',79,'9.2.1').
et_source_location('et_ocs_338_2022',79,pages([27])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0079','Anexo I – item 9.2.1','9.2.1. Caso a CONTRATADA seja a mesma empresa que atualmente presta esse serviço para o BNDES, o BNDES terá até 1 (um) mês para emissão do Termo de Recebimento Definitivo do Serviço. O custo informado pela CONTRATADA para implantação deverá ser igual a zero.').
clause_of('c338_2022_et_0079','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0079','et_ocs_338_2022',paragraphs([79])).
et_provenance_page('c338_2022_et_0079','et_ocs_338_2022',pages([27])).
et_specification('et_ocs_338_2022',79,'sisbacen_vpn_access_service','documented_item','9.2.1. Caso a CONTRATADA seja a mesma empresa que atualmente presta esse serviço para o BNDES, o BNDES terá até 1 (um) mês para emissão do Termo de Recebimento Definitivo do Serviço. O custo informado pela CONTRATADA para implantação deverá ser igual a zero.').
et_source_paragraph('et_ocs_338_2022',80,'9.3. Quando convocada, a CONTRATADA deverá apresentar, em até 10 (dez) dias corridos, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos:').
et_source_item('et_ocs_338_2022',80,'9.3').
et_source_location('et_ocs_338_2022',80,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0080','Anexo I – item 9.3','9.3. Quando convocada, a CONTRATADA deverá apresentar, em até 10 (dez) dias corridos, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos:').
clause_of('c338_2022_et_0080','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0080','et_ocs_338_2022',paragraphs([80])).
et_provenance_page('c338_2022_et_0080','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',80,'sisbacen_vpn_access_service','documented_item','9.3. Quando convocada, a CONTRATADA deverá apresentar, em até 10 (dez) dias corridos, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos:').
et_source_paragraph('et_ocs_338_2022',81,'9.3.1. O cronograma com as datas e ações necessárias para implantação do serviço;').
et_source_item('et_ocs_338_2022',81,'9.3.1').
et_source_location('et_ocs_338_2022',81,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0081','Anexo I – item 9.3.1','9.3.1. O cronograma com as datas e ações necessárias para implantação do serviço;').
clause_of('c338_2022_et_0081','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0081','et_ocs_338_2022',paragraphs([81])).
et_provenance_page('c338_2022_et_0081','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',81,'sisbacen_vpn_access_service','documented_item','9.3.1. O cronograma com as datas e ações necessárias para implantação do serviço;').
et_source_paragraph('et_ocs_338_2022',82,'9.3.2. Os dados de contato e escalation list de atendimento da Central de Atendimento;').
et_source_item('et_ocs_338_2022',82,'9.3.2').
et_source_location('et_ocs_338_2022',82,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0082','Anexo I – item 9.3.2','9.3.2. Os dados de contato e escalation list de atendimento da Central de Atendimento;').
clause_of('c338_2022_et_0082','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0082','et_ocs_338_2022',paragraphs([82])).
et_provenance_page('c338_2022_et_0082','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',82,'sisbacen_vpn_access_service','documented_item','9.3.2. Os dados de contato e escalation list de atendimento da Central de Atendimento;').
et_source_paragraph('et_ocs_338_2022',83,'9.3.3. Os dados para configuração dos softwares necessários no estabelecimento das VPNs e Terminais virtuais (protocolos de configurações de VPN, etc);').
et_source_item('et_ocs_338_2022',83,'9.3.3').
et_source_location('et_ocs_338_2022',83,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0083','Anexo I – item 9.3.3','9.3.3. Os dados para configuração dos softwares necessários no estabelecimento das VPNs e Terminais virtuais (protocolos de configurações de VPN, etc);').
clause_of('c338_2022_et_0083','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0083','et_ocs_338_2022',paragraphs([83])).
et_provenance_page('c338_2022_et_0083','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',83,'sisbacen_vpn_access_service','documented_item','9.3.3. Os dados para configuração dos softwares necessários no estabelecimento das VPNs e Terminais virtuais (protocolos de configurações de VPN, etc);').
et_source_paragraph('et_ocs_338_2022',84,'9.3.4. Endereços IP necessários à utilização e monitoração do serviço;').
et_source_item('et_ocs_338_2022',84,'9.3.4').
et_source_location('et_ocs_338_2022',84,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0084','Anexo I – item 9.3.4','9.3.4. Endereços IP necessários à utilização e monitoração do serviço;').
clause_of('c338_2022_et_0084','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0084','et_ocs_338_2022',paragraphs([84])).
et_provenance_page('c338_2022_et_0084','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',84,'sisbacen_vpn_access_service','documented_item','9.3.4. Endereços IP necessários à utilização e monitoração do serviço;').
et_source_paragraph('et_ocs_338_2022',85,'9.3.5. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_source_item('et_ocs_338_2022',85,'9.3.5').
et_source_location('et_ocs_338_2022',85,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0085','Anexo I – item 9.3.5','9.3.5. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
clause_of('c338_2022_et_0085','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0085','et_ocs_338_2022',paragraphs([85])).
et_provenance_page('c338_2022_et_0085','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',85,'sisbacen_vpn_access_service','documented_item','9.3.5. O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_source_paragraph('et_ocs_338_2022',86,'9.3.6. Indicação dos técnicos responsáveis pela implantação do serviço, incluindo informações necessárias para realizar os contatos.').
et_source_item('et_ocs_338_2022',86,'9.3.6').
et_source_location('et_ocs_338_2022',86,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0086','Anexo I – item 9.3.6','9.3.6. Indicação dos técnicos responsáveis pela implantação do serviço, incluindo informações necessárias para realizar os contatos.').
clause_of('c338_2022_et_0086','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0086','et_ocs_338_2022',paragraphs([86])).
et_provenance_page('c338_2022_et_0086','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',86,'sisbacen_vpn_access_service','documented_item','9.3.6. Indicação dos técnicos responsáveis pela implantação do serviço, incluindo informações necessárias para realizar os contatos.').
et_source_paragraph('et_ocs_338_2022',87,'9.4. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 9.3, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
et_source_item('et_ocs_338_2022',87,'9.4').
et_source_location('et_ocs_338_2022',87,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0087','Anexo I – item 9.4','9.4. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 9.3, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
clause_of('c338_2022_et_0087','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0087','et_ocs_338_2022',paragraphs([87])).
et_provenance_page('c338_2022_et_0087','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',87,'sisbacen_vpn_access_service','documented_item','9.4. A aprovação do Plano de Implantação do Serviço dar-se-á de acordo com os critérios estabelecidos no subitem 9.3, devendo o Gestor do Contrato notificar formalmente a CONTRATADA a data de aprovação do Plano de Implantação do Serviço, o que ocorrerá no prazo de até 5 (cinco) dias corridos, a contar da apresentação do referido plano, desde que não haja incorreções.').
et_source_paragraph('et_ocs_338_2022',88,'9.5. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA, juntamente com a nova avaliação do BNDES.').
et_source_item('et_ocs_338_2022',88,'9.5').
et_source_location('et_ocs_338_2022',88,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0088','Anexo I – item 9.5','9.5. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA, juntamente com a nova avaliação do BNDES.').
clause_of('c338_2022_et_0088','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0088','et_ocs_338_2022',paragraphs([88])).
et_provenance_page('c338_2022_et_0088','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',88,'sisbacen_vpn_access_service','documented_item','9.5. Incorreções no Plano de Implantação do Serviço detectadas pelo Gestor do Contrato serão formalmente encaminhadas a CONTRATADA para que proceda com as correções. Tais Incorreções deverão ser corrigidas em até 5 (cinco) dias corridos, a contar da solicitação de correção encaminhada pelo BNDES à CONTRATADA, juntamente com a nova avaliação do BNDES.').
et_source_paragraph('et_ocs_338_2022',89,'9.6. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 9.3 quando a CONTRATADA terá até 20 (vinte) dias corridos para implantar o serviço previsto nestas especificações técnicas.').
et_source_item('et_ocs_338_2022',89,'9.6').
et_source_location('et_ocs_338_2022',89,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0089','Anexo I – item 9.6','9.6. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 9.3 quando a CONTRATADA terá até 20 (vinte) dias corridos para implantar o serviço previsto nestas especificações técnicas.').
clause_of('c338_2022_et_0089','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0089','et_ocs_338_2022',paragraphs([89])).
et_provenance_page('c338_2022_et_0089','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',89,'sisbacen_vpn_access_service','documented_item','9.6. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 9.3 quando a CONTRATADA terá até 20 (vinte) dias corridos para implantar o serviço previsto nestas especificações técnicas.').
et_source_paragraph('et_ocs_338_2022',90,'9.7. As configurações para ativação do serviço deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES. Atividades a serem realizadas fora deste horário estarão sujeitas à aprovação prévia da equipe do BNDES.').
et_source_item('et_ocs_338_2022',90,'9.7').
et_source_location('et_ocs_338_2022',90,pages([28])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0090','Anexo I – item 9.7','9.7. As configurações para ativação do serviço deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES. Atividades a serem realizadas fora deste horário estarão sujeitas à aprovação prévia da equipe do BNDES.').
clause_of('c338_2022_et_0090','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0090','et_ocs_338_2022',paragraphs([90])).
et_provenance_page('c338_2022_et_0090','et_ocs_338_2022',pages([28])).
et_specification('et_ocs_338_2022',90,'sisbacen_vpn_access_service','documented_item','9.7. As configurações para ativação do serviço deverão ocorrer em finais de semana, feriados ou em dias úteis fora do horário compreendido entre 9:00 e 20:00 horas, com vistas a minimizar o impacto à disponibilidade dos sistemas e do ambiente de Tecnologia da Informação do BNDES. Atividades a serem realizadas fora deste horário estarão sujeitas à aprovação prévia da equipe do BNDES.').
et_source_paragraph('et_ocs_338_2022',91,'9.8. A implantação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 5 (cinco) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço somente quando o acesso ao sistema SISBACEN e requisitos do item 7 estiverem atendidos.').
et_source_item('et_ocs_338_2022',91,'9.8').
et_source_location('et_ocs_338_2022',91,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0091','Anexo I – item 9.8','9.8. A implantação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 5 (cinco) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço somente quando o acesso ao sistema SISBACEN e requisitos do item 7 estiverem atendidos.').
clause_of('c338_2022_et_0091','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0091','et_ocs_338_2022',paragraphs([91])).
et_provenance_page('c338_2022_et_0091','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',91,'sisbacen_vpn_access_service','documented_item','9.8. A implantação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN somente será considerada aceita após sua aprovação pelo Gestor do Contrato, que ocorrerá em até 5 (cinco) dias corridos após a notificação da CONTRATADA da conclusão da implantação do serviço. O BNDES emitirá o Termo de Recebimento Definitivo do Serviço somente quando o acesso ao sistema SISBACEN e requisitos do item 7 estiverem atendidos.').
et_source_paragraph('et_ocs_338_2022',92,'9.9. Incorreções na implantação do serviço detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas à CONTRATADA, para que proceda com as correções em até 5 (cinco) dias corridos, juntamente com a nova avaliação do BNDES, a contar da solicitação de correção encaminhada pelo BNDES.').
et_source_item('et_ocs_338_2022',92,'9.9').
et_source_location('et_ocs_338_2022',92,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0092','Anexo I – item 9.9','9.9. Incorreções na implantação do serviço detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas à CONTRATADA, para que proceda com as correções em até 5 (cinco) dias corridos, juntamente com a nova avaliação do BNDES, a contar da solicitação de correção encaminhada pelo BNDES.').
clause_of('c338_2022_et_0092','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0092','et_ocs_338_2022',paragraphs([92])).
et_provenance_page('c338_2022_et_0092','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',92,'sisbacen_vpn_access_service','documented_item','9.9. Incorreções na implantação do serviço detectadas pela Equipe Técnica de Acompanhamento dos Serviços serão formalmente encaminhadas à CONTRATADA, para que proceda com as correções em até 5 (cinco) dias corridos, juntamente com a nova avaliação do BNDES, a contar da solicitação de correção encaminhada pelo BNDES.').
et_source_paragraph('et_ocs_338_2022',93,'9.10. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, conforme item 9.8.').
et_source_item('et_ocs_338_2022',93,'9.10').
et_source_location('et_ocs_338_2022',93,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0093','Anexo I – item 9.10','9.10. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, conforme item 9.8.').
clause_of('c338_2022_et_0093','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0093','et_ocs_338_2022',paragraphs([93])).
et_provenance_page('c338_2022_et_0093','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',93,'sisbacen_vpn_access_service','documented_item','9.10. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN terá vigência de 60 (sessenta) meses contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, conforme item 9.8.').
et_source_paragraph('et_ocs_338_2022',94,'9.11. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
et_source_item('et_ocs_338_2022',94,'9.11').
et_source_location('et_ocs_338_2022',94,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0094','Anexo I – item 9.11','9.11. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
clause_of('c338_2022_et_0094','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0094','et_ocs_338_2022',paragraphs([94])).
et_provenance_page('c338_2022_et_0094','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',94,'sisbacen_vpn_access_service','documented_item','9.11. O Gestor do Contrato poderá alterar o prazo das etapas previstas no item 9 desde que o prazo total da implantação não seja ultrapassado e a alteração não prejudique as atividades do BNDES e o prazo final estabelecido para a CONTRATADA. Tal necessidade de ajuste pode decorrer dos parâmetros de implantação definidos durante a fase de planejamento da implantação ou dificuldade em determinadas fases, por exemplo.').
et_source_paragraph('et_ocs_338_2022',95,'10. NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_338_2022',95,'10').
et_source_location('et_ocs_338_2022',95,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0095','Anexo I – item 10','10. NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
clause_of('c338_2022_et_0095','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0095','et_ocs_338_2022',paragraphs([95])).
et_provenance_page('c338_2022_et_0095','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',95,'sisbacen_vpn_access_service','documented_item','10. NÍVEIS DE SERVIÇO E AJUSTES DE PAGAMENTO').
et_source_paragraph('et_ocs_338_2022',96,'10.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_338_2022',96,'10.1').
et_source_location('et_ocs_338_2022',96,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0096','Anexo I – item 10.1','10.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c338_2022_et_0096','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0096','et_ocs_338_2022',paragraphs([96])).
et_provenance_page('c338_2022_et_0096','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',96,'sisbacen_vpn_access_service','documented_item','10.1. Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_paragraph('et_ocs_338_2022',97,'10.2. A violação de qualquer um dos níveis de serviço, definidos no Contrato que vier a ser firmado, só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir:').
et_source_item('et_ocs_338_2022',97,'10.2').
et_source_location('et_ocs_338_2022',97,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0097','Anexo I – item 10.2','10.2. A violação de qualquer um dos níveis de serviço, definidos no Contrato que vier a ser firmado, só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir:').
clause_of('c338_2022_et_0097','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0097','et_ocs_338_2022',paragraphs([97])).
et_provenance_page('c338_2022_et_0097','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',97,'sisbacen_vpn_access_service','documented_item','10.2. A violação de qualquer um dos níveis de serviço, definidos no Contrato que vier a ser firmado, só poderá ser desconsiderada pelo BNDES quando for decorrente de uma das seguintes ocorrências, descritas a seguir:').
et_source_paragraph('et_ocs_338_2022',98,'10.2.1. Falha em algum equipamento de propriedade do BNDES;').
et_source_item('et_ocs_338_2022',98,'10.2.1').
et_source_location('et_ocs_338_2022',98,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0098','Anexo I – item 10.2.1','10.2.1. Falha em algum equipamento de propriedade do BNDES;').
clause_of('c338_2022_et_0098','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0098','et_ocs_338_2022',paragraphs([98])).
et_provenance_page('c338_2022_et_0098','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',98,'sisbacen_vpn_access_service','documented_item','10.2.1. Falha em algum equipamento de propriedade do BNDES;').
et_source_paragraph('et_ocs_338_2022',99,'10.2.2. Falha decorrente de procedimentos operacionais do BNDES;').
et_source_item('et_ocs_338_2022',99,'10.2.2').
et_source_location('et_ocs_338_2022',99,pages([29])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0099','Anexo I – item 10.2.2','10.2.2. Falha decorrente de procedimentos operacionais do BNDES;').
clause_of('c338_2022_et_0099','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0099','et_ocs_338_2022',paragraphs([99])).
et_provenance_page('c338_2022_et_0099','et_ocs_338_2022',pages([29])).
et_specification('et_ocs_338_2022',99,'sisbacen_vpn_access_service','documented_item','10.2.2. Falha decorrente de procedimentos operacionais do BNDES;').
et_source_paragraph('et_ocs_338_2022',100,'10.2.3. Falha comprovadamente ocasionada pelo provedor do serviço SISBACEN (Banco Central);').
et_source_item('et_ocs_338_2022',100,'10.2.3').
et_source_location('et_ocs_338_2022',100,pages([30])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0100','Anexo I – item 10.2.3','10.2.3. Falha comprovadamente ocasionada pelo provedor do serviço SISBACEN (Banco Central);').
clause_of('c338_2022_et_0100','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0100','et_ocs_338_2022',paragraphs([100])).
et_provenance_page('c338_2022_et_0100','et_ocs_338_2022',pages([30])).
et_specification('et_ocs_338_2022',100,'sisbacen_vpn_access_service','documented_item','10.2.3. Falha comprovadamente ocasionada pelo provedor do serviço SISBACEN (Banco Central);').
et_source_paragraph('et_ocs_338_2022',101,'10.2.4. Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre as partes.').
et_source_item('et_ocs_338_2022',101,'10.2.4').
et_source_location('et_ocs_338_2022',101,pages([30])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0101','Anexo I – item 10.2.4','10.2.4. Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre as partes.').
clause_of('c338_2022_et_0101','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0101','et_ocs_338_2022',paragraphs([101])).
et_provenance_page('c338_2022_et_0101','et_ocs_338_2022',pages([30])).
et_specification('et_ocs_338_2022',101,'sisbacen_vpn_access_service','documented_item','10.2.4. Eventual interrupção programada, quando necessária ao aprimoramento e à implantação de adequações do serviço, desde que previamente negociada entre as partes.').
et_source_paragraph('et_ocs_338_2022',102,'10.3. Na hipótese do não atendimento dos prazos estabelecidos no item 9, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa prevista no item 13.1.2.').
et_source_item('et_ocs_338_2022',102,'10.3').
et_source_location('et_ocs_338_2022',102,pages([30])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0102','Anexo I – item 10.3','10.3. Na hipótese do não atendimento dos prazos estabelecidos no item 9, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa prevista no item 13.1.2.').
clause_of('c338_2022_et_0102','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0102','et_ocs_338_2022',paragraphs([102])).
et_provenance_page('c338_2022_et_0102','et_ocs_338_2022',pages([30])).
et_specification('et_ocs_338_2022',102,'sisbacen_vpn_access_service','documented_item','10.3. Na hipótese do não atendimento dos prazos estabelecidos no item 9, fica fixada a seguinte regra de ajuste no pagamento da instalação/implantação: Período de Ajuste no pagamento do serviço de descumprimento implantação De 1(um) até 30 (trinta) Redução de 0,5% (cinco décimos por cento) do dias corridos de atraso pagamento referente ao valor da implantação por dia corrido de atraso. Superior a 30 (trinta) dias Redução de 15% (quinze por cento) do corridos de atraso pagamento referente ao valor da implantação e multa prevista no item 13.1.2.').
et_source_paragraph('et_ocs_338_2022',103,'10.4. Os ajustes de pagamento estabelecidos no subitem 10.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o respectivo Termo de Recebimento Definitivo do Serviço.').
et_source_item('et_ocs_338_2022',103,'10.4').
et_source_location('et_ocs_338_2022',103,pages([30])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0103','Anexo I – item 10.4','10.4. Os ajustes de pagamento estabelecidos no subitem 10.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o respectivo Termo de Recebimento Definitivo do Serviço.').
clause_of('c338_2022_et_0103','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0103','et_ocs_338_2022',paragraphs([103])).
et_provenance_page('c338_2022_et_0103','et_ocs_338_2022',pages([30])).
et_specification('et_ocs_338_2022',103,'sisbacen_vpn_access_service','documented_item','10.4. Os ajustes de pagamento estabelecidos no subitem 10.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o respectivo Termo de Recebimento Definitivo do Serviço.').
et_source_paragraph('et_ocs_338_2022',104,'10.5. Para os chamados de suporte técnico, definidos no item 8, os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados no instante de sua abertura, bem como os prazos para resolução de cada tipo de chamado são apresentados na tabela a seguir: Prioridade Evento gerador Tempo Máximo de Resolução Nível 0 Falhas que impossibilitem a Até 2 (duas) horas corridas utilização do serviço Nível 1 Falhas que não impossibilitem a Até 6 (seis) horas corridas utilização do serviço Nível 2 Necessidade de mudança em Até 3 (três) dias corridos configurações não relacionadas à interrupção do serviço Nível 3 Outras necessidades de atuação Até 7 (sete) dias corridos técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e outras Até 30 (trinta) dias corridos necessidades administrativas relativas à gestão do contrato/ prestação do serviço;').
et_source_item('et_ocs_338_2022',104,'10.5').
et_source_location('et_ocs_338_2022',104,pages([30])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0104','Anexo I – item 10.5','10.5. Para os chamados de suporte técnico, definidos no item 8, os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados no instante de sua abertura, bem como os prazos para resolução de cada tipo de chamado são apresentados na tabela a seguir: Prioridade Evento gerador Tempo Máximo de Resolução Nível 0 Falhas que impossibilitem a Até 2 (duas) horas corridas utilização do serviço Nível 1 Falhas que não impossibilitem a Até 6 (seis) horas corridas utilização do serviço Nível 2 Necessidade de mudança em Até 3 (três) dias corridos configurações não relacionadas à interrupção do serviço Nível 3 Outras necessidades de atuação Até 7 (sete) dias corridos técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e outras Até 30 (trinta) dias corridos necessidades administrativas relativas à gestão do contrato/ prestação do serviço;').
clause_of('c338_2022_et_0104','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0104','et_ocs_338_2022',paragraphs([104])).
et_provenance_page('c338_2022_et_0104','et_ocs_338_2022',pages([30])).
et_specification('et_ocs_338_2022',104,'sisbacen_vpn_access_service','documented_item','10.5. Para os chamados de suporte técnico, definidos no item 8, os critérios que serão utilizados pela equipe do BNDES para a classificação dos chamados no instante de sua abertura, bem como os prazos para resolução de cada tipo de chamado são apresentados na tabela a seguir: Prioridade Evento gerador Tempo Máximo de Resolução Nível 0 Falhas que impossibilitem a Até 2 (duas) horas corridas utilização do serviço Nível 1 Falhas que não impossibilitem a Até 6 (seis) horas corridas utilização do serviço Nível 2 Necessidade de mudança em Até 3 (três) dias corridos configurações não relacionadas à interrupção do serviço Nível 3 Outras necessidades de atuação Até 7 (sete) dias corridos técnica não relacionadas à interrupção do serviço Nível 4 Geração de relatórios e outras Até 30 (trinta) dias corridos necessidades administrativas relativas à gestão do contrato/ prestação do serviço;').
et_source_paragraph('et_ocs_338_2022',105,'10.6. A coluna “Tempo Máximo de Resolução” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_source_item('et_ocs_338_2022',105,'10.6').
et_source_location('et_ocs_338_2022',105,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0105','Anexo I – item 10.6','10.6. A coluna “Tempo Máximo de Resolução” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
clause_of('c338_2022_et_0105','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0105','et_ocs_338_2022',paragraphs([105])).
et_provenance_page('c338_2022_et_0105','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',105,'sisbacen_vpn_access_service','documented_item','10.6. A coluna “Tempo Máximo de Resolução” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_source_paragraph('et_ocs_338_2022',106,'10.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 10.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_338_2022',106,'10.7').
et_source_location('et_ocs_338_2022',106,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0106','Anexo I – item 10.7','10.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 10.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
clause_of('c338_2022_et_0106','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0106','et_ocs_338_2022',paragraphs([106])).
et_provenance_page('c338_2022_et_0106','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',106,'sisbacen_vpn_access_service','documented_item','10.7. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 10.5, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_source_paragraph('et_ocs_338_2022',107,'10.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_338_2022',107,'10.7.1').
et_source_location('et_ocs_338_2022',107,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0107','Anexo I – item 10.7.1','10.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c338_2022_et_0107','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0107','et_ocs_338_2022',paragraphs([107])).
et_provenance_page('c338_2022_et_0107','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',107,'sisbacen_vpn_access_service','documented_item','10.7.1. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_paragraph('et_ocs_338_2022',108,'10.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_338_2022',108,'10.7.2').
et_source_location('et_ocs_338_2022',108,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0108','Anexo I – item 10.7.2','10.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c338_2022_et_0108','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0108','et_ocs_338_2022',paragraphs([108])).
et_provenance_page('c338_2022_et_0108','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',108,'sisbacen_vpn_access_service','documented_item','10.7.2. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_paragraph('et_ocs_338_2022',109,'10.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_338_2022',109,'10.7.3').
et_source_location('et_ocs_338_2022',109,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0109','Anexo I – item 10.7.3','10.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c338_2022_et_0109','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0109','et_ocs_338_2022',paragraphs([109])).
et_provenance_page('c338_2022_et_0109','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',109,'sisbacen_vpn_access_service','documented_item','10.7.3. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_paragraph('et_ocs_338_2022',110,'10.8. Os prazos de solução serão contados a partir do momento de abertura do chamado técnico junto à central de atendimento da CONTRATADA, por e-mail ou telefone, e de forma independente para cada um dos chamados abertos, ainda que estes ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serão aplicados a cada evento de descumprimento, considerando cada prazo descumprido para a conclusão de um chamado, ainda que estes tenham ocorrido em intervalos de tempo concomitantes.').
et_source_item('et_ocs_338_2022',110,'10.8').
et_source_location('et_ocs_338_2022',110,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0110','Anexo I – item 10.8','10.8. Os prazos de solução serão contados a partir do momento de abertura do chamado técnico junto à central de atendimento da CONTRATADA, por e-mail ou telefone, e de forma independente para cada um dos chamados abertos, ainda que estes ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serão aplicados a cada evento de descumprimento, considerando cada prazo descumprido para a conclusão de um chamado, ainda que estes tenham ocorrido em intervalos de tempo concomitantes.').
clause_of('c338_2022_et_0110','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0110','et_ocs_338_2022',paragraphs([110])).
et_provenance_page('c338_2022_et_0110','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',110,'sisbacen_vpn_access_service','documented_item','10.8. Os prazos de solução serão contados a partir do momento de abertura do chamado técnico junto à central de atendimento da CONTRATADA, por e-mail ou telefone, e de forma independente para cada um dos chamados abertos, ainda que estes ocorram em intervalos de tempo concomitantes. Da mesma forma, os percentuais de descontos na fatura serão aplicados a cada evento de descumprimento, considerando cada prazo descumprido para a conclusão de um chamado, ainda que estes tenham ocorrido em intervalos de tempo concomitantes.').
et_source_paragraph('et_ocs_338_2022',111,'10.9. Chamados de suporte técnico que tenham seu prazo descumprido para além do mês de abertura terão seu descumprimento calculado e descontado em cada mês até seu fechamento.').
et_source_item('et_ocs_338_2022',111,'10.9').
et_source_location('et_ocs_338_2022',111,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0111','Anexo I – item 10.9','10.9. Chamados de suporte técnico que tenham seu prazo descumprido para além do mês de abertura terão seu descumprimento calculado e descontado em cada mês até seu fechamento.').
clause_of('c338_2022_et_0111','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0111','et_ocs_338_2022',paragraphs([111])).
et_provenance_page('c338_2022_et_0111','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',111,'sisbacen_vpn_access_service','documented_item','10.9. Chamados de suporte técnico que tenham seu prazo descumprido para além do mês de abertura terão seu descumprimento calculado e descontado em cada mês até seu fechamento.').
et_source_paragraph('et_ocs_338_2022',112,'10.10. A conclusão de um chamado - fim da contagem do tempo de atendimento – se dará, cumulativamente:').
et_source_item('et_ocs_338_2022',112,'10.10').
et_source_location('et_ocs_338_2022',112,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0112','Anexo I – item 10.10','10.10. A conclusão de um chamado - fim da contagem do tempo de atendimento – se dará, cumulativamente:').
clause_of('c338_2022_et_0112','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0112','et_ocs_338_2022',paragraphs([112])).
et_provenance_page('c338_2022_et_0112','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',112,'sisbacen_vpn_access_service','documented_item','10.10. A conclusão de um chamado - fim da contagem do tempo de atendimento – se dará, cumulativamente:').
et_source_paragraph('et_ocs_338_2022',113,'10.10.1. Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, sobre a conclusão do chamado; e').
et_source_item('et_ocs_338_2022',113,'10.10.1').
et_source_location('et_ocs_338_2022',113,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0113','Anexo I – item 10.10.1','10.10.1. Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, sobre a conclusão do chamado; e').
clause_of('c338_2022_et_0113','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0113','et_ocs_338_2022',paragraphs([113])).
et_provenance_page('c338_2022_et_0113','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',113,'sisbacen_vpn_access_service','documented_item','10.10.1. Quando a CONTRATADA notificar o Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada, por meio de uma mensagem de correio eletrônico ou por meio de contato telefônico, sobre a conclusão do chamado; e').
et_source_paragraph('et_ocs_338_2022',114,'10.10.2. Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada.').
et_source_item('et_ocs_338_2022',114,'10.10.2').
et_source_location('et_ocs_338_2022',114,pages([31])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0114','Anexo I – item 10.10.2','10.10.2. Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada.').
clause_of('c338_2022_et_0114','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0114','et_ocs_338_2022',paragraphs([114])).
et_provenance_page('c338_2022_et_0114','et_ocs_338_2022',pages([31])).
et_specification('et_ocs_338_2022',114,'sisbacen_vpn_access_service','documented_item','10.10.2. Obtiver a confirmação e autorização por parte do Gestor do Contrato ou um dos membros da equipe técnica por ele nomeada.').
et_source_paragraph('et_ocs_338_2022',115,'10.11. Na hipótese de a CONTRATADA deixar de garantir os níveis mínimos de serviço previstos no item 10.5, deste Anexo, por problemas alheios ao BNDES, ficará sujeita à aplicação, em fatura mensal, dos ajustes de pagamento descritos na tabela abaixo: Período de Ajuste no pagamento do valor mensal do serviço por Prioridade descumprimento descumprimento do item 10.5 De 1 (uma) até 10 (dez) Redução de 3% (três por cento) do pagamento referente horas corridas de atraso ao valor mensal do serviço por hora corrida ou fração de atraso. Nível 0 e Nível 1 Superior a 10 (dez) horas Redução de 30% (trinta por cento) do pagamento corridas de atraso referente ao valor mensal do serviço, referente às 10 primeiras horas corridas de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 5 (cinco) dias Redução de 6% (seis por cento) do pagamento referente corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 2 e Nível 3 Superior a 5 (cinco) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 5 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 30 (trinta) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 4 Superior a 30 (trinta) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2.').
et_source_item('et_ocs_338_2022',115,'10.11').
et_source_location('et_ocs_338_2022',115,pages([32])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0115','Anexo I – item 10.11','10.11. Na hipótese de a CONTRATADA deixar de garantir os níveis mínimos de serviço previstos no item 10.5, deste Anexo, por problemas alheios ao BNDES, ficará sujeita à aplicação, em fatura mensal, dos ajustes de pagamento descritos na tabela abaixo: Período de Ajuste no pagamento do valor mensal do serviço por Prioridade descumprimento descumprimento do item 10.5 De 1 (uma) até 10 (dez) Redução de 3% (três por cento) do pagamento referente horas corridas de atraso ao valor mensal do serviço por hora corrida ou fração de atraso. Nível 0 e Nível 1 Superior a 10 (dez) horas Redução de 30% (trinta por cento) do pagamento corridas de atraso referente ao valor mensal do serviço, referente às 10 primeiras horas corridas de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 5 (cinco) dias Redução de 6% (seis por cento) do pagamento referente corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 2 e Nível 3 Superior a 5 (cinco) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 5 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 30 (trinta) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 4 Superior a 30 (trinta) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2.').
clause_of('c338_2022_et_0115','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0115','et_ocs_338_2022',paragraphs([115])).
et_provenance_page('c338_2022_et_0115','et_ocs_338_2022',pages([32])).
et_specification('et_ocs_338_2022',115,'sisbacen_vpn_access_service','documented_item','10.11. Na hipótese de a CONTRATADA deixar de garantir os níveis mínimos de serviço previstos no item 10.5, deste Anexo, por problemas alheios ao BNDES, ficará sujeita à aplicação, em fatura mensal, dos ajustes de pagamento descritos na tabela abaixo: Período de Ajuste no pagamento do valor mensal do serviço por Prioridade descumprimento descumprimento do item 10.5 De 1 (uma) até 10 (dez) Redução de 3% (três por cento) do pagamento referente horas corridas de atraso ao valor mensal do serviço por hora corrida ou fração de atraso. Nível 0 e Nível 1 Superior a 10 (dez) horas Redução de 30% (trinta por cento) do pagamento corridas de atraso referente ao valor mensal do serviço, referente às 10 primeiras horas corridas de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 5 (cinco) dias Redução de 6% (seis por cento) do pagamento referente corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 2 e Nível 3 Superior a 5 (cinco) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 5 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2. De 1 (um) até 30 (trinta) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor mensal do serviço por dia corrido ou fração de atraso. Nível 4 Superior a 30 (trinta) dias Redução de 30% (trinta por cento) do pagamento corridos de atraso referente ao valor mensal do serviço, referente aos 30 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no item 13.1.2.').
et_source_paragraph('et_ocs_338_2022',116,'10.12. A CONTRATADA deverá garantir um Índice de Disponibilidade Mensal do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN de, no mínimo, 90% (noventa por cento), a ser calculada a cada mês de faturamento.').
et_source_item('et_ocs_338_2022',116,'10.12').
et_source_location('et_ocs_338_2022',116,pages([32])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0116','Anexo I – item 10.12','10.12. A CONTRATADA deverá garantir um Índice de Disponibilidade Mensal do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN de, no mínimo, 90% (noventa por cento), a ser calculada a cada mês de faturamento.').
clause_of('c338_2022_et_0116','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0116','et_ocs_338_2022',paragraphs([116])).
et_provenance_page('c338_2022_et_0116','et_ocs_338_2022',pages([32])).
et_specification('et_ocs_338_2022',116,'sisbacen_vpn_access_service','documented_item','10.12. A CONTRATADA deverá garantir um Índice de Disponibilidade Mensal do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN de, no mínimo, 90% (noventa por cento), a ser calculada a cada mês de faturamento.').
et_source_paragraph('et_ocs_338_2022',117,'10.13. O Índice de Disponibilidade Mensal do serviço será calculado através da seguinte fórmula:').
et_source_item('et_ocs_338_2022',117,'10.13').
et_source_location('et_ocs_338_2022',117,pages([32])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0117','Anexo I – item 10.13','10.13. O Índice de Disponibilidade Mensal do serviço será calculado através da seguinte fórmula:').
clause_of('c338_2022_et_0117','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0117','et_ocs_338_2022',paragraphs([117])).
et_provenance_page('c338_2022_et_0117','et_ocs_338_2022',pages([32])).
et_specification('et_ocs_338_2022',117,'sisbacen_vpn_access_service','documented_item','10.13. O Índice de Disponibilidade Mensal do serviço será calculado através da seguinte fórmula:').
et_source_paragraph('et_ocs_338_2022',118,'10.14. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN será considerado indisponível durante o tempo em que ocorrer qualquer um dos problemas abaixo:').
et_source_item('et_ocs_338_2022',118,'10.14').
et_source_location('et_ocs_338_2022',118,pages([33])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0118','Anexo I – item 10.14','10.14. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN será considerado indisponível durante o tempo em que ocorrer qualquer um dos problemas abaixo:').
clause_of('c338_2022_et_0118','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0118','et_ocs_338_2022',paragraphs([118])).
et_provenance_page('c338_2022_et_0118','et_ocs_338_2022',pages([33])).
et_specification('et_ocs_338_2022',118,'sisbacen_vpn_access_service','documented_item','10.14. O serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN será considerado indisponível durante o tempo em que ocorrer qualquer um dos problemas abaixo:').
et_source_paragraph('et_ocs_338_2022',119,'10.14.1. Não for possível estabelecer os túneis VPN devido a erro de negociação do IPSec ou indisponibilidade do host responsável por estabelecer a VPN.').
et_source_item('et_ocs_338_2022',119,'10.14.1').
et_source_location('et_ocs_338_2022',119,pages([33])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0119','Anexo I – item 10.14.1','10.14.1. Não for possível estabelecer os túneis VPN devido a erro de negociação do IPSec ou indisponibilidade do host responsável por estabelecer a VPN.').
clause_of('c338_2022_et_0119','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0119','et_ocs_338_2022',paragraphs([119])).
et_provenance_page('c338_2022_et_0119','et_ocs_338_2022',pages([33])).
et_specification('et_ocs_338_2022',119,'sisbacen_vpn_access_service','documented_item','10.14.1. Não for possível estabelecer os túneis VPN devido a erro de negociação do IPSec ou indisponibilidade do host responsável por estabelecer a VPN.').
et_source_paragraph('et_ocs_338_2022',120,'10.14.2. Não for possível monitorar via ICMP (ping) os hosts internos da CONTRATADA (servidores dos terminais virtuais) via circuito virtual (VPN).').
et_source_item('et_ocs_338_2022',120,'10.14.2').
et_source_location('et_ocs_338_2022',120,pages([33])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0120','Anexo I – item 10.14.2','10.14.2. Não for possível monitorar via ICMP (ping) os hosts internos da CONTRATADA (servidores dos terminais virtuais) via circuito virtual (VPN).').
clause_of('c338_2022_et_0120','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0120','et_ocs_338_2022',paragraphs([120])).
et_provenance_page('c338_2022_et_0120','et_ocs_338_2022',pages([33])).
et_specification('et_ocs_338_2022',120,'sisbacen_vpn_access_service','documented_item','10.14.2. Não for possível monitorar via ICMP (ping) os hosts internos da CONTRATADA (servidores dos terminais virtuais) via circuito virtual (VPN).').
et_source_paragraph('et_ocs_338_2022',121,'10.14.3. Não for possível a utilização do Sistema de Informações do Banco Central – SISBACEN (terminais virtuais) através dos circuitos virtuais (VPN).').
et_source_item('et_ocs_338_2022',121,'10.14.3').
et_source_location('et_ocs_338_2022',121,pages([33])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0121','Anexo I – item 10.14.3','10.14.3. Não for possível a utilização do Sistema de Informações do Banco Central – SISBACEN (terminais virtuais) através dos circuitos virtuais (VPN).').
clause_of('c338_2022_et_0121','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0121','et_ocs_338_2022',paragraphs([121])).
et_provenance_page('c338_2022_et_0121','et_ocs_338_2022',pages([33])).
et_specification('et_ocs_338_2022',121,'sisbacen_vpn_access_service','documented_item','10.14.3. Não for possível a utilização do Sistema de Informações do Banco Central – SISBACEN (terminais virtuais) através dos circuitos virtuais (VPN).').
et_source_paragraph('et_ocs_338_2022',122,'10.15. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade do Serviço estabelecida no subitem 10.12, por problemas alheios ao BNDES, ficará sujeita à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Índice de Disponibilidade do Serviço Ajuste no pagamento do valor mensal do serviço por descumprimento do item 10.12 Redução de 20% (vinte por cento) do pagamento Maior ou igual a 80% e menor que 90% referente ao valor mensal do serviço. Redução de 25% (vinte e cinco por cento) do Maior ou igual a 70% e menor que 80% pagamento referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Maior ou igual a 60% e menor que 70% referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Menor que 60% referente ao valor mensal do serviço e sujeição de aplicação das penalidades previstas no item13.1.2.').
et_source_item('et_ocs_338_2022',122,'10.15').
et_source_location('et_ocs_338_2022',122,pages([33])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0122','Anexo I – item 10.15','10.15. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade do Serviço estabelecida no subitem 10.12, por problemas alheios ao BNDES, ficará sujeita à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Índice de Disponibilidade do Serviço Ajuste no pagamento do valor mensal do serviço por descumprimento do item 10.12 Redução de 20% (vinte por cento) do pagamento Maior ou igual a 80% e menor que 90% referente ao valor mensal do serviço. Redução de 25% (vinte e cinco por cento) do Maior ou igual a 70% e menor que 80% pagamento referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Maior ou igual a 60% e menor que 70% referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Menor que 60% referente ao valor mensal do serviço e sujeição de aplicação das penalidades previstas no item13.1.2.').
clause_of('c338_2022_et_0122','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0122','et_ocs_338_2022',paragraphs([122])).
et_provenance_page('c338_2022_et_0122','et_ocs_338_2022',pages([33])).
et_specification('et_ocs_338_2022',122,'sisbacen_vpn_access_service','documented_item','10.15. Na hipótese de a CONTRATADA deixar de garantir a meta do Índice de Disponibilidade do Serviço estabelecida no subitem 10.12, por problemas alheios ao BNDES, ficará sujeita à aplicação dos seguintes descontos na fatura mensal de cobrança dos serviços contratados, calculados sobre o valor total da fatura, na forma da tabela abaixo: Índice de Disponibilidade do Serviço Ajuste no pagamento do valor mensal do serviço por descumprimento do item 10.12 Redução de 20% (vinte por cento) do pagamento Maior ou igual a 80% e menor que 90% referente ao valor mensal do serviço. Redução de 25% (vinte e cinco por cento) do Maior ou igual a 70% e menor que 80% pagamento referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Maior ou igual a 60% e menor que 70% referente ao valor mensal do serviço. Redução de 30% (trinta por cento) do pagamento Menor que 60% referente ao valor mensal do serviço e sujeição de aplicação das penalidades previstas no item13.1.2.').
et_source_paragraph('et_ocs_338_2022',123,'10.16. Os descontos previstos nos itens 10.11 e 10.15 serão aplicados em fatura mensal posterior àquela da ocorrência de violação dos níveis de serviço, de forma que seja possível à CONTRATADA apresentar sua justificativa.').
et_source_item('et_ocs_338_2022',123,'10.16').
et_source_location('et_ocs_338_2022',123,pages([33])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0123','Anexo I – item 10.16','10.16. Os descontos previstos nos itens 10.11 e 10.15 serão aplicados em fatura mensal posterior àquela da ocorrência de violação dos níveis de serviço, de forma que seja possível à CONTRATADA apresentar sua justificativa.').
clause_of('c338_2022_et_0123','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0123','et_ocs_338_2022',paragraphs([123])).
et_provenance_page('c338_2022_et_0123','et_ocs_338_2022',pages([33])).
et_specification('et_ocs_338_2022',123,'sisbacen_vpn_access_service','documented_item','10.16. Os descontos previstos nos itens 10.11 e 10.15 serão aplicados em fatura mensal posterior àquela da ocorrência de violação dos níveis de serviço, de forma que seja possível à CONTRATADA apresentar sua justificativa.').
et_source_paragraph('et_ocs_338_2022',124,'10.16.1. Violações nos Níveis de Serviço identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados serão validadas e contempladas em faturas subsequentes.').
et_source_item('et_ocs_338_2022',124,'10.16.1').
et_source_location('et_ocs_338_2022',124,pages([33])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0124','Anexo I – item 10.16.1','10.16.1. Violações nos Níveis de Serviço identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados serão validadas e contempladas em faturas subsequentes.').
clause_of('c338_2022_et_0124','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0124','et_ocs_338_2022',paragraphs([124])).
et_provenance_page('c338_2022_et_0124','et_ocs_338_2022',pages([33])).
et_specification('et_ocs_338_2022',124,'sisbacen_vpn_access_service','documented_item','10.16.1. Violações nos Níveis de Serviço identificadas e aprovadas pelo BNDES após a emissão da fatura e que impliquem modificações nos descontos calculados serão validadas e contempladas em faturas subsequentes.').
et_source_paragraph('et_ocs_338_2022',125,'10.17. O somatório dos percentuais de desconto não poderá ser superior a 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes. Caso o somatório dos percentuais de desconto ultrapasse esse percentual, a CONTRATADA ficará sujeita, além dos ajustes de pagamentos, à multa prevista no item 13.1.2, de acordo com manifestação motivada do Gestor do Contrato, a qual considerará os seguintes fatores, individual ou conjuntamente:').
et_source_item('et_ocs_338_2022',125,'10.17').
et_source_location('et_ocs_338_2022',125,pages([33,34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0125','Anexo I – item 10.17','10.17. O somatório dos percentuais de desconto não poderá ser superior a 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes. Caso o somatório dos percentuais de desconto ultrapasse esse percentual, a CONTRATADA ficará sujeita, além dos ajustes de pagamentos, à multa prevista no item 13.1.2, de acordo com manifestação motivada do Gestor do Contrato, a qual considerará os seguintes fatores, individual ou conjuntamente:').
clause_of('c338_2022_et_0125','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0125','et_ocs_338_2022',paragraphs([125])).
et_provenance_page('c338_2022_et_0125','et_ocs_338_2022',pages([33,34])).
et_specification('et_ocs_338_2022',125,'sisbacen_vpn_access_service','documented_item','10.17. O somatório dos percentuais de desconto não poderá ser superior a 30% do valor mensal da fatura/nota fiscal (somatório de todos os serviços) referente ao mês que tenham ocorrido os incidentes. Caso o somatório dos percentuais de desconto ultrapasse esse percentual, a CONTRATADA ficará sujeita, além dos ajustes de pagamentos, à multa prevista no item 13.1.2, de acordo com manifestação motivada do Gestor do Contrato, a qual considerará os seguintes fatores, individual ou conjuntamente:').
et_source_paragraph('et_ocs_338_2022',126,'10.17.1. O prejuízo causado ao BNDES tenha superado a esfera potencial;').
et_source_item('et_ocs_338_2022',126,'10.17.1').
et_source_location('et_ocs_338_2022',126,pages([34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0126','Anexo I – item 10.17.1','10.17.1. O prejuízo causado ao BNDES tenha superado a esfera potencial;').
clause_of('c338_2022_et_0126','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0126','et_ocs_338_2022',paragraphs([126])).
et_provenance_page('c338_2022_et_0126','et_ocs_338_2022',pages([34])).
et_specification('et_ocs_338_2022',126,'sisbacen_vpn_access_service','documented_item','10.17.1. O prejuízo causado ao BNDES tenha superado a esfera potencial;').
et_source_paragraph('et_ocs_338_2022',127,'10.17.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_source_item('et_ocs_338_2022',127,'10.17.2').
et_source_location('et_ocs_338_2022',127,pages([34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0127','Anexo I – item 10.17.2','10.17.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
clause_of('c338_2022_et_0127','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0127','et_ocs_338_2022',paragraphs([127])).
et_provenance_page('c338_2022_et_0127','et_ocs_338_2022',pages([34])).
et_specification('et_ocs_338_2022',127,'sisbacen_vpn_access_service','documented_item','10.17.2. A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% estabelecido no caput sem apresentar um plano de ação, aprovado pelo Gestor do Contrato, para ajustes do serviço prestado.').
et_source_paragraph('et_ocs_338_2022',128,'11. PAGAMENTOS').
et_source_item('et_ocs_338_2022',128,'11').
et_source_location('et_ocs_338_2022',128,pages([34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0128','Anexo I – item 11','11. PAGAMENTOS').
clause_of('c338_2022_et_0128','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0128','et_ocs_338_2022',paragraphs([128])).
et_provenance_page('c338_2022_et_0128','et_ocs_338_2022',pages([34])).
et_specification('et_ocs_338_2022',128,'sisbacen_vpn_access_service','documented_item','11. PAGAMENTOS').
et_source_paragraph('et_ocs_338_2022',129,'11.1. Após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, a CONTRATADA poderá realizar o faturamento único do serviço de implantação, considerando o possível desconto previsto no item 10.3.').
et_source_item('et_ocs_338_2022',129,'11.1').
et_source_location('et_ocs_338_2022',129,pages([34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0129','Anexo I – item 11.1','11.1. Após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, a CONTRATADA poderá realizar o faturamento único do serviço de implantação, considerando o possível desconto previsto no item 10.3.').
clause_of('c338_2022_et_0129','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0129','et_ocs_338_2022',paragraphs([129])).
et_provenance_page('c338_2022_et_0129','et_ocs_338_2022',pages([34])).
et_specification('et_ocs_338_2022',129,'sisbacen_vpn_access_service','documented_item','11.1. Após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, a CONTRATADA poderá realizar o faturamento único do serviço de implantação, considerando o possível desconto previsto no item 10.3.').
et_source_paragraph('et_ocs_338_2022',130,'11.2. Também após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, deverá ser iniciado o serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, a contar da data de emissão do referido termo, até o termo final do prazo de vigência contratual').
et_source_item('et_ocs_338_2022',130,'11.2').
et_source_location('et_ocs_338_2022',130,pages([34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0130','Anexo I – item 11.2','11.2. Também após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, deverá ser iniciado o serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, a contar da data de emissão do referido termo, até o termo final do prazo de vigência contratual').
clause_of('c338_2022_et_0130','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0130','et_ocs_338_2022',paragraphs([130])).
et_provenance_page('c338_2022_et_0130','et_ocs_338_2022',pages([34])).
et_specification('et_ocs_338_2022',130,'sisbacen_vpn_access_service','documented_item','11.2. Também após a emissão do Termo de Recebimento Definitivo do Serviço, conforme previsto no subitem 9.7 deste Anexo, deverá ser iniciado o serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, a contar da data de emissão do referido termo, até o termo final do prazo de vigência contratual').
et_source_paragraph('et_ocs_338_2022',131,'11.3. O valor correspondente ao serviço, considerando os possíveis descontos previstos nos itens 10.11 e 10.15, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_338_2022',131,'11.3').
et_source_location('et_ocs_338_2022',131,pages([34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0131','Anexo I – item 11.3','11.3. O valor correspondente ao serviço, considerando os possíveis descontos previstos nos itens 10.11 e 10.15, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
clause_of('c338_2022_et_0131','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0131','et_ocs_338_2022',paragraphs([131])).
et_provenance_page('c338_2022_et_0131','et_ocs_338_2022',pages([34])).
et_specification('et_ocs_338_2022',131,'sisbacen_vpn_access_service','documented_item','11.3. O valor correspondente ao serviço, considerando os possíveis descontos previstos nos itens 10.11 e 10.15, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do Contrato na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_paragraph('et_ocs_338_2022',132,'11.3.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_item('et_ocs_338_2022',132,'11.3.1').
et_source_location('et_ocs_338_2022',132,pages([34])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0132','Anexo I – item 11.3.1','11.3.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
clause_of('c338_2022_et_0132','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0132','et_ocs_338_2022',paragraphs([132])).
et_provenance_page('c338_2022_et_0132','et_ocs_338_2022',pages([34])).
et_specification('et_ocs_338_2022',132,'sisbacen_vpn_access_service','documented_item','11.3.1. A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_paragraph('et_ocs_338_2022',133,'11.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_338_2022',133,'11.4').
et_source_location('et_ocs_338_2022',133,pages([34,35])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0133','Anexo I – item 11.4','11.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c338_2022_et_0133','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0133','et_ocs_338_2022',paragraphs([133])).
et_provenance_page('c338_2022_et_0133','et_ocs_338_2022',pages([34,35])).
et_specification('et_ocs_338_2022',133,'sisbacen_vpn_access_service','documented_item','11.4. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_paragraph('et_ocs_338_2022',134,'11.5. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato.').
et_source_item('et_ocs_338_2022',134,'11.5').
et_source_location('et_ocs_338_2022',134,pages([35])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0134','Anexo I – item 11.5','11.5. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato.').
clause_of('c338_2022_et_0134','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0134','et_ocs_338_2022',paragraphs([134])).
et_provenance_page('c338_2022_et_0134','et_ocs_338_2022',pages([35])).
et_specification('et_ocs_338_2022',134,'sisbacen_vpn_access_service','documented_item','11.5. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do Contrato.').
et_source_paragraph('et_ocs_338_2022',135,'11.6. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF, com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_item('et_ocs_338_2022',135,'11.6').
et_source_location('et_ocs_338_2022',135,pages([35])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0135','Anexo I – item 11.6','11.6. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF, com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of('c338_2022_et_0135','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0135','et_ocs_338_2022',paragraphs([135])).
et_provenance_page('c338_2022_et_0135','et_ocs_338_2022',pages([35])).
et_specification('et_ocs_338_2022',135,'sisbacen_vpn_access_service','documented_item','11.6. O BNDES não efetuará pagamentos de documentos fiscais que estejam em desacordo com as informações apresentadas pela empresa na Declaração de Informações para Fornecimento – DIF, com relação ao tipo de objeto de fornecimento (produto ou serviço), seu(s) valor(es) correspondente(s) e seu(s) respectivo(s) enquadramento(s) na Lei Complementar nº 116/03, se aplicável, incidências tributárias e enquadramentos e retenções tributárias. A DIF deverá ser apresentada no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_paragraph('et_ocs_338_2022',136,'12. CRONOGRAMA Para implantação e início da prestação do serviço após convocação pelo BNDES, item 9.2: Descrição das Atividades Dias Corridos 5 10 15 20 25 30 35 40 45 50 Plano de Implantação 10 Aprovação do Plano 5 Ajustes/Nova Aprovação no 5 Plano Implantação do Serviço 20 Aprovação da Implantação 5 Ajustes na Implantação/Nova 5 Aprovação da Implantação').
et_source_item('et_ocs_338_2022',136,'12').
et_source_location('et_ocs_338_2022',136,pages([35])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0136','Anexo I – item 12','12. CRONOGRAMA Para implantação e início da prestação do serviço após convocação pelo BNDES, item 9.2: Descrição das Atividades Dias Corridos 5 10 15 20 25 30 35 40 45 50 Plano de Implantação 10 Aprovação do Plano 5 Ajustes/Nova Aprovação no 5 Plano Implantação do Serviço 20 Aprovação da Implantação 5 Ajustes na Implantação/Nova 5 Aprovação da Implantação').
clause_of('c338_2022_et_0136','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0136','et_ocs_338_2022',paragraphs([136])).
et_provenance_page('c338_2022_et_0136','et_ocs_338_2022',pages([35])).
et_specification('et_ocs_338_2022',136,'sisbacen_vpn_access_service','documented_item','12. CRONOGRAMA Para implantação e início da prestação do serviço após convocação pelo BNDES, item 9.2: Descrição das Atividades Dias Corridos 5 10 15 20 25 30 35 40 45 50 Plano de Implantação 10 Aprovação do Plano 5 Ajustes/Nova Aprovação no 5 Plano Implantação do Serviço 20 Aprovação da Implantação 5 Ajustes na Implantação/Nova 5 Aprovação da Implantação').
et_source_paragraph('et_ocs_338_2022',137,'13. PENALIDADES').
et_source_item('et_ocs_338_2022',137,'13').
et_source_location('et_ocs_338_2022',137,pages([35])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0137','Anexo I – item 13','13. PENALIDADES').
clause_of('c338_2022_et_0137','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0137','et_ocs_338_2022',paragraphs([137])).
et_provenance_page('c338_2022_et_0137','et_ocs_338_2022',pages([35])).
et_specification('et_ocs_338_2022',137,'sisbacen_vpn_access_service','documented_item','13. PENALIDADES').
et_source_paragraph('et_ocs_338_2022',138,'13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_338_2022',138,'13.1').
et_source_location('et_ocs_338_2022',138,pages([35])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0138','Anexo I – item 13.1','13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c338_2022_et_0138','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0138','et_ocs_338_2022',paragraphs([138])).
et_provenance_page('c338_2022_et_0138','et_ocs_338_2022',pages([35])).
et_specification('et_ocs_338_2022',138,'sisbacen_vpn_access_service','documented_item','13.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer das demais obrigações contratuais e / ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_paragraph('et_ocs_338_2022',139,'13.1.1. Advertência;').
et_source_item('et_ocs_338_2022',139,'13.1.1').
et_source_location('et_ocs_338_2022',139,pages([35])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0139','Anexo I – item 13.1.1','13.1.1. Advertência;').
clause_of('c338_2022_et_0139','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0139','et_ocs_338_2022',paragraphs([139])).
et_provenance_page('c338_2022_et_0139','et_ocs_338_2022',pages([35])).
et_specification('et_ocs_338_2022',139,'sisbacen_vpn_access_service','documented_item','13.1.1. Advertência;').
et_source_paragraph('et_ocs_338_2022',140,'13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_item('et_ocs_338_2022',140,'13.1.2').
et_source_location('et_ocs_338_2022',140,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0140','Anexo I – item 13.1.2','13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
clause_of('c338_2022_et_0140','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0140','et_ocs_338_2022',paragraphs([140])).
et_provenance_page('c338_2022_et_0140','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',140,'sisbacen_vpn_access_service','documented_item','13.1.2. Multa de até 20% (vinte por cento) sobre a parcela contratual descumprida, a critério da autoridade competente do BNDES, caso o descumprimento dos prazos de nível de serviço estabelecidos enseje ajustes de pagamento superiores aos limites previstos para descontos;').
et_source_paragraph('et_ocs_338_2022',141,'13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_item('et_ocs_338_2022',141,'13.1.3').
et_source_location('et_ocs_338_2022',141,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0141','Anexo I – item 13.1.3','13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
clause_of('c338_2022_et_0141','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0141','et_ocs_338_2022',paragraphs([141])).
et_provenance_page('c338_2022_et_0141','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',141,'sisbacen_vpn_access_service','documented_item','13.1.3. Multa de até 10% (dez por cento) sobre o valor global do Contrato, a critério da autoridade competente do BNDES, em razão de qualquer descumprimento das demais obrigações contratuais, não previstas nos itens acima; e').
et_source_paragraph('et_ocs_338_2022',142,'13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_338_2022',142,'13.1.4').
et_source_location('et_ocs_338_2022',142,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0142','Anexo I – item 13.1.4','13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c338_2022_et_0142','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0142','et_ocs_338_2022',paragraphs([142])).
et_provenance_page('c338_2022_et_0142','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',142,'sisbacen_vpn_access_service','documented_item','13.1.4. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto na legislação, apurado em razão da natureza e gravidade da infração cometida.').
et_source_paragraph('et_ocs_338_2022',143,'13.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_338_2022',143,'13.2').
et_source_location('et_ocs_338_2022',143,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0143','Anexo I – item 13.2','13.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c338_2022_et_0143','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0143','et_ocs_338_2022',paragraphs([143])).
et_provenance_page('c338_2022_et_0143','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',143,'sisbacen_vpn_access_service','documented_item','13.2. O valor da multa poderá ser descontado da nota fiscal ou de crédito existente no BNDES em relação à respectiva CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_paragraph('et_ocs_338_2022',144,'13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_item('et_ocs_338_2022',144,'13.3').
et_source_location('et_ocs_338_2022',144,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0144','Anexo I – item 13.3','13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
clause_of('c338_2022_et_0144','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0144','et_ocs_338_2022',paragraphs([144])).
et_provenance_page('c338_2022_et_0144','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',144,'sisbacen_vpn_access_service','documented_item','13.3. Em qualquer hipótese de aplicação de penalidades, serão assegurados à CONTRATADA em questão o contraditório e a ampla defesa.').
et_source_paragraph('et_ocs_338_2022',145,'13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_item('et_ocs_338_2022',145,'13.4').
et_source_location('et_ocs_338_2022',145,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0145','Anexo I – item 13.4','13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
clause_of('c338_2022_et_0145','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0145','et_ocs_338_2022',paragraphs([145])).
et_provenance_page('c338_2022_et_0145','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',145,'sisbacen_vpn_access_service','documented_item','13.4. O somatório de todas as penalidades aplicadas em razão do item 13.1 acima estará limitado a 30% (trinta por cento) do valor global do Contrato durante toda a vigência contratual.').
et_source_paragraph('et_ocs_338_2022',146,'13.5. A aplicação das sanções previstas não impede a rescisão unilateral do Contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_item('et_ocs_338_2022',146,'13.5').
et_source_location('et_ocs_338_2022',146,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0146','Anexo I – item 13.5','13.5. A aplicação das sanções previstas não impede a rescisão unilateral do Contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
clause_of('c338_2022_et_0146','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0146','et_ocs_338_2022',paragraphs([146])).
et_provenance_page('c338_2022_et_0146','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',146,'sisbacen_vpn_access_service','documented_item','13.5. A aplicação das sanções previstas não impede a rescisão unilateral do Contrato pelo BNDES, nas hipóteses legalmente previstas e conforme estabelecido no mesmo.').
et_source_paragraph('et_ocs_338_2022',147,'14. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_item('et_ocs_338_2022',147,'14').
et_source_location('et_ocs_338_2022',147,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0147','Anexo I – item 14','14. PRAZO DE VIGÊNCIA DO CONTRATO').
clause_of('c338_2022_et_0147','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0147','et_ocs_338_2022',paragraphs([147])).
et_provenance_page('c338_2022_et_0147','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',147,'sisbacen_vpn_access_service','documented_item','14. PRAZO DE VIGÊNCIA DO CONTRATO').
et_source_paragraph('et_ocs_338_2022',148,'14.1. A vigência do Contrato será composta da seguinte forma:').
et_source_item('et_ocs_338_2022',148,'14.1').
et_source_location('et_ocs_338_2022',148,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0148','Anexo I – item 14.1','14.1. A vigência do Contrato será composta da seguinte forma:').
clause_of('c338_2022_et_0148','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0148','et_ocs_338_2022',paragraphs([148])).
et_provenance_page('c338_2022_et_0148','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',148,'sisbacen_vpn_access_service','documented_item','14.1. A vigência do Contrato será composta da seguinte forma:').
et_source_paragraph('et_ocs_338_2022',149,'14.1.1. Até 3 (três) meses, contados da assinatura do Contrato, para implantação pela CONTRATADA, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo do Serviço').
et_source_item('et_ocs_338_2022',149,'14.1.1').
et_source_location('et_ocs_338_2022',149,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0149','Anexo I – item 14.1.1','14.1.1. Até 3 (três) meses, contados da assinatura do Contrato, para implantação pela CONTRATADA, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo do Serviço').
clause_of('c338_2022_et_0149','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0149','et_ocs_338_2022',paragraphs([149])).
et_provenance_page('c338_2022_et_0149','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',149,'sisbacen_vpn_access_service','documented_item','14.1.1. Até 3 (três) meses, contados da assinatura do Contrato, para implantação pela CONTRATADA, incluindo todas as fases até a emissão do Termo de Recebimento Definitivo do Serviço').
et_source_paragraph('et_ocs_338_2022',150,'14.1.2. 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, conforme consta nestas Especificações Técnicas.').
et_source_item('et_ocs_338_2022',150,'14.1.2').
et_source_location('et_ocs_338_2022',150,pages([36])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0150','Anexo I – item 14.1.2','14.1.2. 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, conforme consta nestas Especificações Técnicas.').
clause_of('c338_2022_et_0150','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0150','et_ocs_338_2022',paragraphs([150])).
et_provenance_page('c338_2022_et_0150','et_ocs_338_2022',pages([36])).
et_specification('et_ocs_338_2022',150,'sisbacen_vpn_access_service','documented_item','14.1.2. 60 (sessenta) meses, contados a partir da emissão do Termo de Recebimento Definitivo do Serviço, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, conforme consta nestas Especificações Técnicas.').
et_source_paragraph('et_ocs_338_2022',151,'14.1.3. Caso a futura CONTRATADA seja a atual prestadora do serviço, RTM – Rede de Telecomunicações para o Mercado LTDA, não haverá prazo de implantação e pagamento do referido serviço, conforme disposto no item 14.1.1, e a vigência do contrato, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, se iniciará em 27/03/2023, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 60 (sessenta) meses.').
et_source_item('et_ocs_338_2022',151,'14.1.3').
et_source_location('et_ocs_338_2022',151,pages([37])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0151','Anexo I – item 14.1.3','14.1.3. Caso a futura CONTRATADA seja a atual prestadora do serviço, RTM – Rede de Telecomunicações para o Mercado LTDA, não haverá prazo de implantação e pagamento do referido serviço, conforme disposto no item 14.1.1, e a vigência do contrato, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, se iniciará em 27/03/2023, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 60 (sessenta) meses.').
clause_of('c338_2022_et_0151','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0151','et_ocs_338_2022',paragraphs([151])).
et_provenance_page('c338_2022_et_0151','et_ocs_338_2022',pages([37])).
et_specification('et_ocs_338_2022',151,'sisbacen_vpn_access_service','documented_item','14.1.3. Caso a futura CONTRATADA seja a atual prestadora do serviço, RTM – Rede de Telecomunicações para o Mercado LTDA, não haverá prazo de implantação e pagamento do referido serviço, conforme disposto no item 14.1.1, e a vigência do contrato, no que concerne ao serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, se iniciará em 27/03/2023, ou na data de assinatura do contrato, o que ocorrer por último, e terá duração de 60 (sessenta) meses.').
et_source_paragraph('et_ocs_338_2022',152,'15. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_item('et_ocs_338_2022',152,'15').
et_source_location('et_ocs_338_2022',152,pages([37])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0152','Anexo I – item 15','15. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
clause_of('c338_2022_et_0152','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0152','et_ocs_338_2022',paragraphs([152])).
et_provenance_page('c338_2022_et_0152','et_ocs_338_2022',pages([37])).
et_specification('et_ocs_338_2022',152,'sisbacen_vpn_access_service','documented_item','15. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_paragraph('et_ocs_338_2022',153,'15.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
et_source_item('et_ocs_338_2022',153,'15.1').
et_source_location('et_ocs_338_2022',153,pages([37])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0153','Anexo I – item 15.1','15.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
clause_of('c338_2022_et_0153','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0153','et_ocs_338_2022',paragraphs([153])).
et_provenance_page('c338_2022_et_0153','et_ocs_338_2022',pages([37])).
et_specification('et_ocs_338_2022',153,'sisbacen_vpn_access_service','documented_item','15.1. O equilíbrio econômico-financeiro do Contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI').
et_source_paragraph('et_ocs_338_2022',154,'15.2. O Contrato poderá ser reajustado anualmente como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_338_2022',154,'15.2').
et_source_location('et_ocs_338_2022',154,pages([37])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0154','Anexo I – item 15.2','15.2. O Contrato poderá ser reajustado anualmente como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c338_2022_et_0154','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0154','et_ocs_338_2022',paragraphs([154])).
et_provenance_page('c338_2022_et_0154','et_ocs_338_2022',pages([37])).
et_specification('et_ocs_338_2022',154,'sisbacen_vpn_access_service','documented_item','15.2. O Contrato poderá ser reajustado anualmente como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_paragraph('et_ocs_338_2022',155,'16. GARANTIA CONTRATUAL E TERMO DE CONFIDENCIALIDADE').
et_source_item('et_ocs_338_2022',155,'16').
et_source_location('et_ocs_338_2022',155,pages([37])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0155','Anexo I – item 16','16. GARANTIA CONTRATUAL E TERMO DE CONFIDENCIALIDADE').
clause_of('c338_2022_et_0155','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0155','et_ocs_338_2022',paragraphs([155])).
et_provenance_page('c338_2022_et_0155','et_ocs_338_2022',pages([37])).
et_specification('et_ocs_338_2022',155,'sisbacen_vpn_access_service','documented_item','16. GARANTIA CONTRATUAL E TERMO DE CONFIDENCIALIDADE').
et_source_paragraph('et_ocs_338_2022',156,'16.1. Considerando o que dispõe o art.103, inciso I do Regulamento de Licitações, a exigência de garantia será dispensada nessa licitação visto que o valor máximo da garantia (5% do valor estimado da contratação) é menor que o limite de dispensa de licitação indicado no inciso II do artigo 91. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo:').
et_source_item('et_ocs_338_2022',156,'16.1').
et_source_location('et_ocs_338_2022',156,pages([37])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0156','Anexo I – item 16.1','16.1. Considerando o que dispõe o art.103, inciso I do Regulamento de Licitações, a exigência de garantia será dispensada nessa licitação visto que o valor máximo da garantia (5% do valor estimado da contratação) é menor que o limite de dispensa de licitação indicado no inciso II do artigo 91. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo:').
clause_of('c338_2022_et_0156','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0156','et_ocs_338_2022',paragraphs([156])).
et_provenance_page('c338_2022_et_0156','et_ocs_338_2022',pages([37])).
et_specification('et_ocs_338_2022',156,'sisbacen_vpn_access_service','documented_item','16.1. Considerando o que dispõe o art.103, inciso I do Regulamento de Licitações, a exigência de garantia será dispensada nessa licitação visto que o valor máximo da garantia (5% do valor estimado da contratação) é menor que o limite de dispensa de licitação indicado no inciso II do artigo 91. A CONTRATADA, por ocasião da formalização do Contrato, deverá apresentar o Termo de Confidencialidade e a Declaração de Informações para Fornecimento – DIF, sob pena de aplicação de penalidades nos termos do Contrato, conforme as instruções abaixo:').
et_source_paragraph('et_ocs_338_2022',157,'16.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_item('et_ocs_338_2022',157,'16.1.1').
et_source_location('et_ocs_338_2022',157,pages([37,38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0157','Anexo I – item 16.1.1','16.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
clause_of('c338_2022_et_0157','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0157','et_ocs_338_2022',paragraphs([157])).
et_provenance_page('c338_2022_et_0157','et_ocs_338_2022',pages([37,38])).
et_tender_requirement('et_ocs_338_2022',157,'16.1.1. Termo de Confidencialidade – Modelo A (Representante Legal), assinado pelo representante(s) legal(is) da Licitante vencedora, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES.').
et_source_paragraph('et_ocs_338_2022',158,'16.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. Atenção: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um.').
et_source_item('et_ocs_338_2022',158,'16.1.2').
et_source_location('et_ocs_338_2022',158,pages([38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0158','Anexo I – item 16.1.2','16.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. Atenção: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um.').
clause_of('c338_2022_et_0158','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0158','et_ocs_338_2022',paragraphs([158])).
et_provenance_page('c338_2022_et_0158','et_ocs_338_2022',pages([38])).
et_specification('et_ocs_338_2022',158,'sisbacen_vpn_access_service','documented_item','16.1.2. Declaração de Informações para Fornecimento – DIF, no prazo máximo de até 10 (dez) dias úteis, prorrogável por igual período, a critério do BNDES, contado a partir da convocação do BNDES. Só após a validação do Banco, o documento final deve ser assinado pelo representante da empresa. Atenção: Em caso de contratos que envolvam mais de um fornecedor, deverá ser preenchida uma DIF para cada um.').
et_source_paragraph('et_ocs_338_2022',159,'17. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_338_2022',159,'17').
et_source_location('et_ocs_338_2022',159,pages([38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0159','Anexo I – item 17','17. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c338_2022_et_0159','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0159','et_ocs_338_2022',paragraphs([159])).
et_provenance_page('c338_2022_et_0159','et_ocs_338_2022',pages([38])).
et_specification('et_ocs_338_2022',159,'sisbacen_vpn_access_service','documented_item','17. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_paragraph('et_ocs_338_2022',160,'17.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA:').
et_source_item('et_ocs_338_2022',160,'17.1').
et_source_location('et_ocs_338_2022',160,pages([38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0160','Anexo I – item 17.1','17.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA:').
clause_of('c338_2022_et_0160','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0160','et_ocs_338_2022',paragraphs([160])).
et_provenance_page('c338_2022_et_0160','et_ocs_338_2022',pages([38])).
et_specification('et_ocs_338_2022',160,'sisbacen_vpn_access_service','documented_item','17.1. Além das demais obrigações estipuladas no Contrato ou estabelecidas em lei, constituem, ainda, obrigações da CONTRATADA:').
et_source_paragraph('et_ocs_338_2022',161,'17.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
et_source_item('et_ocs_338_2022',161,'17.1.1').
et_source_location('et_ocs_338_2022',161,pages([38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0161','Anexo I – item 17.1.1','17.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
clause_of('c338_2022_et_0161','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0161','et_ocs_338_2022',paragraphs([161])).
et_provenance_page('c338_2022_et_0161','et_ocs_338_2022',pages([38])).
et_specification('et_ocs_338_2022',161,'sisbacen_vpn_access_service','documented_item','17.1.1. Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
et_source_paragraph('et_ocs_338_2022',162,'17.1.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
et_source_item('et_ocs_338_2022',162,'17.1.2').
et_source_location('et_ocs_338_2022',162,pages([38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0162','Anexo I – item 17.1.2','17.1.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
clause_of('c338_2022_et_0162','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0162','et_ocs_338_2022',paragraphs([162])).
et_provenance_page('c338_2022_et_0162','et_ocs_338_2022',pages([38])).
et_specification('et_ocs_338_2022',162,'sisbacen_vpn_access_service','documented_item','17.1.2. Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
et_source_paragraph('et_ocs_338_2022',163,'17.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
et_source_item('et_ocs_338_2022',163,'17.1.3').
et_source_location('et_ocs_338_2022',163,pages([38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0163','Anexo I – item 17.1.3','17.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
clause_of('c338_2022_et_0163','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0163','et_ocs_338_2022',paragraphs([163])).
et_provenance_page('c338_2022_et_0163','et_ocs_338_2022',pages([38])).
et_specification('et_ocs_338_2022',163,'sisbacen_vpn_access_service','documented_item','17.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
et_source_paragraph('et_ocs_338_2022',164,'17.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_338_2022',164,'17.1.4').
et_source_location('et_ocs_338_2022',164,pages([38])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0164','Anexo I – item 17.1.4','17.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c338_2022_et_0164','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0164','et_ocs_338_2022',paragraphs([164])).
et_provenance_page('c338_2022_et_0164','et_ocs_338_2022',pages([38])).
et_specification('et_ocs_338_2022',164,'sisbacen_vpn_access_service','documented_item','17.1.4. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_paragraph('et_ocs_338_2022',165,'17.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_338_2022',165,'17.1.5').
et_source_location('et_ocs_338_2022',165,pages([38,39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0165','Anexo I – item 17.1.5','17.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c338_2022_et_0165','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0165','et_ocs_338_2022',paragraphs([165])).
et_provenance_page('c338_2022_et_0165','et_ocs_338_2022',pages([38,39])).
et_specification('et_ocs_338_2022',165,'sisbacen_vpn_access_service','documented_item','17.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_paragraph('et_ocs_338_2022',166,'17.1.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade - Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_338_2022',166,'17.1.6').
et_source_location('et_ocs_338_2022',166,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0166','Anexo I – item 17.1.6','17.1.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade - Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c338_2022_et_0166','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0166','et_ocs_338_2022',paragraphs([166])).
et_provenance_page('c338_2022_et_0166','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',166,'sisbacen_vpn_access_service','documented_item','17.1.6. Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade - Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_source_paragraph('et_ocs_338_2022',167,'17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_item('et_ocs_338_2022',167,'17.1.7').
et_source_location('et_ocs_338_2022',167,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0167','Anexo I – item 17.1.7','17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c338_2022_et_0167','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0167','et_ocs_338_2022',paragraphs([167])).
et_provenance_page('c338_2022_et_0167','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',167,'sisbacen_vpn_access_service','documented_item','17.1.7. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_paragraph('et_ocs_338_2022',168,'17.1.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_338_2022',168,'17.1.8').
et_source_location('et_ocs_338_2022',168,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0168','Anexo I – item 17.1.8','17.1.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c338_2022_et_0168','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0168','et_ocs_338_2022',paragraphs([168])).
et_provenance_page('c338_2022_et_0168','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',168,'sisbacen_vpn_access_service','documented_item','17.1.8. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_paragraph('et_ocs_338_2022',169,'17.1.9. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_338_2022',169,'17.1.9').
et_source_location('et_ocs_338_2022',169,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0169','Anexo I – item 17.1.9','17.1.9. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c338_2022_et_0169','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0169','et_ocs_338_2022',paragraphs([169])).
et_provenance_page('c338_2022_et_0169','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',169,'sisbacen_vpn_access_service','documented_item','17.1.9. Devolver, impreterivelmente, ao término do Contrato, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_paragraph('et_ocs_338_2022',170,'17.1.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem').
et_source_item('et_ocs_338_2022',170,'17.1.10').
et_source_location('et_ocs_338_2022',170,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0170','Anexo I – item 17.1.10','17.1.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem').
clause_of('c338_2022_et_0170','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0170','et_ocs_338_2022',paragraphs([170])).
et_provenance_page('c338_2022_et_0170','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',170,'sisbacen_vpn_access_service','documented_item','17.1.10. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem').
et_source_paragraph('et_ocs_338_2022',171,'17.1.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
et_source_item('et_ocs_338_2022',171,'17.1.11').
et_source_location('et_ocs_338_2022',171,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0171','Anexo I – item 17.1.11','17.1.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
clause_of('c338_2022_et_0171','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0171','et_ocs_338_2022',paragraphs([171])).
et_provenance_page('c338_2022_et_0171','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',171,'sisbacen_vpn_access_service','documented_item','17.1.11. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto;').
et_source_paragraph('et_ocs_338_2022',172,'17.1.12. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
et_source_item('et_ocs_338_2022',172,'17.1.12').
et_source_location('et_ocs_338_2022',172,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0172','Anexo I – item 17.1.12','17.1.12. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
clause_of('c338_2022_et_0172','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0172','et_ocs_338_2022',paragraphs([172])).
et_provenance_page('c338_2022_et_0172','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',172,'sisbacen_vpn_access_service','documented_item','17.1.12. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017;').
et_source_paragraph('et_ocs_338_2022',173,'17.1.13. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_item('et_ocs_338_2022',173,'17.1.13').
et_source_location('et_ocs_338_2022',173,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0173','Anexo I – item 17.1.13','17.1.13. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
clause_of('c338_2022_et_0173','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0173','et_ocs_338_2022',paragraphs([173])).
et_provenance_page('c338_2022_et_0173','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',173,'sisbacen_vpn_access_service','documented_item','17.1.13. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES;').
et_source_paragraph('et_ocs_338_2022',174,'17.1.14. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_item('et_ocs_338_2022',174,'17.1.14').
et_source_location('et_ocs_338_2022',174,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0174','Anexo I – item 17.1.14','17.1.14. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
clause_of('c338_2022_et_0174','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0174','et_ocs_338_2022',paragraphs([174])).
et_provenance_page('c338_2022_et_0174','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',174,'sisbacen_vpn_access_service','documented_item','17.1.14. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalização no cumprimento do objeto contratado;').
et_source_paragraph('et_ocs_338_2022',175,'17.1.15. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_source_item('et_ocs_338_2022',175,'17.1.15').
et_source_location('et_ocs_338_2022',175,pages([39])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0175','Anexo I – item 17.1.15','17.1.15. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
clause_of('c338_2022_et_0175','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0175','et_ocs_338_2022',paragraphs([175])).
et_provenance_page('c338_2022_et_0175','et_ocs_338_2022',pages([39])).
et_specification('et_ocs_338_2022',175,'sisbacen_vpn_access_service','documented_item','17.1.15. Responder pelos danos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execução do objeto contratado. A fiscalização ou o acompanhamento do BNDES não excluirá ou reduzirá essa responsabilidade da CONTRATADA;').
et_source_paragraph('et_ocs_338_2022',176,'18. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_338_2022',176,'18').
et_source_location('et_ocs_338_2022',176,pages([40])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0176','Anexo I – item 18','18. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c338_2022_et_0176','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0176','et_ocs_338_2022',paragraphs([176])).
et_provenance_page('c338_2022_et_0176','et_ocs_338_2022',pages([40])).
et_specification('et_ocs_338_2022',176,'sisbacen_vpn_access_service','documented_item','18. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_paragraph('et_ocs_338_2022',177,'18.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Descrição Quantidade Valor Unitário Valor Total').
et_source_item('et_ocs_338_2022',177,'18.1').
et_source_location('et_ocs_338_2022',177,pages([40])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0177','Anexo I – item 18.1','18.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Descrição Quantidade Valor Unitário Valor Total').
clause_of('c338_2022_et_0177','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0177','et_ocs_338_2022',paragraphs([177])).
et_provenance_page('c338_2022_et_0177','et_ocs_338_2022',pages([40])).
et_tender_requirement('et_ocs_338_2022',177,'18.1. O valor estimado da licitação foi obtido com base em pesquisa de contratos e cotações, sendo veiculado aqui para permitir que os licitantes tenham referência mais precisa para a adequada formulação de suas propostas e observem os seguintes preços unitários máximos: Descrição Quantidade Valor Unitário Valor Total').
et_source_paragraph('et_ocs_338_2022',178,'1. Serviço de Implantação dos acessos ao Sistema de Informações do Banco Central – 1 R$ 3.000,00 R$ 3.000,00 SISBACEN').
et_source_item('et_ocs_338_2022',178,'1').
et_source_location('et_ocs_338_2022',178,pages([40])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0178','Anexo I – item 1','1. Serviço de Implantação dos acessos ao Sistema de Informações do Banco Central – 1 R$ 3.000,00 R$ 3.000,00 SISBACEN').
clause_of('c338_2022_et_0178','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0178','et_ocs_338_2022',paragraphs([178])).
et_provenance_page('c338_2022_et_0178','et_ocs_338_2022',pages([40])).
et_specification('et_ocs_338_2022',178,'sisbacen_vpn_access_service','documented_item','1. Serviço de Implantação dos acessos ao Sistema de Informações do Banco Central – 1 R$ 3.000,00 R$ 3.000,00 SISBACEN').
et_source_paragraph('et_ocs_338_2022',179,'2. Serviço mensal de acesso ao Sistema de 60 meses R$ 3.082,00 R$ 184.920,00 Informações do Banco Central – SISBACEN Valor Total R$ 187.920,00').
et_source_item('et_ocs_338_2022',179,'2').
et_source_location('et_ocs_338_2022',179,pages([40])).
contract_clause('contrato_ocs_338_2022','c338_2022_et_0179','Anexo I – item 2','2. Serviço mensal de acesso ao Sistema de 60 meses R$ 3.082,00 R$ 184.920,00 Informações do Banco Central – SISBACEN Valor Total R$ 187.920,00').
clause_of('c338_2022_et_0179','contrato_ocs_338_2022').
et_provenance('c338_2022_et_0179','et_ocs_338_2022',paragraphs([179])).
et_provenance_page('c338_2022_et_0179','et_ocs_338_2022',pages([40])).
et_specification('et_ocs_338_2022',179,'sisbacen_vpn_access_service','documented_item','2. Serviço mensal de acesso ao Sistema de 60 meses R$ 3.082,00 R$ 184.920,00 Informações do Banco Central – SISBACEN Valor Total R$ 187.920,00').
et_document_link('et_ocs_338_2022','contrato_ocs_338_2022','c338_2022_main_0004').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de acesso ao Sistema de Informações do Banco Central - SISBACEN, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 41/2022 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c338_2022_norm_0001','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0001','doc_ocs_338_2022',paragraphs([4])).
contract_provenance_page('c338_2022_norm_0001','doc_ocs_338_2022',pages([1])).
document_unit_parent('c338_2022_norm_0001','c338_2022_main_0004').
action_type('provide_sisbacen_access_service').
action_label('provide_sisbacen_access_service','provide sisbacen access service').
contract_legal_relation('c338_2022_norm_0001','duty_to_act','c338_2022_provider','provide_sisbacen_access_service','none','general').
contract_action_target('c338_2022_norm_0001','provide_sisbacen_access_service','contracted_vpn_service').
instance_of('c338_2022_lm_0001','duty_to_act').
instance_of('c338_2022_lm_0001','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0001','c338_2022_norm_0001').
legal_moment_bearer('c338_2022_lm_0001','c338_2022_provider').
legal_moment_action('c338_2022_lm_0001','provide_sisbacen_access_service').
legal_moment_condition('c338_2022_lm_0001','none').
legal_moment_part_of_agreement('c338_2022_lm_0001','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0001','duty_to_act','c338_2022_provider','provide_sisbacen_access_service').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0002','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c338_2022_norm_0002','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0002','doc_ocs_338_2022',paragraphs([8])).
contract_provenance_page('c338_2022_norm_0002','doc_ocs_338_2022',pages([2])).
document_unit_parent('c338_2022_norm_0002','c338_2022_main_0008').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c338_2022_norm_0002','duty_to_act','c338_2022_provider','meet_contract_service_levels','none','general').
contract_action_target('c338_2022_norm_0002','meet_contract_service_levels','contracted_scope').
instance_of('c338_2022_lm_0002','duty_to_act').
instance_of('c338_2022_lm_0002','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0002','c338_2022_norm_0002').
legal_moment_bearer('c338_2022_lm_0002','c338_2022_provider').
legal_moment_action('c338_2022_lm_0002','meet_contract_service_levels').
legal_moment_condition('c338_2022_lm_0002','none').
legal_moment_part_of_agreement('c338_2022_lm_0002','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0002','duty_to_act','c338_2022_provider','meet_contract_service_levels').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0003','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao serviço de implantação em parcela única, após a emissão do Termo de Recebimento Definitivo; e o serviço de acesso ao SISBACEN, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c338_2022_norm_0003','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0003','doc_ocs_338_2022',paragraphs([16])).
contract_provenance_page('c338_2022_norm_0003','doc_ocs_338_2022',pages([3])).
document_unit_parent('c338_2022_norm_0003','c338_2022_main_0016').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c338_2022_norm_0003','duty_to_act','c338_2022_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c338_2022_norm_0003','pay_contract_price','contract_price').
instance_of('c338_2022_lm_0003','duty_to_act').
instance_of('c338_2022_lm_0003','sc_burden_or_lack').
legal_moment_source('c338_2022_lm_0003','c338_2022_norm_0003').
legal_moment_bearer('c338_2022_lm_0003','c338_2022_customer').
legal_moment_action('c338_2022_lm_0003','pay_contract_price').
legal_moment_condition('c338_2022_lm_0003','after_contract_performance').
legal_moment_part_of_agreement('c338_2022_lm_0003','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0004','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c338_2022_norm_0004','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0004','doc_ocs_338_2022',paragraphs([68])).
contract_provenance_page('c338_2022_norm_0004','doc_ocs_338_2022',pages([8])).
document_unit_parent('c338_2022_norm_0004','c338_2022_main_0068').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c338_2022_norm_0004','duty_to_act','c338_2022_provider','maintain_qualification_requirements','none','general').
contract_action_target('c338_2022_norm_0004','maintain_qualification_requirements','qualification_requirements').
instance_of('c338_2022_lm_0004','duty_to_act').
instance_of('c338_2022_lm_0004','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0004','c338_2022_norm_0004').
legal_moment_bearer('c338_2022_lm_0004','c338_2022_provider').
legal_moment_action('c338_2022_lm_0004','maintain_qualification_requirements').
legal_moment_condition('c338_2022_lm_0004','none').
legal_moment_part_of_agreement('c338_2022_lm_0004','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0004','duty_to_act','c338_2022_provider','maintain_qualification_requirements').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0005','CLÁUSULA DÉCIMA QUARTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, José Wilson Freire de Oliveira, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c338_2022_norm_0005','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0005','doc_ocs_338_2022',paragraphs([133])).
contract_provenance_page('c338_2022_norm_0005','doc_ocs_338_2022',pages([14])).
document_unit_parent('c338_2022_norm_0005','c338_2022_main_0133').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c338_2022_norm_0005','right_to_action','c338_2022_customer','audit_contract_execution','none','general').
contract_action_target('c338_2022_norm_0005','audit_contract_execution','contract_execution').
instance_of('c338_2022_lm_0005','right_to_action').
instance_of('c338_2022_lm_0005','sc_entitlement').
legal_moment_source('c338_2022_lm_0005','c338_2022_norm_0005').
legal_moment_bearer('c338_2022_lm_0005','c338_2022_customer').
legal_moment_action('c338_2022_lm_0005','audit_contract_execution').
legal_moment_condition('c338_2022_lm_0005','none').
legal_moment_part_of_agreement('c338_2022_lm_0005','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0005','right_to_action','c338_2022_customer','audit_contract_execution').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0006','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c338_2022_norm_0006','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0006','doc_ocs_338_2022',paragraphs([102])).
contract_provenance_page('c338_2022_norm_0006','doc_ocs_338_2022',pages([11])).
document_unit_parent('c338_2022_norm_0006','c338_2022_main_0102').
action_type('access_confidential_information_without_written_authorization').
action_label('access_confidential_information_without_written_authorization','access confidential information without written authorization').
contract_legal_relation('c338_2022_norm_0006','duty_to_omit','c338_2022_provider','access_confidential_information_without_written_authorization','none','general').
contract_action_target('c338_2022_norm_0006','access_confidential_information_without_written_authorization','customer_confidential_information').
instance_of('c338_2022_lm_0006','duty_to_omit').
instance_of('c338_2022_lm_0006','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0006','c338_2022_norm_0006').
legal_moment_bearer('c338_2022_lm_0006','c338_2022_provider').
legal_moment_action('c338_2022_lm_0006','access_confidential_information_without_written_authorization').
legal_moment_condition('c338_2022_lm_0006','none').
legal_moment_part_of_agreement('c338_2022_lm_0006','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0006','duty_to_omit','c338_2022_provider','access_confidential_information_without_written_authorization').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0007','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c338_2022_norm_0007','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0007','doc_ocs_338_2022',paragraphs([102])).
contract_provenance_page('c338_2022_norm_0007','doc_ocs_338_2022',pages([11])).
document_unit_parent('c338_2022_norm_0007','c338_2022_main_0102').
action_type('access_confidential_information').
action_label('access_confidential_information','access confidential information').
contract_legal_relation('c338_2022_norm_0007','permission_to_act','c338_2022_provider','access_confidential_information','subject_to_customer_approval','general').
contract_action_target('c338_2022_norm_0007','access_confidential_information','customer_confidential_information').
instance_of('c338_2022_lm_0007','permission_to_act').
instance_of('c338_2022_lm_0007','hsp_entitlement').
legal_moment_source('c338_2022_lm_0007','c338_2022_norm_0007').
legal_moment_bearer('c338_2022_lm_0007','c338_2022_provider').
legal_moment_action('c338_2022_lm_0007','access_confidential_information').
legal_moment_condition('c338_2022_lm_0007','subject_to_customer_approval').
legal_moment_part_of_agreement('c338_2022_lm_0007','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0008','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / V.','V. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c338_2022_norm_0008','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0008','doc_ocs_338_2022',paragraphs([108])).
contract_provenance_page('c338_2022_norm_0008','doc_ocs_338_2022',pages([11])).
document_unit_parent('c338_2022_norm_0008','c338_2022_main_0108').
action_type('comply_with_signed_representative_confidentiality_term').
action_label('comply_with_signed_representative_confidentiality_term','comply with signed representative confidentiality term').
contract_legal_relation('c338_2022_norm_0008','duty_to_act','c338_2022_provider','comply_with_signed_representative_confidentiality_term','none','general').
contract_action_target('c338_2022_norm_0008','comply_with_signed_representative_confidentiality_term','representative_confidentiality_term').
instance_of('c338_2022_lm_0008','duty_to_act').
instance_of('c338_2022_lm_0008','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0008','c338_2022_norm_0008').
legal_moment_bearer('c338_2022_lm_0008','c338_2022_provider').
legal_moment_action('c338_2022_lm_0008','comply_with_signed_representative_confidentiality_term').
legal_moment_condition('c338_2022_lm_0008','none').
legal_moment_part_of_agreement('c338_2022_lm_0008','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0008','duty_to_act','c338_2022_provider','comply_with_signed_representative_confidentiality_term').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0009','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c338_2022_norm_0009','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0009','doc_ocs_338_2022',paragraphs([151])).
contract_provenance_page('c338_2022_norm_0009','doc_ocs_338_2022',pages([16])).
document_unit_parent('c338_2022_norm_0009','c338_2022_main_0151').
action_type('subcontract_contract_execution').
action_label('subcontract_contract_execution','subcontract contract execution').
contract_legal_relation('c338_2022_norm_0009','duty_to_omit','c338_2022_provider','subcontract_contract_execution','none','general').
contract_action_target('c338_2022_norm_0009','subcontract_contract_execution','contracted_scope').
instance_of('c338_2022_lm_0009','duty_to_omit').
instance_of('c338_2022_lm_0009','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0009','c338_2022_norm_0009').
legal_moment_bearer('c338_2022_lm_0009','c338_2022_provider').
legal_moment_action('c338_2022_lm_0009','subcontract_contract_execution').
legal_moment_condition('c338_2022_lm_0009','none').
legal_moment_part_of_agreement('c338_2022_lm_0009','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0009','duty_to_omit','c338_2022_provider','subcontract_contract_execution').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0010','CLÁUSULA DÉCIMA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c338_2022_norm_0010','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0010','doc_ocs_338_2022',paragraphs([79])).
contract_provenance_page('c338_2022_norm_0010','doc_ocs_338_2022',pages([8])).
document_unit_parent('c338_2022_norm_0010','c338_2022_main_0079').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c338_2022_norm_0010','duty_to_act','c338_2022_provider','appoint_contract_representative','none','general').
contract_action_target('c338_2022_norm_0010','appoint_contract_representative','contract_execution').
instance_of('c338_2022_lm_0010','duty_to_act').
instance_of('c338_2022_lm_0010','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0010','c338_2022_norm_0010').
legal_moment_bearer('c338_2022_lm_0010','c338_2022_provider').
legal_moment_action('c338_2022_lm_0010','appoint_contract_representative').
legal_moment_condition('c338_2022_lm_0010','none').
legal_moment_part_of_agreement('c338_2022_lm_0010','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0010','duty_to_act','c338_2022_provider','appoint_contract_representative').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0011','CLÁUSULA DÉCIMA SEGUNDA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c338_2022_norm_0011','contrato_ocs_338_2022').
contract_provenance('c338_2022_norm_0011','doc_ocs_338_2022',paragraphs([104])).
contract_provenance_page('c338_2022_norm_0011','doc_ocs_338_2022',pages([11])).
document_unit_parent('c338_2022_norm_0011','c338_2022_main_0104').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c338_2022_norm_0011','duty_to_act','c338_2022_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c338_2022_norm_0011','maintain_confidentiality','customer_confidential_information').
instance_of('c338_2022_lm_0011','duty_to_act').
instance_of('c338_2022_lm_0011','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0011','c338_2022_norm_0011').
legal_moment_bearer('c338_2022_lm_0011','c338_2022_provider').
legal_moment_action('c338_2022_lm_0011','maintain_confidentiality').
legal_moment_condition('c338_2022_lm_0011','if_accessed').
legal_moment_part_of_agreement('c338_2022_lm_0011','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0012','Anexo I – item 1.1','1.1. Contratação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, através de uma conexão segura e privada – VPN, utilizando o protocolo SSH (Secure Socket Shell), incluindo o serviço de ativação a partir das dependências do BNDES, conforme estas Especificações Técnicas.').
clause_of('c338_2022_norm_0012','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0012','et_ocs_338_2022',paragraphs([3])).
et_provenance_page('c338_2022_norm_0012','et_ocs_338_2022',pages([20])).
document_unit_parent('c338_2022_norm_0012','c338_2022_et_0003').
et_legal_relation('c338_2022_norm_0012','duty_to_act','c338_2022_provider','provide_sisbacen_access_service','none','general').
et_action_target('c338_2022_norm_0012','provide_sisbacen_access_service','contracted_vpn_service').
et_clause_scope('c338_2022_norm_0012','general').
instance_of('c338_2022_lm_0012','duty_to_act').
instance_of('c338_2022_lm_0012','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0012','c338_2022_norm_0012').
legal_moment_bearer('c338_2022_lm_0012','c338_2022_provider').
legal_moment_action('c338_2022_lm_0012','provide_sisbacen_access_service').
legal_moment_condition('c338_2022_lm_0012','none').
legal_moment_part_of_agreement('c338_2022_lm_0012','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0012','duty_to_act','c338_2022_provider','provide_sisbacen_access_service').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0013','Anexo I – item 3.3','3.3. Os serviços em tela visam manter o acesso do BNDES ao Banco Central do Brasil, através da contratação de empresa especializada e credenciada na prestação dos serviços de conexão, na modalidade Service Bureau, incluído o estabelecimento de circuitos virtuais do tipo VPN - Virtual Private Networks, via Internet, e os serviços de ativação, suporte e manutenção dos recursos destinado a conexão lógica do BNDES ao Banco Central do Brasil, possibilitando utilizar o sistema SISBACEN.').
clause_of('c338_2022_norm_0013','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0013','et_ocs_338_2022',paragraphs([10])).
et_provenance_page('c338_2022_norm_0013','et_ocs_338_2022',pages([21])).
document_unit_parent('c338_2022_norm_0013','c338_2022_et_0010').
action_type('establish_virtual_private_networks').
action_label('establish_virtual_private_networks','establish virtual private networks').
et_legal_relation('c338_2022_norm_0013','duty_to_act','c338_2022_provider','establish_virtual_private_networks','none','general').
et_action_target('c338_2022_norm_0013','establish_virtual_private_networks','customer_vpn_circuits').
et_clause_scope('c338_2022_norm_0013','general').
instance_of('c338_2022_lm_0013','duty_to_act').
instance_of('c338_2022_lm_0013','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0013','c338_2022_norm_0013').
legal_moment_bearer('c338_2022_lm_0013','c338_2022_provider').
legal_moment_action('c338_2022_lm_0013','establish_virtual_private_networks').
legal_moment_condition('c338_2022_lm_0013','none').
legal_moment_part_of_agreement('c338_2022_lm_0013','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0013','duty_to_act','c338_2022_provider','establish_virtual_private_networks').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0014','Anexo I – item 7.2 + 7.6','7.2. A CONTRATADA deverá fornecer toda infraestrutura e todo o suporte necessário à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos serviços, assegurando os níveis de serviço especificados no item 10 deste Anexo, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES. 7.6. O acesso para os terminais virtuais se dará através do estabelecimento 4 (quatro) circuitos virtuais (VPNs simultâneos via Internet), através do protocolo IPsec, entre os datacenters do BNDES e os datacenters da CONTRATADA, utilizando os firewalls e circuitos de Internet do BNDES como origem e os equipamentos e circuitos de Internet da CONTRATADA como destino.').
clause_of('c338_2022_norm_0014','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0014','et_ocs_338_2022',paragraphs([44,50])).
et_provenance_page('c338_2022_norm_0014','et_ocs_338_2022',pages([24])).
document_unit_parent('c338_2022_norm_0014','c338_2022_et_0044').
document_unit_parent('c338_2022_norm_0014','c338_2022_et_0050').
action_type('operate_networks').
action_label('operate_networks','operate networks').
et_legal_relation('c338_2022_norm_0014','duty_to_act','c338_2022_provider','operate_networks','none','general').
et_action_target('c338_2022_norm_0014','operate_networks','customer_networks').
et_clause_scope('c338_2022_norm_0014','general').
instance_of('c338_2022_lm_0014','duty_to_act').
instance_of('c338_2022_lm_0014','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0014','c338_2022_norm_0014').
legal_moment_bearer('c338_2022_lm_0014','c338_2022_provider').
legal_moment_action('c338_2022_lm_0014','operate_networks').
legal_moment_condition('c338_2022_lm_0014','none').
legal_moment_part_of_agreement('c338_2022_lm_0014','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0014','duty_to_act','c338_2022_provider','operate_networks').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0015','Anexo I – item 7.2','7.2. A CONTRATADA deverá fornecer toda infraestrutura e todo o suporte necessário à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos serviços, assegurando os níveis de serviço especificados no item 10 deste Anexo, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c338_2022_norm_0015','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0015','et_ocs_338_2022',paragraphs([44])).
et_provenance_page('c338_2022_norm_0015','et_ocs_338_2022',pages([24])).
document_unit_parent('c338_2022_norm_0015','c338_2022_et_0044').
action_type('access_or_change_customer_local_network_equipment').
action_label('access_or_change_customer_local_network_equipment','access or change customer local network equipment').
et_legal_relation('c338_2022_norm_0015','duty_to_omit','c338_2022_provider','access_or_change_customer_local_network_equipment','none','general').
et_action_target('c338_2022_norm_0015','access_or_change_customer_local_network_equipment','customer_local_network_equipment').
et_clause_scope('c338_2022_norm_0015','general').
instance_of('c338_2022_lm_0015','duty_to_omit').
instance_of('c338_2022_lm_0015','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0015','c338_2022_norm_0015').
legal_moment_bearer('c338_2022_lm_0015','c338_2022_provider').
legal_moment_action('c338_2022_lm_0015','access_or_change_customer_local_network_equipment').
legal_moment_condition('c338_2022_lm_0015','none').
legal_moment_part_of_agreement('c338_2022_lm_0015','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0015','duty_to_omit','c338_2022_provider','access_or_change_customer_local_network_equipment').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0016','Anexo I – item 7.2','7.2. A CONTRATADA deverá fornecer toda infraestrutura e todo o suporte necessário à viabilização dos serviços prestados, incluindo a configuração, manutenção e gerenciamento proativo dos serviços, assegurando os níveis de serviço especificados no item 10 deste Anexo, não sendo permitido qualquer tipo de acesso ou alteração nos equipamentos das redes de dados locais pertencentes ao BNDES.').
clause_of('c338_2022_norm_0016','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0016','et_ocs_338_2022',paragraphs([44])).
et_provenance_page('c338_2022_norm_0016','et_ocs_338_2022',pages([24])).
document_unit_parent('c338_2022_norm_0016','c338_2022_et_0044').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
et_legal_relation('c338_2022_norm_0016','duty_to_act','c338_2022_provider','provide_technical_support','none','general').
et_action_target('c338_2022_norm_0016','provide_technical_support','contracted_technical_support').
et_clause_scope('c338_2022_norm_0016','general').
instance_of('c338_2022_lm_0016','duty_to_act').
instance_of('c338_2022_lm_0016','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0016','c338_2022_norm_0016').
legal_moment_bearer('c338_2022_lm_0016','c338_2022_provider').
legal_moment_action('c338_2022_lm_0016','provide_technical_support').
legal_moment_condition('c338_2022_lm_0016','none').
legal_moment_part_of_agreement('c338_2022_lm_0016','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0016','duty_to_act','c338_2022_provider','provide_technical_support').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0017','Anexo I – item 7.5','7.5. A CONTRATADA deverá possuir instalações redundantes e procedimentos automáticos e de manutenção em caso de desastre (Disaster Recovery System - DRS).').
clause_of('c338_2022_norm_0017','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0017','et_ocs_338_2022',paragraphs([47])).
et_provenance_page('c338_2022_norm_0017','et_ocs_338_2022',pages([24])).
document_unit_parent('c338_2022_norm_0017','c338_2022_et_0047').
action_type('maintain_redundant_infrastructure_and_disaster_recovery').
action_label('maintain_redundant_infrastructure_and_disaster_recovery','maintain redundant infrastructure and disaster recovery').
et_legal_relation('c338_2022_norm_0017','duty_to_act','c338_2022_provider','maintain_redundant_infrastructure_and_disaster_recovery','none','general').
et_action_target('c338_2022_norm_0017','maintain_redundant_infrastructure_and_disaster_recovery','provider_service_infrastructure').
et_clause_scope('c338_2022_norm_0017','general').
instance_of('c338_2022_lm_0017','duty_to_act').
instance_of('c338_2022_lm_0017','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0017','c338_2022_norm_0017').
legal_moment_bearer('c338_2022_lm_0017','c338_2022_provider').
legal_moment_action('c338_2022_lm_0017','maintain_redundant_infrastructure_and_disaster_recovery').
legal_moment_condition('c338_2022_lm_0017','none').
legal_moment_part_of_agreement('c338_2022_lm_0017','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0017','duty_to_act','c338_2022_provider','maintain_redundant_infrastructure_and_disaster_recovery').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0018','Anexo I – item 7.5.2','7.5.2. Os circuitos virtuais fornecidos deverão ser terminados em datacenters diversos da CONTRATADA (ambiente de produção e redundância), de forma que nenhum datacenter da CONTRATADA concentre mais de 50% (cinquenta por cento) dos circuitos virtuais fornecidos.').
clause_of('c338_2022_norm_0018','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0018','et_ocs_338_2022',paragraphs([49])).
et_provenance_page('c338_2022_norm_0018','et_ocs_338_2022',pages([24])).
document_unit_parent('c338_2022_norm_0018','c338_2022_et_0049').
action_type('terminate_virtual_circuits_in_distinct_provider_datacenters').
action_label('terminate_virtual_circuits_in_distinct_provider_datacenters','terminate virtual circuits in distinct provider datacenters').
et_legal_relation('c338_2022_norm_0018','duty_to_act','c338_2022_provider','terminate_virtual_circuits_in_distinct_provider_datacenters','none','general').
et_action_target('c338_2022_norm_0018','terminate_virtual_circuits_in_distinct_provider_datacenters','customer_vpn_circuits').
et_clause_scope('c338_2022_norm_0018','general').
instance_of('c338_2022_lm_0018','duty_to_act').
instance_of('c338_2022_lm_0018','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0018','c338_2022_norm_0018').
legal_moment_bearer('c338_2022_lm_0018','c338_2022_provider').
legal_moment_action('c338_2022_lm_0018','terminate_virtual_circuits_in_distinct_provider_datacenters').
legal_moment_condition('c338_2022_lm_0018','none').
legal_moment_part_of_agreement('c338_2022_lm_0018','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0018','duty_to_act','c338_2022_provider','terminate_virtual_circuits_in_distinct_provider_datacenters').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0019','Anexo I – item 7.6','7.6. O acesso para os terminais virtuais se dará através do estabelecimento 4 (quatro) circuitos virtuais (VPNs simultâneos via Internet), através do protocolo IPsec, entre os datacenters do BNDES e os datacenters da CONTRATADA, utilizando os firewalls e circuitos de Internet do BNDES como origem e os equipamentos e circuitos de Internet da CONTRATADA como destino.').
clause_of('c338_2022_norm_0019','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0019','et_ocs_338_2022',paragraphs([50])).
et_provenance_page('c338_2022_norm_0019','et_ocs_338_2022',pages([24])).
document_unit_parent('c338_2022_norm_0019','c338_2022_et_0050').
et_legal_relation('c338_2022_norm_0019','duty_to_act','c338_2022_provider','establish_virtual_private_networks','none','general').
et_action_target('c338_2022_norm_0019','establish_virtual_private_networks','customer_vpn_circuits').
et_clause_scope('c338_2022_norm_0019','general').
instance_of('c338_2022_lm_0019','duty_to_act').
instance_of('c338_2022_lm_0019','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0019','c338_2022_norm_0019').
legal_moment_bearer('c338_2022_lm_0019','c338_2022_provider').
legal_moment_action('c338_2022_lm_0019','establish_virtual_private_networks').
legal_moment_condition('c338_2022_lm_0019','none').
legal_moment_part_of_agreement('c338_2022_lm_0019','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0019','duty_to_act','c338_2022_provider','establish_virtual_private_networks').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0020','Anexo I – item 7.7','7.7. Os circuitos virtuais (VPNs) deverão utilizar, no mínimo, criptografia AES com chave de 256 bits e autenticação SHA2.').
clause_of('c338_2022_norm_0020','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0020','et_ocs_338_2022',paragraphs([51])).
et_provenance_page('c338_2022_norm_0020','et_ocs_338_2022',pages([24])).
document_unit_parent('c338_2022_norm_0020','c338_2022_et_0051').
action_type('encrypt_and_authenticate_vpn_circuits').
action_label('encrypt_and_authenticate_vpn_circuits','encrypt and authenticate vpn circuits').
et_legal_relation('c338_2022_norm_0020','duty_to_act','c338_2022_provider','encrypt_and_authenticate_vpn_circuits','none','general').
et_action_target('c338_2022_norm_0020','encrypt_and_authenticate_vpn_circuits','customer_vpn_circuits').
et_clause_scope('c338_2022_norm_0020','general').
instance_of('c338_2022_lm_0020','duty_to_act').
instance_of('c338_2022_lm_0020','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0020','c338_2022_norm_0020').
legal_moment_bearer('c338_2022_lm_0020','c338_2022_provider').
legal_moment_action('c338_2022_lm_0020','encrypt_and_authenticate_vpn_circuits').
legal_moment_condition('c338_2022_lm_0020','none').
legal_moment_part_of_agreement('c338_2022_lm_0020','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0020','duty_to_act','c338_2022_provider','encrypt_and_authenticate_vpn_circuits').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0021','Anexo I – item 7.9','7.9. Os circuitos virtuais (VPNs) deverão funcionar sem a necessidade de instalação de roteadores ou outros equipamentos ou softwares nas instalações do BNDES. Portanto, o serviço de ativação compreenderá, apenas, a configuração lógica da VPN e dos terminais virtuais.').
clause_of('c338_2022_norm_0021','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0021','et_ocs_338_2022',paragraphs([54])).
et_provenance_page('c338_2022_norm_0021','et_ocs_338_2022',pages([25])).
document_unit_parent('c338_2022_norm_0021','c338_2022_et_0054').
action_type('configure_logical_vpn_and_virtual_terminals').
action_label('configure_logical_vpn_and_virtual_terminals','configure logical vpn and virtual terminals').
et_legal_relation('c338_2022_norm_0021','duty_to_act','c338_2022_provider','configure_logical_vpn_and_virtual_terminals','none','general').
et_action_target('c338_2022_norm_0021','configure_logical_vpn_and_virtual_terminals','customer_vpn_circuits').
et_clause_scope('c338_2022_norm_0021','general').
instance_of('c338_2022_lm_0021','duty_to_act').
instance_of('c338_2022_lm_0021','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0021','c338_2022_norm_0021').
legal_moment_bearer('c338_2022_lm_0021','c338_2022_provider').
legal_moment_action('c338_2022_lm_0021','configure_logical_vpn_and_virtual_terminals').
legal_moment_condition('c338_2022_lm_0021','none').
legal_moment_part_of_agreement('c338_2022_lm_0021','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0021','duty_to_act','c338_2022_provider','configure_logical_vpn_and_virtual_terminals').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0022','Anexo I – item 7.10','7.10. A CONTRATADA deverá possuir, no mínimo, 2 (duas) conexões com a Internet, em datacenters diversos (produção e contingência), com capacidade livre e reservada para o BNDES de, no mínimo, 2 (dois) Mbps em cada, por operadoras de telecomunicações e backbones distintos, e dois hosts/firewalls distintos, ligados às respectivas conexões, de forma que o BNDES possa estabelecer os túneis VPN com a CONTRATADA através de circuitos distintos e independentes.').
clause_of('c338_2022_norm_0022','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0022','et_ocs_338_2022',paragraphs([55])).
et_provenance_page('c338_2022_norm_0022','et_ocs_338_2022',pages([25])).
document_unit_parent('c338_2022_norm_0022','c338_2022_et_0055').
action_type('reserve_connectivity_for_customer').
action_label('reserve_connectivity_for_customer','reserve connectivity for customer').
et_legal_relation('c338_2022_norm_0022','duty_to_act','c338_2022_provider','reserve_connectivity_for_customer','none','general').
et_action_target('c338_2022_norm_0022','reserve_connectivity_for_customer','provider_service_infrastructure').
et_clause_scope('c338_2022_norm_0022','general').
instance_of('c338_2022_lm_0022','duty_to_act').
instance_of('c338_2022_lm_0022','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0022','c338_2022_norm_0022').
legal_moment_bearer('c338_2022_lm_0022','c338_2022_provider').
legal_moment_action('c338_2022_lm_0022','reserve_connectivity_for_customer').
legal_moment_condition('c338_2022_lm_0022','none').
legal_moment_part_of_agreement('c338_2022_lm_0022','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0022','duty_to_act','c338_2022_provider','reserve_connectivity_for_customer').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0023','Anexo I – item 7.11','7.11. A CONTRATADA deverá disponibilizar, no mínimo, 25 (vinte e cinco) terminais de acesso ao SISBACEN alocados dinamicamente para os usuários do BNDES.').
clause_of('c338_2022_norm_0023','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0023','et_ocs_338_2022',paragraphs([56])).
et_provenance_page('c338_2022_norm_0023','et_ocs_338_2022',pages([25])).
document_unit_parent('c338_2022_norm_0023','c338_2022_et_0056').
action_type('provide_dynamic_sisbacen_access_terminals').
action_label('provide_dynamic_sisbacen_access_terminals','provide dynamic sisbacen access terminals').
et_legal_relation('c338_2022_norm_0023','duty_to_act','c338_2022_provider','provide_dynamic_sisbacen_access_terminals','none','general').
et_action_target('c338_2022_norm_0023','provide_dynamic_sisbacen_access_terminals','customer_sisbacen_access_terminals').
et_clause_scope('c338_2022_norm_0023','general').
instance_of('c338_2022_lm_0023','duty_to_act').
instance_of('c338_2022_lm_0023','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0023','c338_2022_norm_0023').
legal_moment_bearer('c338_2022_lm_0023','c338_2022_provider').
legal_moment_action('c338_2022_lm_0023','provide_dynamic_sisbacen_access_terminals').
legal_moment_condition('c338_2022_lm_0023','none').
legal_moment_part_of_agreement('c338_2022_lm_0023','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0023','duty_to_act','c338_2022_provider','provide_dynamic_sisbacen_access_terminals').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0024','Anexo I – item 7.13','7.13. O BNDES definirá os endereços IP que serão utilizados pelos servidores de terminais para o acesso ao SISBACEN, de modo a preservar as configurações atualmente em utilização no BNDES. Poderão ser solicitados até 10 (dez) endereços IP diferentes. Caberá a CONTRATADA configurar os NATs adequados em sua rede.').
clause_of('c338_2022_norm_0024','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0024','et_ocs_338_2022',paragraphs([59])).
et_provenance_page('c338_2022_norm_0024','et_ocs_338_2022',pages([25])).
document_unit_parent('c338_2022_norm_0024','c338_2022_et_0059').
action_type('configure_nat_on_provider_network').
action_label('configure_nat_on_provider_network','configure nat on provider network').
et_legal_relation('c338_2022_norm_0024','duty_to_act','c338_2022_provider','configure_nat_on_provider_network','none','general').
et_action_target('c338_2022_norm_0024','configure_nat_on_provider_network','provider_service_infrastructure').
et_clause_scope('c338_2022_norm_0024','general').
instance_of('c338_2022_lm_0024','duty_to_act').
instance_of('c338_2022_lm_0024','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0024','c338_2022_norm_0024').
legal_moment_bearer('c338_2022_lm_0024','c338_2022_provider').
legal_moment_action('c338_2022_lm_0024','configure_nat_on_provider_network').
legal_moment_condition('c338_2022_lm_0024','none').
legal_moment_part_of_agreement('c338_2022_lm_0024','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0024','duty_to_act','c338_2022_provider','configure_nat_on_provider_network').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0025','Anexo I – item 7.14','7.14. O acesso ao SISBACEN será feito por SSH diretamente a partir da rede do BNDES sem a instalação de nenhum outro software que não seja o cliente SSH (Putty, por exemplo), sendo necessário apenas a configuração do endereço IP do servidor de comunicação, previamente definido pelo BNDES. A alocação e a desalocação dos terminais nos servidores da CONTRATADA deverá ocorrer de forma dinâmica e automática.').
clause_of('c338_2022_norm_0025','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0025','et_ocs_338_2022',paragraphs([61])).
et_provenance_page('c338_2022_norm_0025','et_ocs_338_2022',pages([26])).
document_unit_parent('c338_2022_norm_0025','c338_2022_et_0061').
action_type('dynamically_allocate_and_deallocate_virtual_terminals').
action_label('dynamically_allocate_and_deallocate_virtual_terminals','dynamically allocate and deallocate virtual terminals').
et_legal_relation('c338_2022_norm_0025','duty_to_act','c338_2022_provider','dynamically_allocate_and_deallocate_virtual_terminals','none','general').
et_action_target('c338_2022_norm_0025','dynamically_allocate_and_deallocate_virtual_terminals','provider_terminal_servers').
et_clause_scope('c338_2022_norm_0025','general').
instance_of('c338_2022_lm_0025','duty_to_act').
instance_of('c338_2022_lm_0025','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0025','c338_2022_norm_0025').
legal_moment_bearer('c338_2022_lm_0025','c338_2022_provider').
legal_moment_action('c338_2022_lm_0025','dynamically_allocate_and_deallocate_virtual_terminals').
legal_moment_condition('c338_2022_lm_0025','none').
legal_moment_part_of_agreement('c338_2022_lm_0025','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0025','duty_to_act','c338_2022_provider','dynamically_allocate_and_deallocate_virtual_terminals').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0026','Anexo I – item 8.1','8.1. A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
clause_of('c338_2022_norm_0026','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0026','et_ocs_338_2022',paragraphs([63])).
et_provenance_page('c338_2022_norm_0026','et_ocs_338_2022',pages([26])).
document_unit_parent('c338_2022_norm_0026','c338_2022_et_0063').
et_legal_relation('c338_2022_norm_0026','duty_to_act','c338_2022_provider','provide_technical_support','none','general').
et_action_target('c338_2022_norm_0026','provide_technical_support','contracted_technical_support').
et_clause_scope('c338_2022_norm_0026','general').
instance_of('c338_2022_lm_0026','duty_to_act').
instance_of('c338_2022_lm_0026','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0026','c338_2022_norm_0026').
legal_moment_bearer('c338_2022_lm_0026','c338_2022_provider').
legal_moment_action('c338_2022_lm_0026','provide_technical_support').
legal_moment_condition('c338_2022_lm_0026','none').
legal_moment_part_of_agreement('c338_2022_lm_0026','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0026','duty_to_act','c338_2022_provider','provide_technical_support').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0027','Anexo I – item 8.1.1','8.1.1. Será responsabilidade da CONTRATADA disponibilizar, sem ônus adicional, atendimento técnico através da sua Central de Atendimento, cooperando com o BNDES na solução de problemas que afetem a disponibilidade do serviço e na implantação de melhorias ao serviço prestado.').
clause_of('c338_2022_norm_0027','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0027','et_ocs_338_2022',paragraphs([64])).
et_provenance_page('c338_2022_norm_0027','et_ocs_338_2022',pages([26])).
document_unit_parent('c338_2022_norm_0027','c338_2022_et_0064').
action_type('cooperate_in_service_troubleshooting').
action_label('cooperate_in_service_troubleshooting','cooperate in service troubleshooting').
et_legal_relation('c338_2022_norm_0027','duty_to_act','c338_2022_provider','cooperate_in_service_troubleshooting','none','general').
et_action_target('c338_2022_norm_0027','cooperate_in_service_troubleshooting','contracted_technical_support').
et_clause_scope('c338_2022_norm_0027','general').
instance_of('c338_2022_lm_0027','duty_to_act').
instance_of('c338_2022_lm_0027','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0027','c338_2022_norm_0027').
legal_moment_bearer('c338_2022_lm_0027','c338_2022_provider').
legal_moment_action('c338_2022_lm_0027','cooperate_in_service_troubleshooting').
legal_moment_condition('c338_2022_lm_0027','none').
legal_moment_part_of_agreement('c338_2022_lm_0027','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0027','duty_to_act','c338_2022_provider','cooperate_in_service_troubleshooting').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0028','Anexo I – item 8.4','8.4. A CONTRATADA deverá emitir relatório de atendimento técnico contendo a hora de abertura do chamado, a hora do seu fechamento, as causas do problema ocorrido e as ações tomadas para a sua solução, sempre que o BNDES abrir um chamado técnico e demandar o relatório.').
clause_of('c338_2022_norm_0028','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0028','et_ocs_338_2022',paragraphs([68])).
et_provenance_page('c338_2022_norm_0028','et_ocs_338_2022',pages([26,27])).
document_unit_parent('c338_2022_norm_0028','c338_2022_et_0068').
action_type('provide_technical_incident_report').
action_label('provide_technical_incident_report','provide technical incident report').
et_legal_relation('c338_2022_norm_0028','duty_to_act','c338_2022_provider','provide_technical_incident_report','none','general').
et_action_target('c338_2022_norm_0028','provide_technical_incident_report','contract_execution').
et_clause_scope('c338_2022_norm_0028','general').
instance_of('c338_2022_lm_0028','duty_to_act').
instance_of('c338_2022_lm_0028','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0028','c338_2022_norm_0028').
legal_moment_bearer('c338_2022_lm_0028','c338_2022_provider').
legal_moment_action('c338_2022_lm_0028','provide_technical_incident_report').
legal_moment_condition('c338_2022_lm_0028','none').
legal_moment_part_of_agreement('c338_2022_lm_0028','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0028','duty_to_act','c338_2022_provider','provide_technical_incident_report').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0029','Anexo I – item 8.5','8.5. Caso haja necessidade de interrupções programadas no serviço, estas deverão ser solicitadas pela CONTRATADA ao BNDES, com antecedência mínima de 5 (cinco) dias úteis e respeitar as janelas de operação do Sistema Financeiro Nacional e do Banco Central do Brasil.').
clause_of('c338_2022_norm_0029','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0029','et_ocs_338_2022',paragraphs([70])).
et_provenance_page('c338_2022_norm_0029','et_ocs_338_2022',pages([27])).
document_unit_parent('c338_2022_norm_0029','c338_2022_et_0070').
action_type('request_scheduled_service_interruptions').
action_label('request_scheduled_service_interruptions','request scheduled service interruptions').
et_legal_relation('c338_2022_norm_0029','duty_to_act','c338_2022_provider','request_scheduled_service_interruptions','if_scheduled_interruption_needed','general').
et_action_target('c338_2022_norm_0029','request_scheduled_service_interruptions','contracted_vpn_service').
et_clause_scope('c338_2022_norm_0029','general').
instance_of('c338_2022_lm_0029','duty_to_act').
instance_of('c338_2022_lm_0029','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0029','c338_2022_norm_0029').
legal_moment_bearer('c338_2022_lm_0029','c338_2022_provider').
legal_moment_action('c338_2022_lm_0029','request_scheduled_service_interruptions').
legal_moment_condition('c338_2022_lm_0029','if_scheduled_interruption_needed').
legal_moment_part_of_agreement('c338_2022_lm_0029','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0030','Anexo I – item 8.6.3','8.6.3. A mudança nas configurações dos equipamentos e softwares da CONTRATADA, quando solicitado pelo BNDES, que se façam necessárias para o correto funcionamento e monitoração do serviço; e').
clause_of('c338_2022_norm_0030','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0030','et_ocs_338_2022',paragraphs([74])).
et_provenance_page('c338_2022_norm_0030','et_ocs_338_2022',pages([27])).
document_unit_parent('c338_2022_norm_0030','c338_2022_et_0074').
action_type('modify_provider_equipment_and_software_configuration').
action_label('modify_provider_equipment_and_software_configuration','modify provider equipment and software configuration').
et_legal_relation('c338_2022_norm_0030','duty_to_act','c338_2022_provider','modify_provider_equipment_and_software_configuration','upon_customer_request','general').
et_action_target('c338_2022_norm_0030','modify_provider_equipment_and_software_configuration','provider_service_infrastructure').
et_clause_scope('c338_2022_norm_0030','general').
instance_of('c338_2022_lm_0030','duty_to_act').
instance_of('c338_2022_lm_0030','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0030','c338_2022_norm_0030').
legal_moment_bearer('c338_2022_lm_0030','c338_2022_provider').
legal_moment_action('c338_2022_lm_0030','modify_provider_equipment_and_software_configuration').
legal_moment_condition('c338_2022_lm_0030','upon_customer_request').
legal_moment_part_of_agreement('c338_2022_lm_0030','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0031','Anexo I – item 9.3','9.3. Quando convocada, a CONTRATADA deverá apresentar, em até 10 (dez) dias corridos, um Plano de Implantação do Serviço, que deverá contemplar os seguintes requisitos:').
clause_of('c338_2022_norm_0031','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0031','et_ocs_338_2022',paragraphs([80])).
et_provenance_page('c338_2022_norm_0031','et_ocs_338_2022',pages([28])).
document_unit_parent('c338_2022_norm_0031','c338_2022_et_0080').
action_type('submit_service_implementation_plan').
action_label('submit_service_implementation_plan','submit service implementation plan').
et_legal_relation('c338_2022_norm_0031','duty_to_act','c338_2022_provider','submit_service_implementation_plan','when_summoned','general').
et_action_target('c338_2022_norm_0031','submit_service_implementation_plan','contracted_vpn_service').
et_clause_scope('c338_2022_norm_0031','general').
instance_of('c338_2022_lm_0031','duty_to_act').
instance_of('c338_2022_lm_0031','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0031','c338_2022_norm_0031').
legal_moment_bearer('c338_2022_lm_0031','c338_2022_provider').
legal_moment_action('c338_2022_lm_0031','submit_service_implementation_plan').
legal_moment_condition('c338_2022_lm_0031','when_summoned').
legal_moment_part_of_agreement('c338_2022_lm_0031','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0032','Anexo I – item 9.6','9.6. A fase de implantação será iniciada imediatamente após aprovação do Plano de Implantação do Serviço na forma do subitem 9.3 quando a CONTRATADA terá até 20 (vinte) dias corridos para implantar o serviço previsto nestas especificações técnicas.').
clause_of('c338_2022_norm_0032','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0032','et_ocs_338_2022',paragraphs([89])).
et_provenance_page('c338_2022_norm_0032','et_ocs_338_2022',pages([28])).
document_unit_parent('c338_2022_norm_0032','c338_2022_et_0089').
action_type('implement_contracted_service').
action_label('implement_contracted_service','implement contracted service').
et_legal_relation('c338_2022_norm_0032','duty_to_act','c338_2022_provider','implement_contracted_service','after_plan_approval','general').
et_action_target('c338_2022_norm_0032','implement_contracted_service','contracted_vpn_service').
et_clause_scope('c338_2022_norm_0032','general').
instance_of('c338_2022_lm_0032','duty_to_act').
instance_of('c338_2022_lm_0032','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0032','c338_2022_norm_0032').
legal_moment_bearer('c338_2022_lm_0032','c338_2022_provider').
legal_moment_action('c338_2022_lm_0032','implement_contracted_service').
legal_moment_condition('c338_2022_lm_0032','after_plan_approval').
legal_moment_part_of_agreement('c338_2022_lm_0032','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0033','Anexo I – item 17.1.3','17.1.3. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 10.5);').
clause_of('c338_2022_norm_0033','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0033','et_ocs_338_2022',paragraphs([163])).
et_provenance_page('c338_2022_norm_0033','et_ocs_338_2022',pages([38])).
document_unit_parent('c338_2022_norm_0033','c338_2022_et_0163').
action_type('attend_in_person_contract_meetings').
action_label('attend_in_person_contract_meetings','attend in person contract meetings').
et_legal_relation('c338_2022_norm_0033','duty_to_act','c338_2022_provider','attend_in_person_contract_meetings','when_requested_by_contract_manager','general').
et_action_target('c338_2022_norm_0033','attend_in_person_contract_meetings','customer_facilities').
et_clause_scope('c338_2022_norm_0033','general').
instance_of('c338_2022_lm_0033','duty_to_act').
instance_of('c338_2022_lm_0033','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0033','c338_2022_norm_0033').
legal_moment_bearer('c338_2022_lm_0033','c338_2022_provider').
legal_moment_action('c338_2022_lm_0033','attend_in_person_contract_meetings').
legal_moment_condition('c338_2022_lm_0033','when_requested_by_contract_manager').
legal_moment_part_of_agreement('c338_2022_lm_0033','contrato_ocs_338_2022').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0034','Anexo I – item 17.1.5','17.1.5. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do Contrato, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c338_2022_norm_0034','contrato_ocs_338_2022').
et_provenance('c338_2022_norm_0034','et_ocs_338_2022',paragraphs([165])).
et_provenance_page('c338_2022_norm_0034','et_ocs_338_2022',pages([38,39])).
document_unit_parent('c338_2022_norm_0034','c338_2022_et_0165').
et_legal_relation('c338_2022_norm_0034','duty_to_act','c338_2022_provider','maintain_confidentiality','none','general').
et_action_target('c338_2022_norm_0034','maintain_confidentiality','customer_confidential_information').
et_clause_scope('c338_2022_norm_0034','general').
instance_of('c338_2022_lm_0034','duty_to_act').
instance_of('c338_2022_lm_0034','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0034','c338_2022_norm_0034').
legal_moment_bearer('c338_2022_lm_0034','c338_2022_provider').
legal_moment_action('c338_2022_lm_0034','maintain_confidentiality').
legal_moment_condition('c338_2022_lm_0034','none').
legal_moment_part_of_agreement('c338_2022_lm_0034','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0034','duty_to_act','c338_2022_provider','maintain_confidentiality').
contract_annex('contrato_ocs_338_2022',1,'Termo de Referência / Especificações Técnicas',pages(20,40),'onboarded').
annex_document_status('contrato_ocs_338_2022',1,'executed_contract_annex').
contract_annex('contrato_ocs_338_2022',2,'Proposta',pages(41,42),'supplementary_onboarding').
annex_document_status('contrato_ocs_338_2022',2,'executed_contract_annex').
annex_source_unit('doc_ocs_338_2022',2,'pagina_41',[41],'DocuSign Envelope ID: 23968B1A-82F5-4523-B15B-CC537EF73E1E PREGÃO ELETRÔNICO Nº 41/2022 – BNDES LICITANTE: RTM – Rede de Telecomunicações para o Mercado Ltda CNPJ: 03.341.541/0001-71 ENDEREÇO: Rua Líbero Badaró, nº 377, 11º e 26º andares, São Paulo/SP CEP 01009-000 TELEFONE: (11) 2102-7860 E-MAIL: comercial@rtm.net.br REPRESENTANTE LEGAL: ADRIANE DOS SANTOS REGO NACIONALIDADE: Brasileiro (a) ESTADO CIVIL: Solteira PROFISSÃO: Administradora FUNÇÃO NA SOCIEDADE: Diretora de Negócios RG: 05.935.277-3 IFP/RJ CPF: 757.526.977-00 REPRESENTANTE LEGAL: MARCELO HENRIQUES DE CASTRO NACIONALIDADE: Brasileiro (a) ESTADO CIVIL: Casado PROFISSÃO: Economista FUNÇÃO NA SOCIEDADE: Diretor Corporativo RG: 06.280.423-2 Detran/RJ CPF: 871.254.477-91 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃOSOCIAL: RTM – Rede de Telecomunicações para o Mercado Ltda. CNPJ: 03.341.541/0001-71 ENDEREÇO: Rua Líbero Badaró, nº 377, 11º e 26º andares, São Paulo/SP CEP 01009-000 RAZÃO SOCIAL: RTM – Rede de Telecomunicações para o Mercado Ltda. CNPJ: 03.341.541.0002-52 ENDEREÇO: Av. República do Chile, nº 230, 7º andar, Centro, Rio de Janeiro/RJ, CEP 20031-170 DESCRIÇÃO DO OBJETO OFERTADO: Contratação do serviço de acesso ao Sistema de Informações do Banco Central – SISBACEN, através de uma conexão segura e privada – VPN, utilizando o protocolo IPSEC, incluindo o serviço de ativação a partir das dependências do BNDES.').
annex_source_unit('doc_ocs_338_2022',2,'pagina_42',[42],'DocuSign Envelope ID: 23968B1A-82F5-4523-B15B-CC537EF73E1E Planilha de Formação de Preços Planilha de Formação de Preços Descrição Quantidade Valor Unitário Valor Total 1. Serviço de Implantação dos acessos ao Sistema de Informações do Banco Central – 1 R$ 0,00 R$ 0,00 SISBACEN 2. Serviço mensal de acesso ao Sistema de 60 R$ 2.130,00 R$ 127.800,00 Informações do Banco Central – SISBACEN Valor Total R$ 127.800,00 Valor Global por Extenso: Cento e vinte e sete mil e oitocentos reais O Licitante RTM – Rede de Telecomunicações para o Mercado Ltda. declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 127.800,00 (Cento e vinte e sete mil e oitocentos reais), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante RTM – Rede de Telecomunicações para o Mercado Ltda. informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro, 05 de dezembro de 2022. ______________________________ ADRIANE DOS SANTOS REGO ______________________________ MARCELO HENRIQUES DE CASTRO').
contract_annex('contrato_ocs_338_2022',3,'Matriz de Riscos',pages(43,44),'supplementary_onboarding').
annex_document_status('contrato_ocs_338_2022',3,'executed_contract_annex').
annex_source_unit('doc_ocs_338_2022',3,'pagina_43',[43],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Medidas Alocação Descrição Consequência Risco Mitigadoras do Risco Diligência da Atraso na execução do Período sem o Contratada na objeto contratual por culpa serviços e aplicação Contratada execução da Contratada. de penalidades. contratual. Fatos retardadores ou impeditivos da execução do Período sem o Planejamento Contrato próprios do risco Contratada serviço. empresarial. ordinário da atividade empresarial ou da execução. Cumprimento pelo BNDES das Atraso na execução do Período sem o atividades objeto contratual por culpa BNDES Risco Atinente Ao serviço. necessárias a do BNDES Tempo da regular execução Execução contratual. Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso Aumento do custo fortuito ou de força maior, do produto e/ou do Revisão de preço. BNDES bem como o retardamento serviço. determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Alteração de enquadramento tributário, em razão do Risco da resultado ou de mudança da Aumento ou Planejamento Atividade atividade empresarial, bem diminuição do lucro Contratada tributário. Empresarial como por erro da Contratada da Contratada. na avaliação da hipótese de incidência tributária. 43').
annex_source_unit('doc_ocs_338_2022',3,'pagina_44',[44],'Classificação: Controlado até a data da aprovação da contratação - Lei nº 13.303/2016 Restrição de Acesso: Empresas do Sistema BNDES Instrumentos Aumento do custo financeiros de Variação da taxa de câmbio do produto e/ou do Contratada proteção cambial serviço. (hedge). Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em Aumento do custo Reajuste anual de geral e para a execução do do produto e/ou do BNDES preço. objeto em particular, tais serviço. como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na linha anterior, quando Aumento do custo Planejamento superior ao índice de do produto e/ou do Contratado empresarial. reajuste previsto na Cláusula serviço. de Equilíbrio Econômico- Financeiro do Contrato. Ressarcimento, Geração de custos pela Contratada, Responsabilização do trabalhistas e/ou ou retenção de BNDES por verbas previdenciários para pagamento e Riscos trabalhistas e previdenciárias o BNDES, além de compensação com Trabalhista e dos profissionais da eventuais Contratada valores a esta Previdenciário Contratada alocados na honorários devidos, da execução do objeto advocatícios, multas quantia contratual. e verbas despendida pelo sucumbenciais. BNDES. Ressarcimento, Responsabilização do pela Contratada, BNDES por recolhimento ou retenção de indevido em valor menor ou pagamento e Risco Tributário e Débito ou crédito maior que o necessário, ou compensação com Fiscal (não tributário ou fiscal Contratada ainda de ausência de valores a esta tributário). (não tributário). recolhimento, quando devidos, da devido, sem que haja culpa quantia do BNDES. despendida pelo BNDES. 44').
contract_annex('contrato_ocs_338_2022',4,'Termo de Confidencialidade para Representante Legal',pages(45,48),'supplementary_onboarding').
annex_document_status('contrato_ocs_338_2022',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_338_2022',4,'pagina_45',[45],'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 ANEXO IV - MINUTA DE TERMO DE CONFIDENCIALIDADE RTM - REDE DE TELECOMUNICACOES PARA O MERCADO LTDA, CNPJ n° 03.341.541/0001-71, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 338/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas;').
annex_source_unit('doc_ocs_338_2022',4,'pagina_46',[46],'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural, independentemente do objeto do contrato envolver ou não o processamento de tais dados nos termos da Lei Geral de Proteção de Dados; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 338/2022. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 338/2022, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 338/2022, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de').
annex_source_unit('doc_ocs_338_2022',4,'pagina_47',[47],'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 338/2022, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das').
annex_source_unit('doc_ocs_338_2022',4,'pagina_48',[48],'Classificação: Documento Controlado (conforme OS PRESI Nº 01/2015- BNDES) Prazo da Restrição: até a data da disponibilização do Aviso de Licitação para publicação Restrição de Acesso: Empresas do Sistema BNDES – Uso no Âmbito Interno Unidade Gestora: AJ1/JULIC/GLIC3 cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 338/2022. De Acordo, Representante Legal do Contratado: ______________________________').
annex_source_unit('doc_ocs_338_2022',4,'clausula_primeira',[45],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 338/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
contract_clause('contrato_ocs_338_2022','c338_2022_norm_0035','clausula_primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 338/2022, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c338_2022_norm_0035','contrato_ocs_338_2022').
annex_provenance('c338_2022_norm_0035','doc_ocs_338_2022',4,'clausula_primeira',[45]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c338_2022_norm_0035','duty_to_act','c338_2022_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c338_2022_norm_0035','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
instance_of('c338_2022_lm_0035','duty_to_act').
instance_of('c338_2022_lm_0035','hsp_burden_or_lack').
legal_moment_source('c338_2022_lm_0035','c338_2022_norm_0035').
legal_moment_bearer('c338_2022_lm_0035','c338_2022_provider').
legal_moment_action('c338_2022_lm_0035','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c338_2022_lm_0035','none').
legal_moment_part_of_agreement('c338_2022_lm_0035','contrato_ocs_338_2022').
legal_relation_instance('c338_2022_norm_0035','duty_to_act','c338_2022_provider','maintain_confidentiality_of_private_bndes_system_information').
annex_documentary_assertion('contrato_ocs_338_2022',4,'clausula_primeira','c338_2022_provider','acknowledges_contact_with_bndes_system_private_information').
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_43_105','Risco Atinente Ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem o serviços e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('c338_2022_risk_43_105','doc_ocs_338_2022',43,105).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_43_106','Risco Atinente Ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem o serviço.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c338_2022_risk_43_106','doc_ocs_338_2022',43,106).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_43_107','Risco Atinente Ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem o serviço.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('c338_2022_risk_43_107','doc_ocs_338_2022',43,107).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_43_112','Risco Atinente Ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('c338_2022_risk_43_112','doc_ocs_338_2022',43,112).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_43_113','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('c338_2022_risk_43_113','doc_ocs_338_2022',43,113).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_44_101','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('c338_2022_risk_44_101','doc_ocs_338_2022',44,101).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_44_102','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('c338_2022_risk_44_102','doc_ocs_338_2022',44,102).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_44_103','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('c338_2022_risk_44_103','doc_ocs_338_2022',44,103).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_44_104','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c338_2022_risk_44_104','doc_ocs_338_2022',44,104).
contract_risk_allocation('contrato_ocs_338_2022','c338_2022_risk_44_109','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c338_2022_risk_44_109','doc_ocs_338_2022',44,109).
