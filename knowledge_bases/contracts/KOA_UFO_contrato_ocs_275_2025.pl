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

% ===== ABox documental: fonte exclusiva, o PDF deste contrato =====
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_275_2025','Contrato_OCS_275_2025.pdf','17c6cee3089106053dacc243b83684909667513f7d03323f9a894af9bbf5f7f0',51).
fkm_document_for_contract('doc_ocs_275_2025','contrato_ocs_275_2025').
source_page('doc_ocs_275_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 275/2025 CONTRATO SAP Nº 4400006546 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020., inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19, e filial no Município de Itajaí, Estado de Santa Catarina, na Rodovia Antonio Heil, 6250, Km 6, Galpão C, Módulo 38, Bairro Itaipava, CEP 88.318-112., inscrita no CNPJ/MF 07.268.152/0004-61, denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2025 - BNDES, autorizado em 26/06/2025, por intermédio da IP ATI/DESET nº 13/2025, de 05/06/2025, conforme previsão orçamentária sob rubrica n° 3101700020, código SAP nº 3010501, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto as subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. 1 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato. Parágrafo Segundo Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual. Parágrafo Terceiro A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO Parágrafo Quarto Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.700.835,96 (dois milhões, setecentos mil, oitocentos e trinta e cinco reais e noventa e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcelas anuais, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. 3 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. 4 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado. Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes 5 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento). Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/07/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; 6 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. Parágrafo Quinto Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este: 7 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior. Parágrafo Sexto Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 135.041,80 (cento e trinta e cinco mil, quarenta e um reais e setenta e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; 8 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. 9 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; 10 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; 11 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. 12 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob 13 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, caso solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; 14 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da 15 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). 16 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Igor de Souza Pontes, da mesma gerência, que também exerce a função de fiscal técnico do Contrato, responsável pelo acompanhamento mensal dos chamados e emissão do relatório mensal do Contrato; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e VIII. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão 17 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. 18 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). 19 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de 20 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; e XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: 21 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA Testemunhas: __________________________________ __________________________________ 22 Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
source_page('doc_ocs_275_2025',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA DO PREGÃO ELETRÔNICO Nº 018/2025 - BNDES 1. OBJETO 1.1. Contratação de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir, para atender às necessidades do BNDES, pelo período de 24 (vinte e quatro) meses, prorrogáveis até o limite de 60 (sessenta) meses, contados a partir da assinatura do CONTRATO. 1.2. Para cada tipo de subscrição, serão licenciadas anualmente até a quantidade máxima de subscrições, garantindo o quantitativo mínimo abaixo: Item Código Tipo de Tipo de Resilient Qtd Qtd Subscrição Suporte Storage Máxima Mínima 1.2.1. RH00021 Virtual Datacenter Premium Sim 7 10 1.2.2. RH00022 Virtual Datacenter Standard Sim 2 5 1.2.3. RH00006 Virtual Datacenter Premium Não 5 17 1.2.4. RH00007 Virtual Datacenter Standard Não 3 4 Virtual Datacenter 1.2.5. RH00767 Premium Não 3 6 for SAP Solutions Virtual Datacenter 1.2.6. RH00768 Standard Não 3 5 for SAP Solutions Physical/Virtual 1.2.7. RH00008 Premium Não 14 20 Nodes Physical/Virtual 1.2.8. RH00009 Standard Não 9 17 Nodes ATI/DESET 23 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2. DESCRIÇÃO DO OBJETO 2.1. Subscrições 2.1.1. As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights. 2.1.2. O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS. 2.1.3. As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que: 2.1.3.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento. 2.1.4. As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que: 2.1.4.1. No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; 2.1.4.2. No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e 2.1.4.3. As subscrições devem ser elegíveis para o uso em Nuvem. 2.1.5. As subscrições de serviço de atualização e suporte do tipo Virtual Datacenter for SAP Solutions devem permitir a execução e licenciamento de servidores virtuais utilizando RHEL versão 8 ou superior, com aplicações SAP, incluindo SAP Netweaver, SAP S/4 HANA e a base SAP HANA. 2.1.5.1. As subscrições devem possuir o add-on smart management, conforme item 2.1.1. 2.1.5.2. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número ATI/DESET 24 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento. 2.1.6. As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 2.3 e Seção 4. 2.1.7. As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores com acesso concorrente a armazenamento compartilhado. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability. 2.1.8. As subscrições com High Availability devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos High Availability. 2.1.9. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento. 2.1.10.Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada. 2.1.11.A validade das subscrições a serem entregues deve iniciar imediatamente após o término da validade das subscrições que o BNDES possui, conforme a tabela abaixo: Item Código Tipo de Tipo de Resilient Término da Subscrição Suporte Storage validade (End Date) 1.2.1 RH00021 Virtual Datacenter Premium Sim 2025-07-28 03:59:59 UTC 1.2.2 RH00022 Virtual Datacenter Standard Sim 2025-07-28 03:59:59 UTC 1.2.3 RH00006 Virtual Datacenter Premium Não 2025-07-28 03:59:59 UTC 1.2.4 RH00007 Virtual Datacenter Standard Não 2025-07-28 03:59:59 UTC ATI/DESET 25 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1.2.5 RH00767 Virtual Datacenter Premium Não 2025-07-16 03:59:59 for SAP Solutions UTC 1.2.6 RH00768 Virtual Datacenter Standard Não 2025-07-16 03:59:59 for SAP Solutions UTC 1.2.7 RH00008 Physical/Virtual Premium Não 2025-07-28 03:59:59 Nodes UTC 1.2.8 RH00009 Physical/Virtual Standard Não 2025-07-28 03:59:59 Nodes UTC 2.2. Datacenter Alternativo 2.2.1. Para promover a continuidade dos serviços de TI, o BNDES possui um data center alternativo. No data center alternativo, os servidores físicos estão disponíveis para uso por soluções de alta disponibilidade, contingência e teste de simulação de contingência. 2.2.2. No uso por soluções de alta disponibilidade, as máquinas virtuais permanecem ativas, como integrantes de um nó da solução, e são licenciadas da mesma forma que as demais que estão no data center principal. 2.2.3. Nos casos de contingência ou teste de simulação de contingência, ocorre a indisponibilidade dos recursos de TI do data center principal, momento em que os serviços que normalmente executam no datacenter principal podem ser ativados no data center alternativo. 2.2.4. Os servidores físicos que utilizam o RHEL podem ser desativados no data center principal e ativados em outro hardware no data center alternativo, assim como as máquinas virtuais podem ser migradas para processamento em servidores hospedeiros (hosts) localizados no data center alternativo. 2.2.5. Anualmente são realizados testes de ativação dos servidores físicos e virtuais no datacenter alternativo para simulação de contingência. 2.2.6. As subscrições adquiridas para os servidores físicos e para os servidores hospedeiros de máquinas virtuais devem permitir o licenciamento do processamento, em situação de contingência e execução de testes, em outro hardware localizado no data center alternativo, sem custo adicional. 2.2.7. O quantitativo de subscrições contratadas já inclui subscrições necessárias para a processamento de máquinas virtuais que permanecem ativas no data center alternativo, como parte de soluções de alta disponibilidade. ATI/DESET 26 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.3. Serviço de Suporte Técnico e Atualização 2.3.1. A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto. 2.3.2. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium. 2.3.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard. 2.3.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares. 2.3.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software: 2.3.5.1. Resolução de incidentes e problemas; 2.3.5.2. Resolução de problemas de desempenho; 2.3.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional. 2.3.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades; 2.3.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante; 2.3.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); 2.3.6. O atendimento deverá ser prestado em idioma português do Brasil ou inglês. 2.3.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. 2.3.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software. ATI/DESET 27 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.3.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação. 3. VIGÊNCIA, PRAZOS E CONDIÇÕES DE ENTREGA 3.1. A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 16/07/2025, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses. 3.2. O BNDES informará à contratada anualmente a quantidade de subscrições, de cada tipo, necessárias para ativação, respeitando os quantitativos mínimos e máximos, 3.3. As subscrições devem ser ativadas de modo que não ocorra a descontinuidade ou sobreposição em relação àquelas fornecidas no ano anterior. 3.4. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES. 3.5. Após a comprovação da ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições em até 5 (cinco) dias úteis. 3.6. Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES. 3.7. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo. 3.8. Esta comprovação deverá ser emitida anualmente, dentro do período de vigência do serviço de atualização e suporte do sistema operacional RHEL. 4. ACORDO DE NÍVEL DE SERVIÇO 4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: ATI/DESET 28 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa. 4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas ATI/DESET 29 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.3. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias 4.4. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados. 4.5. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte. Neste regime, 1 dia equivale a 9 horas, correndo apenas dentro do intervalo de horário definido. 4.6. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados. 4.6.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico. 4.6.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES. 5. CONDIÇÕES DE PAGAMENTO 5.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo: 5.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES; 5.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES. ATI/DESET 30 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA. 5.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA. 6. AJUSTES DE PAGAMENTO 6.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: 6.1.1. Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 0,5% sobre o valor da fatura anual correspondente; 6.1.2. Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,05% sobre o valor anual correspondente; 6.1.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1 6.1.4. Caso os ajustes no valor anual ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7. 6.2. Os ajustes calculados no item 6.1 serão aplicados sobre o valor da fatura anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. 6.3. Após o pagamento correspondente ao último período de 1 ano, na ausência de pagamento posterior, a CONTRATADA estará sujeita a penalidade descrita no item 7.1.3, sem prejuízo para a aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 6.1. ATI/DESET 31 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7. PENALIDADES 7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 7.1.1. Advertência; 7.1.2. Multa de até 0,2% (dois décimos por cento) por dia corrido de atraso no fornecimento das subscrições para o primeiro ano de contrato e por dia de descontinuidade no fornecimento de subscrições para os anos subsequentes de contrato; 7.1.3. Multa no valor do ajuste de pagamento, conforme o cálculo do item 6.1, para o caso de descumprimento dos níveis de serviço referente ao último ano contratual, na ausência de pagamento posterior, conforme o item 6.3; 7.1.4. Multa de 0,1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1, por hora de atraso até o limite de 30% do valor global do contrato; 7.1.5. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e 7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida. 7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa, observado o disposto no Regulamento de Licitações e Contratos do BNDES. 7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato. 7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 8. REAJUSTE 8.1. O Contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. ATI/DESET 32 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO 9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais. Item Código Tipo de Tipo de Resilient Qtd Valor Valor Anual Subscrição Suporte Storage Unitário Máxima Anual Virtual 1.2.1 RH00021 Premium Sim 10 (A0) (A = 10 x A0) Datacenter Virtual 1.2.2 RH00022 Standard Sim 5 (B0) (B = 5 x B0) Datacenter Virtual 1.2.3 RH00006 Premium Não 17 (C0) (C = 17 x C0) Datacenter Virtual 1.2.4 RH00007 Standard Não 4 (D0) (D = 4 x D0) Datacenter Virtual 1.2.5 RH00767 Datacenter for Premium Não 6 (E0) (E = 6 x E0) SAP Solutions Virtual 1.2.6 RH00768 Datacenter for Standard Não 5 (F0) (F = 5 x F0) SAP Solutions Physical/ 1.2.7 RH00008 Premium Não 20 (G0) (G = 20 x G0) Virtual Nodes Physical/ 1.2.8 RH00009 Standard Não 17 (H0) (H = 17 x H0) Virtual Nodes Total Anual (T = A+B+C+D+E+F+G+H) Valor Global (T * 2) ATI/DESET 33 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE, ou do fabricante, de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 9.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 9.5. A Proposta de Preço deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos. 10. VALOR ESTIMADO DA LICITAÇÃO 10.1. O valor global máximo estimado para a contratação é de até R$ 4.120.469,52 (quatro milhões, cento e vinte mil, quatrocentos e sessenta e nove reais e cinquenta e dois centavos), conforme tabela a seguir. ATI/DESET 34 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',35,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Valor Quantidade Valor Total Código Meses Unitário Máxima Anual(R$) Anual (R$) Virtual Datacenter RH00021 Premium R$ 39.420,50 10 R$ 394.205,00 RS Virtual Datacenter RH00022 R$ 28.965,00 5 R$ 144.825,00 Standard RS Virtual Datacenter RH00006 R$ 31.405,47 17 R$ 533.892,99 Premium Virtual Datacenter RH00007 R$ 23.645,49 4 R$ 94.581,96 Standard Virtual Datacenter RH00767 for SAP Solutions R$ 55.198,50 6 R$ 331.191,00 Premium RH00768 Virtual Datacenter for SAP Solutions R$ 45.917,52 5 R$ 229.587,60 Standard Physical/ Virtual RH00008 R$ 10.180,80 20 R$ 203.616,00 Nodes Premium Physical/ Virtual RH00009 R$ 7.549,13 17 R$ 128.335,21 Nodes Standard Total anual R$ 2.060.234,76 Valor Global R$ 4.120.469,52 11. GARANTIA CONTRATUAL 11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente ATI/DESET 35 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. ATI/DESET 36 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 37').
source_page('doc_ocs_275_2025',38,'Telefone e WhatsApp: (41) 2118-7021 \\. 11-io.4T.4 @vsdata.com.br / governo@vsdata.com.br li MATRIZ - Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 9 PROPOSTA COMERCIAL AO PREGÃO ELETRÔNICO N º 018/2025 - BNDES Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES EDITAL DE PREGÃO ELETRÔNICO Nº 018/2025 - BNDES DESCRIÇÃO DO OBJETO OFERTADO: Contratação de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme as especificações do edital e seus anexos. UNIDADE DE FATURAMENTO (FILIAL) NOME DA EMPRESA DO LICITANTE: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ DA EMPRESA DO LICITANTE: 07.268.152/0004-61 ENDEREÇO: ROO. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVA CIDADE/ ESTADO: ITAJAÍ/SC CEP: 88.318-112 CONTATO: SETOR DE LICITAÇÕES TELEFONE: 41 2118-7021 E- MAIL: ~oyerno@ysdata com br @ysdata com br @ysdata com br RESPONSÁVEL PELA ASSINATURA DO CONTRATO/ PREPOSTO: Nome: CARLOS EDUARDO VIANNA SANTOS Cargo: DIRETOR Documento de Identidade: no órgão Expedidor: PROPOSTA COMERCIAL DETALHADA O Licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 2.700.835,96 (dois milhões, setecentos mil, oitocentos e trinta e cinco reais e noventa e seis centavos), observados os valores unitários cotados na tabela a seguir: Tipo de Tipo de Resilient Item Código Qtd Máxima Valor Unitário Anual Valor Anual Subscrição Suporte Storage Virtual 1.2.1 RH00021 Premium Sim 10 R$ 24.758,60 R$ 247.586,00 Datacenter Virtual 1.2.2 RH00022 Standard Sim 5 R$ 18.408,00 R$ 92.040,00 Datacenter Virtual 1.2.3 RH00006 Premium Não 17 R$ 22.116,89 R$ 375.987,13 Datacenter Virtual 1.2.4 RH00007 Standard Não 4 R$ 15.766,29 R$ 63.065,16 Datacenter A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-fi nanceiro do contrato no caso de majoração da carga tributária efetiva suportada por ela em decorrência do impacto da instituição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Servi s ela l ei Com !ementar 214/2025').
source_page('doc_ocs_275_2025',39,'Telefone e WhatsApp: (41) 2118-7021 \\. 11-io.4T.4 @vsdata.com.br / governo@vsdata.com.br li MATRIZ - Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 9 Virtual 1.2.5 RH00767 Datacenter for Premium Não 6 R$ 34.536,79 R$ 207.220,74 SAP Solutions Virtual 1.2.6 RH00768 Datacenter for Standard Não 5 R$ 28.440,90 R$ 142.204,50 SAP Solutions Physical/ Virtual 1.2.7 RH00008 Premium Não 20 R$ 6.981, 11 R$ 139.622,20 Nades Physical/ Virtual 1.2.8 RH00009 Standard Não 17 R$ 4.864,25 R$ 82.692,25 Nades Total Anual: R$ 1.350.4 17,98 Total Global: R$ 2.700.835,96 Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME n°01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Declara que está autorizada pe lo fa bricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais j unto ao fabricante. Por fim, o Licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. CONTAS BANCÁRIAS: VSDATA FILIAL SC BANCO CNPJ AG ÊNCIA C/C ITAÚ 07.268.152/0004-61 548 78012-1 BANCO DO BRASIL 07.268.152/0004-61 3406-1 5832-7 CAIXA 07.268.152/0004-61 4267 405224-0 ltajaí/SC, 17 de julho de 2025. LETICYA HILARIO RADDI Assinadodeformadigital porlETICYA HILARIO RADDI MI M IRA ■ 0ac1os, 2025.01.1 115:58:45 -03•00· VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira Rc t 1 1 • • · · · - 1 CPF Diretora de Alianças e Operações Procuradora A VS DATA COMÉRCIO & DISTRIBU IÇÃO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-fi nanceiro do contrato no caso de majoração da carga tributária efetiva suportada por ela em decorrência do impacto da instituição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Servi s ela Lei Com !ementar 214/2025').
source_page('doc_ocs_275_2025',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Níveis mínimos de serviços contratual por culpa da serviços de suporte e orientação estabelecidos e previsão de Contratada. técnica e aplicação de ajustes de pagamento e penalidades. penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. 03. O pagamento só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. ATI/DESET 40 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Variação da inflação. Aumento do custo do produto 01. Planejamento orçamentário. e/ou do serviço. Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada, ou outra técnica. serviço. condição da Contratada que I. Contratação do serviço impossibilite o seu remanescente. relacionamento com a fabricante. ATI/DESET 41 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Alterações no modelo de Possível alteração no número 01. Negociação com fabricante comercialização e prestação do de chamados que podem ser para se adequar ao novo serviço pela fabricante. abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação necessário, ou ainda de com valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET 42 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
source_page('doc_ocs_275_2025',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 275/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 43').
source_page('doc_ocs_275_2025',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 275/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 275/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 275/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 44').
source_page('doc_ocs_275_2025',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 275/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 45').
source_page('doc_ocs_275_2025',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 275/2025. DE ACORDO, RESPONSÁVEL 46').
source_page('doc_ocs_275_2025',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 275/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 47').
source_page('doc_ocs_275_2025',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 275/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 275/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 275/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso 48').
source_page('doc_ocs_275_2025',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 275/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 49').
source_page('doc_ocs_275_2025',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 275/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 50').
source_page('doc_ocs_275_2025',51,'Lista de Assinaturas Sistema SMD / Trâmite: 181939').
instance_of('contrato_ocs_275_2025','legal_service_agreement').
instance_of('c275_2025_provider','agent').
instance_of('c275_2025_customer','agent').
contract('contrato_ocs_275_2025').
plays_role('c275_2025_provider','hired_service_provider_role','contrato_ocs_275_2025').
plays_role('c275_2025_customer','service_customer_role','contrato_ocs_275_2025').
contract_metadata('contrato_ocs_275_2025','numero_ocs','275/2025').
contract_metadata_source('contrato_ocs_275_2025','numero_ocs','doc_ocs_275_2025',1).
contract_metadata('contrato_ocs_275_2025','numero_sap','4400006546').
contract_metadata_source('contrato_ocs_275_2025','numero_sap','doc_ocs_275_2025',1).
contract_metadata('contrato_ocs_275_2025','contratado','VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA.').
contract_metadata_source('contrato_ocs_275_2025','contratado','doc_ocs_275_2025',1).
contract_metadata('contrato_ocs_275_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_275_2025','contratante','doc_ocs_275_2025',1).
et_document('et_ocs_275_2025','Contrato_OCS_275_2025.pdf','17c6cee3089106053dacc243b83684909667513f7d03323f9a894af9bbf5f7f0').
et_document_for_contract('et_ocs_275_2025','contrato_ocs_275_2025').
et_document_pdf_pages('et_ocs_275_2025',[23,24,25,26,27,28,29,30,31,32,33,34,35,36]).
contract_source_unit('doc_ocs_275_2025',1,'preamble','CONTRATO OCS Nº 275/2025 CONTRATO SAP Nº 4400006546').
contract_source_location('doc_ocs_275_2025',1,[1]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0001','preamble','CONTRATO OCS Nº 275/2025 CONTRATO SAP Nº 4400006546').
clause_of('c275_2025_main_0001','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0001','doc_ocs_275_2025',paragraphs([1])).
contract_provenance_page('c275_2025_main_0001','doc_ocs_275_2025',pages([1])).
contract_source_unit('doc_ocs_275_2025',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_275_2025',2,[1]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, NA FORMA ABAIXO:').
clause_of('c275_2025_main_0002','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0002','doc_ocs_275_2025',paragraphs([2])).
contract_provenance_page('c275_2025_main_0002','doc_ocs_275_2025',pages([1])).
contract_source_unit('doc_ocs_275_2025',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020., inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19, e filial no Município de Itajaí, Estado de Santa Catarina, na Rodovia Antonio Heil, 6250, Km 6, Galpão C, Módulo 38, Bairro Itaipava, CEP 88.318-112., inscrita no CNPJ/MF 07.268.152/0004-61, denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2025 - BNDES, autorizado em 26/06/2025, por intermédio da IP ATI/DESET nº 13/2025, de 05/06/2025, conforme previsão orçamentária sob rubrica n° 3101700020, código SAP nº 3010501, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_275_2025',3,[1]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, com sede na Avenida Silva Jardim, 2600, conjunto 204, condomínio New Zealand Empresarial, bairro Água Verde, Curitiba, Paraná, CEP 80.240-020., inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 07.268.152/0001-19, e filial no Município de Itajaí, Estado de Santa Catarina, na Rodovia Antonio Heil, 6250, Km 6, Galpão C, Módulo 38, Bairro Itaipava, CEP 88.318-112., inscrita no CNPJ/MF 07.268.152/0004-61, denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2025 - BNDES, autorizado em 26/06/2025, por intermédio da IP ATI/DESET nº 13/2025, de 05/06/2025, conforme previsão orçamentária sob rubrica n° 3101700020, código SAP nº 3010501, centro de custo nº BN00004000 – CCTI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c275_2025_main_0003','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0003','doc_ocs_275_2025',paragraphs([3])).
contract_provenance_page('c275_2025_main_0003','doc_ocs_275_2025',pages([1])).
contract_source_unit('doc_ocs_275_2025',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto as subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_275_2025',4,[1]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto as subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c275_2025_main_0004','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0004','doc_ocs_275_2025',paragraphs([4])).
contract_provenance_page('c275_2025_main_0004','doc_ocs_275_2025',pages([1])).
contract_source_unit('doc_ocs_275_2025',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',5,[1]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 24 (vinte e quatro) meses, a contar da data de sua assinatura, podendo ser prorrogado, mediante aditivo, por períodos sucessivos, até o limite total de 60 (sessenta) meses. Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0005','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0005','doc_ocs_275_2025',paragraphs([5])).
contract_provenance_page('c275_2025_main_0005','doc_ocs_275_2025',pages([1])).
contract_source_unit('doc_ocs_275_2025',6,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
contract_source_location('doc_ocs_275_2025',6,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0006','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Primeiro','O CONTRATADO deverá, no prazo de até 5 (cinco) dias úteis, contados da notificação do Gestor do Contrato, apresentar, por intermédio do seu Representante Legal, sua manifestação sobre a prorrogação do Contrato.').
clause_of('c275_2025_main_0006','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0006','doc_ocs_275_2025',paragraphs([6])).
contract_provenance_page('c275_2025_main_0006','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',7,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
contract_source_location('doc_ocs_275_2025',7,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0007','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Segundo','Independente da notificação do parágrafo anterior, o CONTRATADO deverá comunicar ao Gestor seu interesse quanto à prorrogação do contrato até 90 (noventa) dias antes do término de cada período de vigência contratual.').
clause_of('c275_2025_main_0007','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0007','doc_ocs_275_2025',paragraphs([7])).
contract_provenance_page('c275_2025_main_0007','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',8,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
contract_source_location('doc_ocs_275_2025',8,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0008','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Terceiro','A formalização da prorrogação será efetuada por meio de aditivo epistolar, dispensando- se a assinatura do CONTRATADO').
clause_of('c275_2025_main_0008','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0008','doc_ocs_275_2025',paragraphs([8])).
contract_provenance_page('c275_2025_main_0008','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',9,'CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
contract_source_location('doc_ocs_275_2025',9,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0009','CLÁUSULA SEGUNDA – VIGÊNCIA / Parágrafo Quarto','Caso o CONTRATADO se recuse a celebrar aditivo contratual de prorrogação, tendo antes manifestado sua intenção de prorrogar o Contrato ou deixado de manifestar seu propósito de não prorrogar, nos termos do Parágrafo Primeiro desta Cláusula, ficará sujeito às penalidades previstas na Cláusula de Penalidades deste Contrato.').
clause_of('c275_2025_main_0009','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0009','doc_ocs_275_2025',paragraphs([9])).
contract_provenance_page('c275_2025_main_0009','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',10,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_275_2025',10,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0010','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c275_2025_main_0010','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0010','doc_ocs_275_2025',paragraphs([10])).
contract_provenance_page('c275_2025_main_0010','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',11,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_275_2025',11,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0011','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c275_2025_main_0011','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0011','doc_ocs_275_2025',paragraphs([11])).
contract_provenance_page('c275_2025_main_0011','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',12,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_275_2025',12,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0012','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c275_2025_main_0012','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0012','doc_ocs_275_2025',paragraphs([12])).
contract_provenance_page('c275_2025_main_0012','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',13,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_275_2025',13,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0013','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c275_2025_main_0013','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0013','doc_ocs_275_2025',paragraphs([13])).
contract_provenance_page('c275_2025_main_0013','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',14,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',14,[2]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0014','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0014','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0014','doc_ocs_275_2025',paragraphs([14])).
contract_provenance_page('c275_2025_main_0014','doc_ocs_275_2025',pages([2])).
contract_source_unit('doc_ocs_275_2025',15,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.700.835,96 (dois milhões, setecentos mil, oitocentos e trinta e cinco reais e noventa e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_275_2025',15,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0015','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.700.835,96 (dois milhões, setecentos mil, oitocentos e trinta e cinco reais e noventa e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c275_2025_main_0015','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0015','doc_ocs_275_2025',paragraphs([15])).
contract_provenance_page('c275_2025_main_0015','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',16,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_275_2025',16,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0016','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c275_2025_main_0016','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0016','doc_ocs_275_2025',paragraphs([16])).
contract_provenance_page('c275_2025_main_0016','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',17,'CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_275_2025',17,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0017','CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c275_2025_main_0017','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0017','doc_ocs_275_2025',paragraphs([17])).
contract_provenance_page('c275_2025_main_0017','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',18,'CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_275_2025',18,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0018','CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c275_2025_main_0018','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0018','doc_ocs_275_2025',paragraphs([18])).
contract_provenance_page('c275_2025_main_0018','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',19,'CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_275_2025',19,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0019','CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c275_2025_main_0019','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0019','doc_ocs_275_2025',paragraphs([19])).
contract_provenance_page('c275_2025_main_0019','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',20,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcelas anuais, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_275_2025',20,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0020','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em parcelas anuais, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c275_2025_main_0020','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0020','doc_ocs_275_2025',paragraphs([20])).
contract_provenance_page('c275_2025_main_0020','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',21,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_275_2025',21,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0021','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c275_2025_main_0021','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0021','doc_ocs_275_2025',paragraphs([21])).
contract_provenance_page('c275_2025_main_0021','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',22,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',22,[3]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0022','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0022','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0022','doc_ocs_275_2025',paragraphs([22])).
contract_provenance_page('c275_2025_main_0022','doc_ocs_275_2025',pages([3])).
contract_source_unit('doc_ocs_275_2025',23,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_275_2025',23,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0023','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c275_2025_main_0023','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0023','doc_ocs_275_2025',paragraphs([23])).
contract_provenance_page('c275_2025_main_0023','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',24,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_275_2025',24,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0024','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c275_2025_main_0024','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0024','doc_ocs_275_2025',paragraphs([24])).
contract_provenance_page('c275_2025_main_0024','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',25,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_275_2025',25,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0025','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c275_2025_main_0025','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0025','doc_ocs_275_2025',paragraphs([25])).
contract_provenance_page('c275_2025_main_0025','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',26,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_275_2025',26,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0026','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c275_2025_main_0026','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0026','doc_ocs_275_2025',paragraphs([26])).
contract_provenance_page('c275_2025_main_0026','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',27,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_275_2025',27,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0027','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c275_2025_main_0027','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0027','doc_ocs_275_2025',paragraphs([27])).
contract_provenance_page('c275_2025_main_0027','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',28,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
contract_source_location('doc_ocs_275_2025',28,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0028','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / II.','II. número SAP do Contrato;').
clause_of('c275_2025_main_0028','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0028','doc_ocs_275_2025',paragraphs([28])).
contract_provenance_page('c275_2025_main_0028','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',29,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_275_2025',29,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0029','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c275_2025_main_0029','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0029','doc_ocs_275_2025',paragraphs([29])).
contract_provenance_page('c275_2025_main_0029','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',30,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_275_2025',30,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0030','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c275_2025_main_0030','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0030','doc_ocs_275_2025',paragraphs([30])).
contract_provenance_page('c275_2025_main_0030','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',31,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_275_2025',31,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0031','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c275_2025_main_0031','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0031','doc_ocs_275_2025',paragraphs([31])).
contract_provenance_page('c275_2025_main_0031','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',32,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_275_2025',32,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0032','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VI.','VI. período de referência da execução do objeto;').
clause_of('c275_2025_main_0032','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0032','doc_ocs_275_2025',paragraphs([32])).
contract_provenance_page('c275_2025_main_0032','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',33,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_275_2025',33,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0033','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c275_2025_main_0033','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0033','doc_ocs_275_2025',paragraphs([33])).
contract_provenance_page('c275_2025_main_0033','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',34,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_275_2025',34,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0034','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c275_2025_main_0034','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0034','doc_ocs_275_2025',paragraphs([34])).
contract_provenance_page('c275_2025_main_0034','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',35,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_275_2025',35,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0035','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c275_2025_main_0035','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0035','doc_ocs_275_2025',paragraphs([35])).
contract_provenance_page('c275_2025_main_0035','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',36,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_275_2025',36,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0036','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c275_2025_main_0036','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0036','doc_ocs_275_2025',paragraphs([36])).
contract_provenance_page('c275_2025_main_0036','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',37,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_275_2025',37,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0037','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c275_2025_main_0037','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0037','doc_ocs_275_2025',paragraphs([37])).
contract_provenance_page('c275_2025_main_0037','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',38,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_275_2025',38,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0038','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c275_2025_main_0038','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0038','doc_ocs_275_2025',paragraphs([38])).
contract_provenance_page('c275_2025_main_0038','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',39,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_275_2025',39,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0039','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c275_2025_main_0039','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0039','doc_ocs_275_2025',paragraphs([39])).
contract_provenance_page('c275_2025_main_0039','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',40,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_275_2025',40,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0040','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto / XIV.','XIV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c275_2025_main_0040','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0040','doc_ocs_275_2025',paragraphs([40])).
contract_provenance_page('c275_2025_main_0040','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',41,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',41,[4]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0041','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0041','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0041','doc_ocs_275_2025',paragraphs([41])).
contract_provenance_page('c275_2025_main_0041','doc_ocs_275_2025',pages([4])).
contract_source_unit('doc_ocs_275_2025',42,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_275_2025',42,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0042','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c275_2025_main_0042','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0042','doc_ocs_275_2025',paragraphs([42])).
contract_provenance_page('c275_2025_main_0042','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',43,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_275_2025',43,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0043','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c275_2025_main_0043','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0043','doc_ocs_275_2025',paragraphs([43])).
contract_provenance_page('c275_2025_main_0043','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',44,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_275_2025',44,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0044','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c275_2025_main_0044','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0044','doc_ocs_275_2025',paragraphs([44])).
contract_provenance_page('c275_2025_main_0044','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',45,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_275_2025',45,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0045','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c275_2025_main_0045','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0045','doc_ocs_275_2025',paragraphs([45])).
contract_provenance_page('c275_2025_main_0045','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',46,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_275_2025',46,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0046','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c275_2025_main_0046','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0046','doc_ocs_275_2025',paragraphs([46])).
contract_provenance_page('c275_2025_main_0046','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',47,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_275_2025',47,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0047','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c275_2025_main_0047','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0047','doc_ocs_275_2025',paragraphs([47])).
contract_provenance_page('c275_2025_main_0047','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',48,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_275_2025',48,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0048','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c275_2025_main_0048','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0048','doc_ocs_275_2025',paragraphs([48])).
contract_provenance_page('c275_2025_main_0048','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',49,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
contract_source_location('doc_ocs_275_2025',49,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0049','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado.').
clause_of('c275_2025_main_0049','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0049','doc_ocs_275_2025',paragraphs([49])).
contract_provenance_page('c275_2025_main_0049','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',50,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_275_2025',50,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0050','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c275_2025_main_0050','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0050','doc_ocs_275_2025',paragraphs([50])).
contract_provenance_page('c275_2025_main_0050','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',51,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes').
contract_source_location('doc_ocs_275_2025',51,[5]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0051','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes').
clause_of('c275_2025_main_0051','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0051','doc_ocs_275_2025',paragraphs([51])).
contract_provenance_page('c275_2025_main_0051','doc_ocs_275_2025',pages([5])).
contract_source_unit('doc_ocs_275_2025',52,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_275_2025',52,[5,6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0052','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c275_2025_main_0052','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0052','doc_ocs_275_2025',paragraphs([52])).
contract_provenance_page('c275_2025_main_0052','doc_ocs_275_2025',pages([5,6])).
contract_source_unit('doc_ocs_275_2025',53,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_275_2025',53,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0053','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c275_2025_main_0053','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0053','doc_ocs_275_2025',paragraphs([53])).
contract_provenance_page('c275_2025_main_0053','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',54,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
contract_source_location('doc_ocs_275_2025',54,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0054','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará e- mail ao CONTRATADO, solicitando, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias corridos, contados da data da solicitação, sob pena de pagamento de multa de 1 % (um por cento) sobre os valores antecipados, por dia de atraso, até o limite de 30 % (trinta por cento).').
clause_of('c275_2025_main_0054','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0054','doc_ocs_275_2025',paragraphs([54])).
contract_provenance_page('c275_2025_main_0054','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',55,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_275_2025',55,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0055','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c275_2025_main_0055','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0055','doc_ocs_275_2025',paragraphs([55])).
contract_provenance_page('c275_2025_main_0055','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_275_2025',56,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c275_2025_main_0056','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0056','doc_ocs_275_2025',paragraphs([56])).
contract_provenance_page('c275_2025_main_0056','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/07/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_275_2025',57,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 17/07/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c275_2025_main_0057','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0057','doc_ocs_275_2025',paragraphs([57])).
contract_provenance_page('c275_2025_main_0057','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_275_2025',58,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c275_2025_main_0058','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0058','doc_ocs_275_2025',paragraphs([58])).
contract_provenance_page('c275_2025_main_0058','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_275_2025',59,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c275_2025_main_0059','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0059','doc_ocs_275_2025',paragraphs([59])).
contract_provenance_page('c275_2025_main_0059','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',60,[6]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0060','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0060','doc_ocs_275_2025',paragraphs([60])).
contract_provenance_page('c275_2025_main_0060','doc_ocs_275_2025',pages([6])).
contract_source_unit('doc_ocs_275_2025',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_275_2025',61,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c275_2025_main_0061','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0061','doc_ocs_275_2025',paragraphs([61])).
contract_provenance_page('c275_2025_main_0061','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_275_2025',62,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c275_2025_main_0062','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0062','doc_ocs_275_2025',paragraphs([62])).
contract_provenance_page('c275_2025_main_0062','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_275_2025',63,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c275_2025_main_0063','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0063','doc_ocs_275_2025',paragraphs([63])).
contract_provenance_page('c275_2025_main_0063','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_275_2025',64,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até a prorrogação ou o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c275_2025_main_0064','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0064','doc_ocs_275_2025',paragraphs([64])).
contract_provenance_page('c275_2025_main_0064','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_275_2025',65,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias da prorrogação ou do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c275_2025_main_0065','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0065','doc_ocs_275_2025',paragraphs([65])).
contract_provenance_page('c275_2025_main_0065','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',66,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_275_2025',66,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0066','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a assinatura do aditivo de prorrogação torne superveniente a ocorrência do fato gerador do reajuste, ou a divulgação do índice de reajuste ocorra após a prorrogação ou o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c275_2025_main_0066','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0066','doc_ocs_275_2025',paragraphs([66])).
contract_provenance_page('c275_2025_main_0066','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',67,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_275_2025',67,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0067','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c275_2025_main_0067','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0067','doc_ocs_275_2025',paragraphs([67])).
contract_provenance_page('c275_2025_main_0067','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',68,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_275_2025',68,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0068','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c275_2025_main_0068','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0068','doc_ocs_275_2025',paragraphs([68])).
contract_provenance_page('c275_2025_main_0068','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',69,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
contract_source_location('doc_ocs_275_2025',69,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0069','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Se o processo de reajuste e/ou revisão de preços não for concluído até o vencimento do Contrato, e este for prorrogado, sua continuidade após o reequilíbrio econômico- financeiro ficará condicionada à manutenção da proposta do CONTRATADO como a condição mais vantajosa para o BNDES, podendo este:').
clause_of('c275_2025_main_0069','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0069','doc_ocs_275_2025',paragraphs([69])).
contract_provenance_page('c275_2025_main_0069','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',70,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',70,[7]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0070','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0070','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0070','doc_ocs_275_2025',paragraphs([70])).
contract_provenance_page('c275_2025_main_0070','doc_ocs_275_2025',pages([7])).
contract_source_unit('doc_ocs_275_2025',71,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
contract_source_location('doc_ocs_275_2025',71,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0071','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / I.','I. realizar negociação de preços junto ao CONTRATADO, de forma a viabilizar a continuidade do ajuste, quando os novos valores fixados após o reajuste e/ou a revisão de preços estiverem acima do patamar apurado no mercado; ou').
clause_of('c275_2025_main_0071','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0071','doc_ocs_275_2025',paragraphs([71])).
contract_provenance_page('c275_2025_main_0071','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',72,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
contract_source_location('doc_ocs_275_2025',72,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0072','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quinto / II.','II. rescindir o Contrato, mediante aviso prévio ao CONTRATADO, com antecedência de 30 (trinta) dias, quando resultar infrutífera a negociação indicada no inciso anterior.').
clause_of('c275_2025_main_0072','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0072','doc_ocs_275_2025',paragraphs([72])).
contract_provenance_page('c275_2025_main_0072','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',73,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
contract_source_location('doc_ocs_275_2025',73,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0073','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Sexto','Na ocorrência da hipótese prevista no inciso II do Parágrafo anterior, o CONTRATADO fará jus à integralidade dos valores apurados no processo de reajuste e/ou revisão de preços até o término do Contrato, não podendo, todavia, reclamar qualquer indenização em razão da rescisão do mesmo.').
clause_of('c275_2025_main_0073','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0073','doc_ocs_275_2025',paragraphs([73])).
contract_provenance_page('c275_2025_main_0073','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',74,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_275_2025',74,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0074','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c275_2025_main_0074','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0074','doc_ocs_275_2025',paragraphs([74])).
contract_provenance_page('c275_2025_main_0074','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',75,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_275_2025',75,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0075','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c275_2025_main_0075','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0075','doc_ocs_275_2025',paragraphs([75])).
contract_provenance_page('c275_2025_main_0075','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',76,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_275_2025',76,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0076','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c275_2025_main_0076','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0076','doc_ocs_275_2025',paragraphs([76])).
contract_provenance_page('c275_2025_main_0076','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 135.041,80 (cento e trinta e cinco mil, quarenta e um reais e setenta e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_275_2025',77,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 135.041,80 (cento e trinta e cinco mil, quarenta e um reais e setenta e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c275_2025_main_0077','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0077','doc_ocs_275_2025',paragraphs([77])).
contract_provenance_page('c275_2025_main_0077','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_275_2025',78,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c275_2025_main_0078','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0078','doc_ocs_275_2025',paragraphs([78])).
contract_provenance_page('c275_2025_main_0078','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_275_2025',79,[8]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c275_2025_main_0079','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0079','doc_ocs_275_2025',paragraphs([79])).
contract_provenance_page('c275_2025_main_0079','doc_ocs_275_2025',pages([8])).
contract_source_unit('doc_ocs_275_2025',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_275_2025',80,[8,9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c275_2025_main_0080','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0080','doc_ocs_275_2025',paragraphs([80])).
contract_provenance_page('c275_2025_main_0080','doc_ocs_275_2025',pages([8,9])).
contract_source_unit('doc_ocs_275_2025',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_275_2025',81,[9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c275_2025_main_0081','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0081','doc_ocs_275_2025',paragraphs([81])).
contract_provenance_page('c275_2025_main_0081','doc_ocs_275_2025',pages([9])).
contract_source_unit('doc_ocs_275_2025',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_275_2025',82,[9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c275_2025_main_0082','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0082','doc_ocs_275_2025',paragraphs([82])).
contract_provenance_page('c275_2025_main_0082','doc_ocs_275_2025',pages([9])).
contract_source_unit('doc_ocs_275_2025',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_275_2025',83,[9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c275_2025_main_0083','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0083','doc_ocs_275_2025',paragraphs([83])).
contract_provenance_page('c275_2025_main_0083','doc_ocs_275_2025',pages([9])).
contract_source_unit('doc_ocs_275_2025',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_275_2025',84,[9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c275_2025_main_0084','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0084','doc_ocs_275_2025',paragraphs([84])).
contract_provenance_page('c275_2025_main_0084','doc_ocs_275_2025',pages([9])).
contract_source_unit('doc_ocs_275_2025',85,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_275_2025',85,[9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0085','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c275_2025_main_0085','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0085','doc_ocs_275_2025',paragraphs([85])).
contract_provenance_page('c275_2025_main_0085','doc_ocs_275_2025',pages([9])).
contract_source_unit('doc_ocs_275_2025',86,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_275_2025',86,[9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0086','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c275_2025_main_0086','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0086','doc_ocs_275_2025',paragraphs([86])).
contract_provenance_page('c275_2025_main_0086','doc_ocs_275_2025',pages([9])).
contract_source_unit('doc_ocs_275_2025',87,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',87,[9]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0087','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0087','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0087','doc_ocs_275_2025',paragraphs([87])).
contract_provenance_page('c275_2025_main_0087','doc_ocs_275_2025',pages([9])).
contract_source_unit('doc_ocs_275_2025',88,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_275_2025',88,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0088','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
clause_of('c275_2025_main_0088','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0088','doc_ocs_275_2025',paragraphs([88])).
contract_provenance_page('c275_2025_main_0088','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',89,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_275_2025',89,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0089','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c275_2025_main_0089','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0089','doc_ocs_275_2025',paragraphs([89])).
contract_provenance_page('c275_2025_main_0089','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',90,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_275_2025',90,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0090','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c275_2025_main_0090','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0090','doc_ocs_275_2025',paragraphs([90])).
contract_provenance_page('c275_2025_main_0090','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',91,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_275_2025',91,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0091','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c275_2025_main_0091','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0091','doc_ocs_275_2025',paragraphs([91])).
contract_provenance_page('c275_2025_main_0091','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',92,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_275_2025',92,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0092','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c275_2025_main_0092','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0092','doc_ocs_275_2025',paragraphs([92])).
contract_provenance_page('c275_2025_main_0092','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',93,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_275_2025',93,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0093','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c275_2025_main_0093','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0093','doc_ocs_275_2025',paragraphs([93])).
contract_provenance_page('c275_2025_main_0093','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',94,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_275_2025',94,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0094','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c275_2025_main_0094','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0094','doc_ocs_275_2025',paragraphs([94])).
contract_provenance_page('c275_2025_main_0094','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',95,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_275_2025',95,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0095','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c275_2025_main_0095','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0095','doc_ocs_275_2025',paragraphs([95])).
contract_provenance_page('c275_2025_main_0095','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',96,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_275_2025',96,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0096','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c275_2025_main_0096','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0096','doc_ocs_275_2025',paragraphs([96])).
contract_provenance_page('c275_2025_main_0096','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_275_2025',97,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c275_2025_main_0097','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0097','doc_ocs_275_2025',paragraphs([97])).
contract_provenance_page('c275_2025_main_0097','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_275_2025',98,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c275_2025_main_0098','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0098','doc_ocs_275_2025',paragraphs([98])).
contract_provenance_page('c275_2025_main_0098','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_275_2025',99,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c275_2025_main_0099','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0099','doc_ocs_275_2025',paragraphs([99])).
contract_provenance_page('c275_2025_main_0099','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_275_2025',100,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c275_2025_main_0100','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0100','doc_ocs_275_2025',paragraphs([100])).
contract_provenance_page('c275_2025_main_0100','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_275_2025',101,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c275_2025_main_0101','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0101','doc_ocs_275_2025',paragraphs([101])).
contract_provenance_page('c275_2025_main_0101','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',102,[10]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0102','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0102','doc_ocs_275_2025',paragraphs([102])).
contract_provenance_page('c275_2025_main_0102','doc_ocs_275_2025',pages([10])).
contract_source_unit('doc_ocs_275_2025',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_275_2025',103,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c275_2025_main_0103','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0103','doc_ocs_275_2025',paragraphs([103])).
contract_provenance_page('c275_2025_main_0103','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_275_2025',104,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c275_2025_main_0104','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0104','doc_ocs_275_2025',paragraphs([104])).
contract_provenance_page('c275_2025_main_0104','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_275_2025',105,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c275_2025_main_0105','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0105','doc_ocs_275_2025',paragraphs([105])).
contract_provenance_page('c275_2025_main_0105','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_275_2025',106,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c275_2025_main_0106','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0106','doc_ocs_275_2025',paragraphs([106])).
contract_provenance_page('c275_2025_main_0106','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_275_2025',107,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c275_2025_main_0107','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0107','doc_ocs_275_2025',paragraphs([107])).
contract_provenance_page('c275_2025_main_0107','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_275_2025',108,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c275_2025_main_0108','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0108','doc_ocs_275_2025',paragraphs([108])).
contract_provenance_page('c275_2025_main_0108','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_275_2025',109,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c275_2025_main_0109','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0109','doc_ocs_275_2025',paragraphs([109])).
contract_provenance_page('c275_2025_main_0109','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_275_2025',110,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c275_2025_main_0110','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0110','doc_ocs_275_2025',paragraphs([110])).
contract_provenance_page('c275_2025_main_0110','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_275_2025',111,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c275_2025_main_0111','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0111','doc_ocs_275_2025',paragraphs([111])).
contract_provenance_page('c275_2025_main_0111','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_275_2025',112,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c275_2025_main_0112','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0112','doc_ocs_275_2025',paragraphs([112])).
contract_provenance_page('c275_2025_main_0112','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',113,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_275_2025',113,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0113','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c275_2025_main_0113','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0113','doc_ocs_275_2025',paragraphs([113])).
contract_provenance_page('c275_2025_main_0113','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',114,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_275_2025',114,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0114','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c275_2025_main_0114','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0114','doc_ocs_275_2025',paragraphs([114])).
contract_provenance_page('c275_2025_main_0114','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',115,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_275_2025',115,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0115','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c275_2025_main_0115','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0115','doc_ocs_275_2025',paragraphs([115])).
contract_provenance_page('c275_2025_main_0115','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',116,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_275_2025',116,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0116','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c275_2025_main_0116','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0116','doc_ocs_275_2025',paragraphs([116])).
contract_provenance_page('c275_2025_main_0116','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',117,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',117,[11]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0117','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0117','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0117','doc_ocs_275_2025',paragraphs([117])).
contract_provenance_page('c275_2025_main_0117','doc_ocs_275_2025',pages([11])).
contract_source_unit('doc_ocs_275_2025',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_275_2025',118,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c275_2025_main_0118','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0118','doc_ocs_275_2025',paragraphs([118])).
contract_provenance_page('c275_2025_main_0118','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_275_2025',119,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c275_2025_main_0119','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0119','doc_ocs_275_2025',paragraphs([119])).
contract_provenance_page('c275_2025_main_0119','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_275_2025',120,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c275_2025_main_0120','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0120','doc_ocs_275_2025',paragraphs([120])).
contract_provenance_page('c275_2025_main_0120','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_275_2025',121,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c275_2025_main_0121','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0121','doc_ocs_275_2025',paragraphs([121])).
contract_provenance_page('c275_2025_main_0121','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_275_2025',122,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c275_2025_main_0122','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0122','doc_ocs_275_2025',paragraphs([122])).
contract_provenance_page('c275_2025_main_0122','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_275_2025',123,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0123','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c275_2025_main_0123','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0123','doc_ocs_275_2025',paragraphs([123])).
contract_provenance_page('c275_2025_main_0123','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',124,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_275_2025',124,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0124','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c275_2025_main_0124','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0124','doc_ocs_275_2025',paragraphs([124])).
contract_provenance_page('c275_2025_main_0124','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',125,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_275_2025',125,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0125','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c275_2025_main_0125','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0125','doc_ocs_275_2025',paragraphs([125])).
contract_provenance_page('c275_2025_main_0125','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',126,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_275_2025',126,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0126','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c275_2025_main_0126','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0126','doc_ocs_275_2025',paragraphs([126])).
contract_provenance_page('c275_2025_main_0126','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',127,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_275_2025',127,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0127','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c275_2025_main_0127','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0127','doc_ocs_275_2025',paragraphs([127])).
contract_provenance_page('c275_2025_main_0127','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',128,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',128,[12]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0128','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0128','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0128','doc_ocs_275_2025',paragraphs([128])).
contract_provenance_page('c275_2025_main_0128','doc_ocs_275_2025',pages([12])).
contract_source_unit('doc_ocs_275_2025',129,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_275_2025',129,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0129','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c275_2025_main_0129','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0129','doc_ocs_275_2025',paragraphs([129])).
contract_provenance_page('c275_2025_main_0129','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',130,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_275_2025',130,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0130','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c275_2025_main_0130','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0130','doc_ocs_275_2025',paragraphs([130])).
contract_provenance_page('c275_2025_main_0130','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',131,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_275_2025',131,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0131','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c275_2025_main_0131','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0131','doc_ocs_275_2025',paragraphs([131])).
contract_provenance_page('c275_2025_main_0131','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',132,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_275_2025',132,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0132','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c275_2025_main_0132','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0132','doc_ocs_275_2025',paragraphs([132])).
contract_provenance_page('c275_2025_main_0132','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',133,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_275_2025',133,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0133','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c275_2025_main_0133','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0133','doc_ocs_275_2025',paragraphs([133])).
contract_provenance_page('c275_2025_main_0133','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',134,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_275_2025',134,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0134','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c275_2025_main_0134','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0134','doc_ocs_275_2025',paragraphs([134])).
contract_provenance_page('c275_2025_main_0134','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',135,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_275_2025',135,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0135','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c275_2025_main_0135','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0135','doc_ocs_275_2025',paragraphs([135])).
contract_provenance_page('c275_2025_main_0135','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',136,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_275_2025',136,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0136','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c275_2025_main_0136','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0136','doc_ocs_275_2025',paragraphs([136])).
contract_provenance_page('c275_2025_main_0136','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',137,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_275_2025',137,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0137','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c275_2025_main_0137','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0137','doc_ocs_275_2025',paragraphs([137])).
contract_provenance_page('c275_2025_main_0137','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',138,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_275_2025',138,[13]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0138','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c275_2025_main_0138','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0138','doc_ocs_275_2025',paragraphs([138])).
contract_provenance_page('c275_2025_main_0138','doc_ocs_275_2025',pages([13])).
contract_source_unit('doc_ocs_275_2025',139,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_275_2025',139,[13,14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0139','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c275_2025_main_0139','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0139','doc_ocs_275_2025',paragraphs([139])).
contract_provenance_page('c275_2025_main_0139','doc_ocs_275_2025',pages([13,14])).
contract_source_unit('doc_ocs_275_2025',140,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, caso solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_275_2025',140,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0140','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, caso solicitado pelo Gestor do Contrato, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c275_2025_main_0140','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0140','doc_ocs_275_2025',paragraphs([140])).
contract_provenance_page('c275_2025_main_0140','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',141,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_275_2025',141,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0141','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c275_2025_main_0141','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0141','doc_ocs_275_2025',paragraphs([141])).
contract_provenance_page('c275_2025_main_0141','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_275_2025',142,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c275_2025_main_0142','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0142','doc_ocs_275_2025',paragraphs([142])).
contract_provenance_page('c275_2025_main_0142','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_275_2025',143,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c275_2025_main_0143','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0143','doc_ocs_275_2025',paragraphs([143])).
contract_provenance_page('c275_2025_main_0143','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_275_2025',144,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c275_2025_main_0144','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0144','doc_ocs_275_2025',paragraphs([144])).
contract_provenance_page('c275_2025_main_0144','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_275_2025',145,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c275_2025_main_0145','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0145','doc_ocs_275_2025',paragraphs([145])).
contract_provenance_page('c275_2025_main_0145','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_275_2025',146,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c275_2025_main_0146','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0146','doc_ocs_275_2025',paragraphs([146])).
contract_provenance_page('c275_2025_main_0146','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_275_2025',147,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c275_2025_main_0147','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0147','doc_ocs_275_2025',paragraphs([147])).
contract_provenance_page('c275_2025_main_0147','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',148,[14]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0148','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0148','doc_ocs_275_2025',paragraphs([148])).
contract_provenance_page('c275_2025_main_0148','doc_ocs_275_2025',pages([14])).
contract_source_unit('doc_ocs_275_2025',149,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_275_2025',149,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0149','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c275_2025_main_0149','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0149','doc_ocs_275_2025',paragraphs([149])).
contract_provenance_page('c275_2025_main_0149','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',150,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_275_2025',150,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0150','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c275_2025_main_0150','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0150','doc_ocs_275_2025',paragraphs([150])).
contract_provenance_page('c275_2025_main_0150','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',151,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_275_2025',151,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0151','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c275_2025_main_0151','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0151','doc_ocs_275_2025',paragraphs([151])).
contract_provenance_page('c275_2025_main_0151','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',152,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_275_2025',152,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0152','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c275_2025_main_0152','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0152','doc_ocs_275_2025',paragraphs([152])).
contract_provenance_page('c275_2025_main_0152','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',153,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_275_2025',153,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0153','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c275_2025_main_0153','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0153','doc_ocs_275_2025',paragraphs([153])).
contract_provenance_page('c275_2025_main_0153','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',154,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_275_2025',154,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0154','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c275_2025_main_0154','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0154','doc_ocs_275_2025',paragraphs([154])).
contract_provenance_page('c275_2025_main_0154','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',155,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_275_2025',155,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0155','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c275_2025_main_0155','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0155','doc_ocs_275_2025',paragraphs([155])).
contract_provenance_page('c275_2025_main_0155','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',156,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_275_2025',156,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0156','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c275_2025_main_0156','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0156','doc_ocs_275_2025',paragraphs([156])).
contract_provenance_page('c275_2025_main_0156','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',157,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
contract_source_location('doc_ocs_275_2025',157,[15]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0157','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da').
clause_of('c275_2025_main_0157','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0157','doc_ocs_275_2025',paragraphs([157])).
contract_provenance_page('c275_2025_main_0157','doc_ocs_275_2025',pages([15])).
contract_source_unit('doc_ocs_275_2025',158,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_275_2025',158,[15,16]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0158','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c275_2025_main_0158','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0158','doc_ocs_275_2025',paragraphs([158])).
contract_provenance_page('c275_2025_main_0158','doc_ocs_275_2025',pages([15,16])).
contract_source_unit('doc_ocs_275_2025',159,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_275_2025',159,[16]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0159','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c275_2025_main_0159','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0159','doc_ocs_275_2025',paragraphs([159])).
contract_provenance_page('c275_2025_main_0159','doc_ocs_275_2025',pages([16])).
contract_source_unit('doc_ocs_275_2025',160,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_275_2025',160,[16]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0160','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c275_2025_main_0160','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0160','doc_ocs_275_2025',paragraphs([160])).
contract_provenance_page('c275_2025_main_0160','doc_ocs_275_2025',pages([16])).
contract_source_unit('doc_ocs_275_2025',161,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_275_2025',161,[16]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0161','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c275_2025_main_0161','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0161','doc_ocs_275_2025',paragraphs([161])).
contract_provenance_page('c275_2025_main_0161','doc_ocs_275_2025',pages([16])).
contract_source_unit('doc_ocs_275_2025',162,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_275_2025',162,[16]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0162','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c275_2025_main_0162','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0162','doc_ocs_275_2025',paragraphs([162])).
contract_provenance_page('c275_2025_main_0162','doc_ocs_275_2025',pages([16])).
contract_source_unit('doc_ocs_275_2025',163,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_275_2025',163,[16]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0163','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c275_2025_main_0163','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0163','doc_ocs_275_2025',paragraphs([163])).
contract_provenance_page('c275_2025_main_0163','doc_ocs_275_2025',pages([16])).
contract_source_unit('doc_ocs_275_2025',164,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',164,[16]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0164','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0164','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0164','doc_ocs_275_2025',paragraphs([164])).
contract_provenance_page('c275_2025_main_0164','doc_ocs_275_2025',pages([16])).
contract_source_unit('doc_ocs_275_2025',165,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_275_2025',165,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0165','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c275_2025_main_0165','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0165','doc_ocs_275_2025',paragraphs([165])).
contract_provenance_page('c275_2025_main_0165','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',166,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_275_2025',166,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0166','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c275_2025_main_0166','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0166','doc_ocs_275_2025',paragraphs([166])).
contract_provenance_page('c275_2025_main_0166','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',167,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_275_2025',167,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0167','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c275_2025_main_0167','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0167','doc_ocs_275_2025',paragraphs([167])).
contract_provenance_page('c275_2025_main_0167','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',168,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_275_2025',168,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0168','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c275_2025_main_0168','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0168','doc_ocs_275_2025',paragraphs([168])).
contract_provenance_page('c275_2025_main_0168','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',169,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Igor de Souza Pontes, da mesma gerência, que também exerce a função de fiscal técnico do Contrato, responsável pelo acompanhamento mensal dos chamados e emissão do relatório mensal do Contrato;').
contract_source_location('doc_ocs_275_2025',169,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0169','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Igor de Souza Pontes, da mesma gerência, que também exerce a função de fiscal técnico do Contrato, responsável pelo acompanhamento mensal dos chamados e emissão do relatório mensal do Contrato;').
clause_of('c275_2025_main_0169','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0169','doc_ocs_275_2025',paragraphs([169])).
contract_provenance_page('c275_2025_main_0169','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',170,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_275_2025',170,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0170','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c275_2025_main_0170','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0170','doc_ocs_275_2025',paragraphs([170])).
contract_provenance_page('c275_2025_main_0170','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',171,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_275_2025',171,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0171','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c275_2025_main_0171','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0171','doc_ocs_275_2025',paragraphs([171])).
contract_provenance_page('c275_2025_main_0171','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',172,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_275_2025',172,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0172','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c275_2025_main_0172','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0172','doc_ocs_275_2025',paragraphs([172])).
contract_provenance_page('c275_2025_main_0172','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',173,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_275_2025',173,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0173','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c275_2025_main_0173','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0173','doc_ocs_275_2025',paragraphs([173])).
contract_provenance_page('c275_2025_main_0173','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',174,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_275_2025',174,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0174','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. comunicar ao CONTRATADO, por escrito:').
clause_of('c275_2025_main_0174','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0174','doc_ocs_275_2025',paragraphs([174])).
contract_provenance_page('c275_2025_main_0174','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',175,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_275_2025',175,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0175','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c275_2025_main_0175','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0175','doc_ocs_275_2025',paragraphs([175])).
contract_provenance_page('c275_2025_main_0175','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',176,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_275_2025',176,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0176','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c275_2025_main_0176','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0176','doc_ocs_275_2025',paragraphs([176])).
contract_provenance_page('c275_2025_main_0176','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',177,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_275_2025',177,[17]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0177','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c275_2025_main_0177','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0177','doc_ocs_275_2025',paragraphs([177])).
contract_provenance_page('c275_2025_main_0177','doc_ocs_275_2025',pages([17])).
contract_source_unit('doc_ocs_275_2025',178,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_275_2025',178,[17,18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0178','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c275_2025_main_0178','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0178','doc_ocs_275_2025',paragraphs([178])).
contract_provenance_page('c275_2025_main_0178','doc_ocs_275_2025',pages([17,18])).
contract_source_unit('doc_ocs_275_2025',179,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_275_2025',179,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0179','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c275_2025_main_0179','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0179','doc_ocs_275_2025',paragraphs([179])).
contract_provenance_page('c275_2025_main_0179','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',180,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_275_2025',180,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0180','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c275_2025_main_0180','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0180','doc_ocs_275_2025',paragraphs([180])).
contract_provenance_page('c275_2025_main_0180','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',181,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_275_2025',181,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0181','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c275_2025_main_0181','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0181','doc_ocs_275_2025',paragraphs([181])).
contract_provenance_page('c275_2025_main_0181','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',182,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_275_2025',182,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0182','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c275_2025_main_0182','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0182','doc_ocs_275_2025',paragraphs([182])).
contract_provenance_page('c275_2025_main_0182','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',183,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_275_2025',183,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0183','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c275_2025_main_0183','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0183','doc_ocs_275_2025',paragraphs([183])).
contract_provenance_page('c275_2025_main_0183','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',184,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_275_2025',184,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0184','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c275_2025_main_0184','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0184','doc_ocs_275_2025',paragraphs([184])).
contract_provenance_page('c275_2025_main_0184','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',185,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_275_2025',185,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0185','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c275_2025_main_0185','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0185','doc_ocs_275_2025',paragraphs([185])).
contract_provenance_page('c275_2025_main_0185','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',186,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_275_2025',186,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0186','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c275_2025_main_0186','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0186','doc_ocs_275_2025',paragraphs([186])).
contract_provenance_page('c275_2025_main_0186','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',187,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',187,[18]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0187','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0187','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0187','doc_ocs_275_2025',paragraphs([187])).
contract_provenance_page('c275_2025_main_0187','doc_ocs_275_2025',pages([18])).
contract_source_unit('doc_ocs_275_2025',188,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_275_2025',188,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0188','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c275_2025_main_0188','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0188','doc_ocs_275_2025',paragraphs([188])).
contract_provenance_page('c275_2025_main_0188','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',189,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_275_2025',189,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0189','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
clause_of('c275_2025_main_0189','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0189','doc_ocs_275_2025',paragraphs([189])).
contract_provenance_page('c275_2025_main_0189','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',190,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_275_2025',190,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0190','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c275_2025_main_0190','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0190','doc_ocs_275_2025',paragraphs([190])).
contract_provenance_page('c275_2025_main_0190','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',191,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_275_2025',191,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0191','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c275_2025_main_0191','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0191','doc_ocs_275_2025',paragraphs([191])).
contract_provenance_page('c275_2025_main_0191','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',192,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_275_2025',192,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0192','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c275_2025_main_0192','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0192','doc_ocs_275_2025',paragraphs([192])).
contract_provenance_page('c275_2025_main_0192','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',193,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_275_2025',193,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0193','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c275_2025_main_0193','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0193','doc_ocs_275_2025',paragraphs([193])).
contract_provenance_page('c275_2025_main_0193','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',194,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_275_2025',194,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0194','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c275_2025_main_0194','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0194','doc_ocs_275_2025',paragraphs([194])).
contract_provenance_page('c275_2025_main_0194','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',195,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_275_2025',195,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0195','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c275_2025_main_0195','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0195','doc_ocs_275_2025',paragraphs([195])).
contract_provenance_page('c275_2025_main_0195','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',196,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_275_2025',196,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0196','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c275_2025_main_0196','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0196','doc_ocs_275_2025',paragraphs([196])).
contract_provenance_page('c275_2025_main_0196','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',197,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_275_2025',197,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0197','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c275_2025_main_0197','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0197','doc_ocs_275_2025',paragraphs([197])).
contract_provenance_page('c275_2025_main_0197','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',198,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_275_2025',198,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0198','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c275_2025_main_0198','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0198','doc_ocs_275_2025',paragraphs([198])).
contract_provenance_page('c275_2025_main_0198','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',199,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',199,[19]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0199','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0199','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0199','doc_ocs_275_2025',paragraphs([199])).
contract_provenance_page('c275_2025_main_0199','doc_ocs_275_2025',pages([19])).
contract_source_unit('doc_ocs_275_2025',200,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_275_2025',200,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0200','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c275_2025_main_0200','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0200','doc_ocs_275_2025',paragraphs([200])).
contract_provenance_page('c275_2025_main_0200','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',201,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_275_2025',201,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0201','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c275_2025_main_0201','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0201','doc_ocs_275_2025',paragraphs([201])).
contract_provenance_page('c275_2025_main_0201','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',202,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_275_2025',202,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0202','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c275_2025_main_0202','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0202','doc_ocs_275_2025',paragraphs([202])).
contract_provenance_page('c275_2025_main_0202','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',203,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_275_2025',203,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0203','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c275_2025_main_0203','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0203','doc_ocs_275_2025',paragraphs([203])).
contract_provenance_page('c275_2025_main_0203','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',204,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_275_2025',204,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0204','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c275_2025_main_0204','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0204','doc_ocs_275_2025',paragraphs([204])).
contract_provenance_page('c275_2025_main_0204','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',205,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_275_2025',205,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0205','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c275_2025_main_0205','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0205','doc_ocs_275_2025',paragraphs([205])).
contract_provenance_page('c275_2025_main_0205','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',206,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_275_2025',206,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0206','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c275_2025_main_0206','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0206','doc_ocs_275_2025',paragraphs([206])).
contract_provenance_page('c275_2025_main_0206','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',207,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_275_2025',207,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0207','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c275_2025_main_0207','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0207','doc_ocs_275_2025',paragraphs([207])).
contract_provenance_page('c275_2025_main_0207','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',208,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_275_2025',208,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0208','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c275_2025_main_0208','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0208','doc_ocs_275_2025',paragraphs([208])).
contract_provenance_page('c275_2025_main_0208','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',209,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_275_2025',209,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0209','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c275_2025_main_0209','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0209','doc_ocs_275_2025',paragraphs([209])).
contract_provenance_page('c275_2025_main_0209','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',210,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_275_2025',210,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0210','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c275_2025_main_0210','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0210','doc_ocs_275_2025',paragraphs([210])).
contract_provenance_page('c275_2025_main_0210','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',211,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de').
contract_source_location('doc_ocs_275_2025',211,[20]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0211','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de').
clause_of('c275_2025_main_0211','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0211','doc_ocs_275_2025',paragraphs([211])).
contract_provenance_page('c275_2025_main_0211','doc_ocs_275_2025',pages([20])).
contract_source_unit('doc_ocs_275_2025',212,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_275_2025',212,[20,21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0212','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c275_2025_main_0212','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0212','doc_ocs_275_2025',paragraphs([212])).
contract_provenance_page('c275_2025_main_0212','doc_ocs_275_2025',pages([20,21])).
contract_source_unit('doc_ocs_275_2025',213,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_275_2025',213,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0213','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c275_2025_main_0213','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0213','doc_ocs_275_2025',paragraphs([213])).
contract_provenance_page('c275_2025_main_0213','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',214,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_275_2025',214,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0214','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c275_2025_main_0214','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0214','doc_ocs_275_2025',paragraphs([214])).
contract_provenance_page('c275_2025_main_0214','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',215,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_275_2025',215,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0215','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c275_2025_main_0215','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0215','doc_ocs_275_2025',paragraphs([215])).
contract_provenance_page('c275_2025_main_0215','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',216,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_275_2025',216,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0216','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
clause_of('c275_2025_main_0216','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0216','doc_ocs_275_2025',paragraphs([216])).
contract_provenance_page('c275_2025_main_0216','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',217,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_275_2025',217,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0217','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c275_2025_main_0217','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0217','doc_ocs_275_2025',paragraphs([217])).
contract_provenance_page('c275_2025_main_0217','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',218,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_275_2025',218,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0218','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c275_2025_main_0218','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0218','doc_ocs_275_2025',paragraphs([218])).
contract_provenance_page('c275_2025_main_0218','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',219,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_275_2025',219,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0219','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c275_2025_main_0219','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0219','doc_ocs_275_2025',paragraphs([219])).
contract_provenance_page('c275_2025_main_0219','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',220,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_275_2025',220,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0220','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c275_2025_main_0220','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0220','doc_ocs_275_2025',paragraphs([220])).
contract_provenance_page('c275_2025_main_0220','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',221,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_275_2025',221,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0221','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c275_2025_main_0221','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0221','doc_ocs_275_2025',paragraphs([221])).
contract_provenance_page('c275_2025_main_0221','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',222,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO; e').
contract_source_location('doc_ocs_275_2025',222,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0222','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO; e').
clause_of('c275_2025_main_0222','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0222','doc_ocs_275_2025',paragraphs([222])).
contract_provenance_page('c275_2025_main_0222','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',223,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_275_2025',223,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0223','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c275_2025_main_0223','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0223','doc_ocs_275_2025',paragraphs([223])).
contract_provenance_page('c275_2025_main_0223','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',224,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_275_2025',224,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0224','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c275_2025_main_0224','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0224','doc_ocs_275_2025',paragraphs([224])).
contract_provenance_page('c275_2025_main_0224','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',225,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_275_2025',225,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0225','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c275_2025_main_0225','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0225','doc_ocs_275_2025',paragraphs([225])).
contract_provenance_page('c275_2025_main_0225','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',226,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_275_2025',226,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0226','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c275_2025_main_0226','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0226','doc_ocs_275_2025',paragraphs([226])).
contract_provenance_page('c275_2025_main_0226','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',227,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato:').
contract_source_location('doc_ocs_275_2025',227,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0227','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato:').
clause_of('c275_2025_main_0227','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0227','doc_ocs_275_2025',paragraphs([227])).
contract_provenance_page('c275_2025_main_0227','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',228,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',228,[21]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0228','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0228','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0228','doc_ocs_275_2025',paragraphs([228])).
contract_provenance_page('c275_2025_main_0228','doc_ocs_275_2025',pages([21])).
contract_source_unit('doc_ocs_275_2025',229,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_275_2025',229,[22]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0229','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c275_2025_main_0229','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0229','doc_ocs_275_2025',paragraphs([229])).
contract_provenance_page('c275_2025_main_0229','doc_ocs_275_2025',pages([22])).
contract_source_unit('doc_ocs_275_2025',230,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_275_2025',230,[22]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0230','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c275_2025_main_0230','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0230','doc_ocs_275_2025',paragraphs([230])).
contract_provenance_page('c275_2025_main_0230','doc_ocs_275_2025',pages([22])).
contract_source_unit('doc_ocs_275_2025',231,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_275_2025',231,[22]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0231','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c275_2025_main_0231','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0231','doc_ocs_275_2025',paragraphs([231])).
contract_provenance_page('c275_2025_main_0231','doc_ocs_275_2025',pages([22])).
contract_source_unit('doc_ocs_275_2025',232,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_275_2025',232,[22]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0232','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c275_2025_main_0232','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0232','doc_ocs_275_2025',paragraphs([232])).
contract_provenance_page('c275_2025_main_0232','doc_ocs_275_2025',pages([22])).
contract_source_unit('doc_ocs_275_2025',233,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',233,[22]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0233','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0233','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0233','doc_ocs_275_2025',paragraphs([233])).
contract_provenance_page('c275_2025_main_0233','doc_ocs_275_2025',pages([22])).
contract_source_unit('doc_ocs_275_2025',234,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: __________________________________ __________________________________').
contract_source_location('doc_ocs_275_2025',234,[22]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0234','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas: __________________________________ __________________________________').
clause_of('c275_2025_main_0234','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0234','doc_ocs_275_2025',paragraphs([234])).
contract_provenance_page('c275_2025_main_0234','doc_ocs_275_2025',pages([22])).
contract_source_unit('doc_ocs_275_2025',235,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
contract_source_location('doc_ocs_275_2025',235,[22]).
contract_clause('contrato_ocs_275_2025','c275_2025_main_0235','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Contrato OCS nº 275/2025 Contratante: BNDES Contratado: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA').
clause_of('c275_2025_main_0235','contrato_ocs_275_2025').
contract_provenance('c275_2025_main_0235','doc_ocs_275_2025',paragraphs([235])).
contract_provenance_page('c275_2025_main_0235','doc_ocs_275_2025',pages([22])).
et_source_paragraph('et_ocs_275_2025',1,'ANEXO I – TERMO DE REFERÊNCIA DO PREGÃO ELETRÔNICO Nº 018/2025 - BNDES').
et_source_item('et_ocs_275_2025',1,'preamble').
et_source_location('et_ocs_275_2025',1,pages([23])).
et_specification('et_ocs_275_2025',1,'red_hat_enterprise_linux_subscriptions_support','documented_item','ANEXO I – TERMO DE REFERÊNCIA DO PREGÃO ELETRÔNICO Nº 018/2025 - BNDES').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0001','preamble','ANEXO I – TERMO DE REFERÊNCIA DO PREGÃO ELETRÔNICO Nº 018/2025 - BNDES').
clause_of('c275_2025_et_0001','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0001','et_ocs_275_2025',paragraphs([1])).
et_provenance_page('c275_2025_et_0001','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',2,'1. OBJETO').
et_source_item('et_ocs_275_2025',2,'1').
et_source_location('et_ocs_275_2025',2,pages([23])).
et_specification('et_ocs_275_2025',2,'red_hat_enterprise_linux_subscriptions_support','documented_item','1. OBJETO').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0002','1','1. OBJETO').
clause_of('c275_2025_et_0002','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0002','et_ocs_275_2025',paragraphs([2])).
et_provenance_page('c275_2025_et_0002','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',3,'1.1. Contratação de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir, para atender às necessidades do BNDES, pelo período de 24 (vinte e quatro) meses, prorrogáveis até o limite de 60 (sessenta) meses, contados a partir da assinatura do CONTRATO.').
et_source_item('et_ocs_275_2025',3,'1.1').
et_source_location('et_ocs_275_2025',3,pages([23])).
et_specification('et_ocs_275_2025',3,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.1. Contratação de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir, para atender às necessidades do BNDES, pelo período de 24 (vinte e quatro) meses, prorrogáveis até o limite de 60 (sessenta) meses, contados a partir da assinatura do CONTRATO.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0003','1.1','1.1. Contratação de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir, para atender às necessidades do BNDES, pelo período de 24 (vinte e quatro) meses, prorrogáveis até o limite de 60 (sessenta) meses, contados a partir da assinatura do CONTRATO.').
clause_of('c275_2025_et_0003','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0003','et_ocs_275_2025',paragraphs([3])).
et_provenance_page('c275_2025_et_0003','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',4,'1.2. Para cada tipo de subscrição, serão licenciadas anualmente até a quantidade máxima de subscrições, garantindo o quantitativo mínimo abaixo: Item Código Tipo de Tipo de Resilient Qtd Qtd Subscrição Suporte Storage Máxima Mínima').
et_source_item('et_ocs_275_2025',4,'1.2').
et_source_location('et_ocs_275_2025',4,pages([23])).
et_specification('et_ocs_275_2025',4,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2. Para cada tipo de subscrição, serão licenciadas anualmente até a quantidade máxima de subscrições, garantindo o quantitativo mínimo abaixo: Item Código Tipo de Tipo de Resilient Qtd Qtd Subscrição Suporte Storage Máxima Mínima').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0004','1.2','1.2. Para cada tipo de subscrição, serão licenciadas anualmente até a quantidade máxima de subscrições, garantindo o quantitativo mínimo abaixo: Item Código Tipo de Tipo de Resilient Qtd Qtd Subscrição Suporte Storage Máxima Mínima').
clause_of('c275_2025_et_0004','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0004','et_ocs_275_2025',paragraphs([4])).
et_provenance_page('c275_2025_et_0004','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',5,'1.2.1. RH00021 Virtual Datacenter Premium Sim 7 10').
et_source_item('et_ocs_275_2025',5,'1.2.1').
et_source_location('et_ocs_275_2025',5,pages([23])).
et_specification('et_ocs_275_2025',5,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.1. RH00021 Virtual Datacenter Premium Sim 7 10').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0005','1.2.1','1.2.1. RH00021 Virtual Datacenter Premium Sim 7 10').
clause_of('c275_2025_et_0005','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0005','et_ocs_275_2025',paragraphs([5])).
et_provenance_page('c275_2025_et_0005','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',6,'1.2.2. RH00022 Virtual Datacenter Standard Sim 2 5').
et_source_item('et_ocs_275_2025',6,'1.2.2').
et_source_location('et_ocs_275_2025',6,pages([23])).
et_specification('et_ocs_275_2025',6,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.2. RH00022 Virtual Datacenter Standard Sim 2 5').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0006','1.2.2','1.2.2. RH00022 Virtual Datacenter Standard Sim 2 5').
clause_of('c275_2025_et_0006','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0006','et_ocs_275_2025',paragraphs([6])).
et_provenance_page('c275_2025_et_0006','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',7,'1.2.3. RH00006 Virtual Datacenter Premium Não 5 17').
et_source_item('et_ocs_275_2025',7,'1.2.3').
et_source_location('et_ocs_275_2025',7,pages([23])).
et_specification('et_ocs_275_2025',7,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.3. RH00006 Virtual Datacenter Premium Não 5 17').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0007','1.2.3','1.2.3. RH00006 Virtual Datacenter Premium Não 5 17').
clause_of('c275_2025_et_0007','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0007','et_ocs_275_2025',paragraphs([7])).
et_provenance_page('c275_2025_et_0007','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',8,'1.2.4. RH00007 Virtual Datacenter Standard Não 3 4 Virtual Datacenter').
et_source_item('et_ocs_275_2025',8,'1.2.4').
et_source_location('et_ocs_275_2025',8,pages([23])).
et_specification('et_ocs_275_2025',8,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.4. RH00007 Virtual Datacenter Standard Não 3 4 Virtual Datacenter').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0008','1.2.4','1.2.4. RH00007 Virtual Datacenter Standard Não 3 4 Virtual Datacenter').
clause_of('c275_2025_et_0008','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0008','et_ocs_275_2025',paragraphs([8])).
et_provenance_page('c275_2025_et_0008','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',9,'1.2.5. RH00767 Premium Não 3 6 for SAP Solutions Virtual Datacenter').
et_source_item('et_ocs_275_2025',9,'1.2.5').
et_source_location('et_ocs_275_2025',9,pages([23])).
et_specification('et_ocs_275_2025',9,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.5. RH00767 Premium Não 3 6 for SAP Solutions Virtual Datacenter').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0009','1.2.5','1.2.5. RH00767 Premium Não 3 6 for SAP Solutions Virtual Datacenter').
clause_of('c275_2025_et_0009','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0009','et_ocs_275_2025',paragraphs([9])).
et_provenance_page('c275_2025_et_0009','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',10,'1.2.6. RH00768 Standard Não 3 5 for SAP Solutions Physical/Virtual').
et_source_item('et_ocs_275_2025',10,'1.2.6').
et_source_location('et_ocs_275_2025',10,pages([23])).
et_specification('et_ocs_275_2025',10,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.6. RH00768 Standard Não 3 5 for SAP Solutions Physical/Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0010','1.2.6','1.2.6. RH00768 Standard Não 3 5 for SAP Solutions Physical/Virtual').
clause_of('c275_2025_et_0010','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0010','et_ocs_275_2025',paragraphs([10])).
et_provenance_page('c275_2025_et_0010','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',11,'1.2.7. RH00008 Premium Não 14 20 Nodes Physical/Virtual').
et_source_item('et_ocs_275_2025',11,'1.2.7').
et_source_location('et_ocs_275_2025',11,pages([23])).
et_specification('et_ocs_275_2025',11,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.7. RH00008 Premium Não 14 20 Nodes Physical/Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0011','1.2.7','1.2.7. RH00008 Premium Não 14 20 Nodes Physical/Virtual').
clause_of('c275_2025_et_0011','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0011','et_ocs_275_2025',paragraphs([11])).
et_provenance_page('c275_2025_et_0011','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',12,'1.2.8. RH00009 Standard Não 9 17 Nodes').
et_source_item('et_ocs_275_2025',12,'1.2.8').
et_source_location('et_ocs_275_2025',12,pages([23])).
et_specification('et_ocs_275_2025',12,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.8. RH00009 Standard Não 9 17 Nodes').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0012','1.2.8','1.2.8. RH00009 Standard Não 9 17 Nodes').
clause_of('c275_2025_et_0012','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0012','et_ocs_275_2025',paragraphs([12])).
et_provenance_page('c275_2025_et_0012','et_ocs_275_2025',pages([23])).
et_source_paragraph('et_ocs_275_2025',13,'2. DESCRIÇÃO DO OBJETO').
et_source_item('et_ocs_275_2025',13,'2').
et_source_location('et_ocs_275_2025',13,pages([24])).
et_specification('et_ocs_275_2025',13,'red_hat_enterprise_linux_subscriptions_support','documented_item','2. DESCRIÇÃO DO OBJETO').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0013','2','2. DESCRIÇÃO DO OBJETO').
clause_of('c275_2025_et_0013','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0013','et_ocs_275_2025',paragraphs([13])).
et_provenance_page('c275_2025_et_0013','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',14,'2.1. Subscrições').
et_source_item('et_ocs_275_2025',14,'2.1').
et_source_location('et_ocs_275_2025',14,pages([24])).
et_specification('et_ocs_275_2025',14,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1. Subscrições').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0014','2.1','2.1. Subscrições').
clause_of('c275_2025_et_0014','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0014','et_ocs_275_2025',paragraphs([14])).
et_provenance_page('c275_2025_et_0014','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',15,'2.1.1. As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights.').
et_source_item('et_ocs_275_2025',15,'2.1.1').
et_source_location('et_ocs_275_2025',15,pages([24])).
et_specification('et_ocs_275_2025',15,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.1. As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0015','2.1.1','2.1.1. As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights.').
clause_of('c275_2025_et_0015','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0015','et_ocs_275_2025',paragraphs([15])).
et_provenance_page('c275_2025_et_0015','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',16,'2.1.2. O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS.').
et_source_item('et_ocs_275_2025',16,'2.1.2').
et_source_location('et_ocs_275_2025',16,pages([24])).
et_specification('et_ocs_275_2025',16,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.2. O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0016','2.1.2','2.1.2. O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS.').
clause_of('c275_2025_et_0016','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0016','et_ocs_275_2025',paragraphs([16])).
et_provenance_page('c275_2025_et_0016','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',17,'2.1.3. As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que:').
et_source_item('et_ocs_275_2025',17,'2.1.3').
et_source_location('et_ocs_275_2025',17,pages([24])).
et_specification('et_ocs_275_2025',17,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.3. As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que:').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0017','2.1.3','2.1.3. As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que:').
clause_of('c275_2025_et_0017','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0017','et_ocs_275_2025',paragraphs([17])).
et_provenance_page('c275_2025_et_0017','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',18,'2.1.3.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
et_source_item('et_ocs_275_2025',18,'2.1.3.1').
et_source_location('et_ocs_275_2025',18,pages([24])).
et_specification('et_ocs_275_2025',18,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.3.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0018','2.1.3.1','2.1.3.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
clause_of('c275_2025_et_0018','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0018','et_ocs_275_2025',paragraphs([18])).
et_provenance_page('c275_2025_et_0018','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',19,'2.1.4. As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que:').
et_source_item('et_ocs_275_2025',19,'2.1.4').
et_source_location('et_ocs_275_2025',19,pages([24])).
et_specification('et_ocs_275_2025',19,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.4. As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que:').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0019','2.1.4','2.1.4. As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que:').
clause_of('c275_2025_et_0019','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0019','et_ocs_275_2025',paragraphs([19])).
et_provenance_page('c275_2025_et_0019','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',20,'2.1.4.1. No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
et_source_item('et_ocs_275_2025',20,'2.1.4.1').
et_source_location('et_ocs_275_2025',20,pages([24])).
et_specification('et_ocs_275_2025',20,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.4.1. No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0020','2.1.4.1','2.1.4.1. No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento;').
clause_of('c275_2025_et_0020','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0020','et_ocs_275_2025',paragraphs([20])).
et_provenance_page('c275_2025_et_0020','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',21,'2.1.4.2. No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e').
et_source_item('et_ocs_275_2025',21,'2.1.4.2').
et_source_location('et_ocs_275_2025',21,pages([24])).
et_specification('et_ocs_275_2025',21,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.4.2. No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0021','2.1.4.2','2.1.4.2. No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e').
clause_of('c275_2025_et_0021','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0021','et_ocs_275_2025',paragraphs([21])).
et_provenance_page('c275_2025_et_0021','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',22,'2.1.4.3. As subscrições devem ser elegíveis para o uso em Nuvem.').
et_source_item('et_ocs_275_2025',22,'2.1.4.3').
et_source_location('et_ocs_275_2025',22,pages([24])).
et_specification('et_ocs_275_2025',22,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.4.3. As subscrições devem ser elegíveis para o uso em Nuvem.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0022','2.1.4.3','2.1.4.3. As subscrições devem ser elegíveis para o uso em Nuvem.').
clause_of('c275_2025_et_0022','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0022','et_ocs_275_2025',paragraphs([22])).
et_provenance_page('c275_2025_et_0022','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',23,'2.1.5. As subscrições de serviço de atualização e suporte do tipo Virtual Datacenter for SAP Solutions devem permitir a execução e licenciamento de servidores virtuais utilizando RHEL versão 8 ou superior, com aplicações SAP, incluindo SAP Netweaver, SAP S/4 HANA e a base SAP HANA.').
et_source_item('et_ocs_275_2025',23,'2.1.5').
et_source_location('et_ocs_275_2025',23,pages([24])).
et_specification('et_ocs_275_2025',23,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.5. As subscrições de serviço de atualização e suporte do tipo Virtual Datacenter for SAP Solutions devem permitir a execução e licenciamento de servidores virtuais utilizando RHEL versão 8 ou superior, com aplicações SAP, incluindo SAP Netweaver, SAP S/4 HANA e a base SAP HANA.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0023','2.1.5','2.1.5. As subscrições de serviço de atualização e suporte do tipo Virtual Datacenter for SAP Solutions devem permitir a execução e licenciamento de servidores virtuais utilizando RHEL versão 8 ou superior, com aplicações SAP, incluindo SAP Netweaver, SAP S/4 HANA e a base SAP HANA.').
clause_of('c275_2025_et_0023','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0023','et_ocs_275_2025',paragraphs([23])).
et_provenance_page('c275_2025_et_0023','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',24,'2.1.5.1. As subscrições devem possuir o add-on smart management, conforme item 2.1.1.').
et_source_item('et_ocs_275_2025',24,'2.1.5.1').
et_source_location('et_ocs_275_2025',24,pages([24])).
et_specification('et_ocs_275_2025',24,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.5.1. As subscrições devem possuir o add-on smart management, conforme item 2.1.1.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0024','2.1.5.1','2.1.5.1. As subscrições devem possuir o add-on smart management, conforme item 2.1.1.').
clause_of('c275_2025_et_0024','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0024','et_ocs_275_2025',paragraphs([24])).
et_provenance_page('c275_2025_et_0024','et_ocs_275_2025',pages([24])).
et_source_paragraph('et_ocs_275_2025',25,'2.1.5.2. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
et_source_item('et_ocs_275_2025',25,'2.1.5.2').
et_source_location('et_ocs_275_2025',25,pages([24,25])).
et_specification('et_ocs_275_2025',25,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.5.2. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0025','2.1.5.2','2.1.5.2. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento.').
clause_of('c275_2025_et_0025','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0025','et_ocs_275_2025',paragraphs([25])).
et_provenance_page('c275_2025_et_0025','et_ocs_275_2025',pages([24,25])).
et_source_paragraph('et_ocs_275_2025',26,'2.1.6. As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 2.3 e Seção 4.').
et_source_item('et_ocs_275_2025',26,'2.1.6').
et_source_location('et_ocs_275_2025',26,pages([25])).
et_specification('et_ocs_275_2025',26,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.6. As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 2.3 e Seção 4.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0026','2.1.6','2.1.6. As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 2.3 e Seção 4.').
clause_of('c275_2025_et_0026','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0026','et_ocs_275_2025',paragraphs([26])).
et_provenance_page('c275_2025_et_0026','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',27,'2.1.7. As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores com acesso concorrente a armazenamento compartilhado. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability.').
et_source_item('et_ocs_275_2025',27,'2.1.7').
et_source_location('et_ocs_275_2025',27,pages([25])).
et_specification('et_ocs_275_2025',27,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.7. As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores com acesso concorrente a armazenamento compartilhado. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0027','2.1.7','2.1.7. As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores com acesso concorrente a armazenamento compartilhado. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability.').
clause_of('c275_2025_et_0027','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0027','et_ocs_275_2025',paragraphs([27])).
et_provenance_page('c275_2025_et_0027','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',28,'2.1.8. As subscrições com High Availability devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos High Availability.').
et_source_item('et_ocs_275_2025',28,'2.1.8').
et_source_location('et_ocs_275_2025',28,pages([25])).
et_specification('et_ocs_275_2025',28,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.8. As subscrições com High Availability devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos High Availability.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0028','2.1.8','2.1.8. As subscrições com High Availability devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos High Availability.').
clause_of('c275_2025_et_0028','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0028','et_ocs_275_2025',paragraphs([28])).
et_provenance_page('c275_2025_et_0028','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',29,'2.1.9. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
et_source_item('et_ocs_275_2025',29,'2.1.9').
et_source_location('et_ocs_275_2025',29,pages([25])).
et_specification('et_ocs_275_2025',29,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.9. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0029','2.1.9','2.1.9. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
clause_of('c275_2025_et_0029','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0029','et_ocs_275_2025',paragraphs([29])).
et_provenance_page('c275_2025_et_0029','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',30,'2.1.10.Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada.').
et_source_item('et_ocs_275_2025',30,'2.1.10').
et_source_location('et_ocs_275_2025',30,pages([25])).
et_specification('et_ocs_275_2025',30,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.10.Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0030','2.1.10','2.1.10.Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada.').
clause_of('c275_2025_et_0030','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0030','et_ocs_275_2025',paragraphs([30])).
et_provenance_page('c275_2025_et_0030','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',31,'2.1.11.A validade das subscrições a serem entregues deve iniciar imediatamente após o término da validade das subscrições que o BNDES possui, conforme a tabela abaixo: Item Código Tipo de Tipo de Resilient Término da Subscrição Suporte Storage validade (End Date)').
et_source_item('et_ocs_275_2025',31,'2.1.11').
et_source_location('et_ocs_275_2025',31,pages([25])).
et_specification('et_ocs_275_2025',31,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.1.11.A validade das subscrições a serem entregues deve iniciar imediatamente após o término da validade das subscrições que o BNDES possui, conforme a tabela abaixo: Item Código Tipo de Tipo de Resilient Término da Subscrição Suporte Storage validade (End Date)').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0031','2.1.11','2.1.11.A validade das subscrições a serem entregues deve iniciar imediatamente após o término da validade das subscrições que o BNDES possui, conforme a tabela abaixo: Item Código Tipo de Tipo de Resilient Término da Subscrição Suporte Storage validade (End Date)').
clause_of('c275_2025_et_0031','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0031','et_ocs_275_2025',paragraphs([31])).
et_provenance_page('c275_2025_et_0031','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',32,'1.2.1 RH00021 Virtual Datacenter Premium Sim 2025-07-28 03:59:59 UTC').
et_source_item('et_ocs_275_2025',32,'1.2.1').
et_source_location('et_ocs_275_2025',32,pages([25])).
et_specification('et_ocs_275_2025',32,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.1 RH00021 Virtual Datacenter Premium Sim 2025-07-28 03:59:59 UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0032','1.2.1','1.2.1 RH00021 Virtual Datacenter Premium Sim 2025-07-28 03:59:59 UTC').
clause_of('c275_2025_et_0032','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0032','et_ocs_275_2025',paragraphs([32])).
et_provenance_page('c275_2025_et_0032','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',33,'1.2.2 RH00022 Virtual Datacenter Standard Sim 2025-07-28 03:59:59 UTC').
et_source_item('et_ocs_275_2025',33,'1.2.2').
et_source_location('et_ocs_275_2025',33,pages([25])).
et_specification('et_ocs_275_2025',33,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.2 RH00022 Virtual Datacenter Standard Sim 2025-07-28 03:59:59 UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0033','1.2.2','1.2.2 RH00022 Virtual Datacenter Standard Sim 2025-07-28 03:59:59 UTC').
clause_of('c275_2025_et_0033','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0033','et_ocs_275_2025',paragraphs([33])).
et_provenance_page('c275_2025_et_0033','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',34,'1.2.3 RH00006 Virtual Datacenter Premium Não 2025-07-28 03:59:59 UTC').
et_source_item('et_ocs_275_2025',34,'1.2.3').
et_source_location('et_ocs_275_2025',34,pages([25])).
et_specification('et_ocs_275_2025',34,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.3 RH00006 Virtual Datacenter Premium Não 2025-07-28 03:59:59 UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0034','1.2.3','1.2.3 RH00006 Virtual Datacenter Premium Não 2025-07-28 03:59:59 UTC').
clause_of('c275_2025_et_0034','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0034','et_ocs_275_2025',paragraphs([34])).
et_provenance_page('c275_2025_et_0034','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',35,'1.2.4 RH00007 Virtual Datacenter Standard Não 2025-07-28 03:59:59 UTC').
et_source_item('et_ocs_275_2025',35,'1.2.4').
et_source_location('et_ocs_275_2025',35,pages([25])).
et_specification('et_ocs_275_2025',35,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.4 RH00007 Virtual Datacenter Standard Não 2025-07-28 03:59:59 UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0035','1.2.4','1.2.4 RH00007 Virtual Datacenter Standard Não 2025-07-28 03:59:59 UTC').
clause_of('c275_2025_et_0035','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0035','et_ocs_275_2025',paragraphs([35])).
et_provenance_page('c275_2025_et_0035','et_ocs_275_2025',pages([25])).
et_source_paragraph('et_ocs_275_2025',36,'1.2.5 RH00767 Virtual Datacenter Premium Não 2025-07-16 03:59:59 for SAP Solutions UTC').
et_source_item('et_ocs_275_2025',36,'1.2.5').
et_source_location('et_ocs_275_2025',36,pages([26])).
et_specification('et_ocs_275_2025',36,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.5 RH00767 Virtual Datacenter Premium Não 2025-07-16 03:59:59 for SAP Solutions UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0036','1.2.5','1.2.5 RH00767 Virtual Datacenter Premium Não 2025-07-16 03:59:59 for SAP Solutions UTC').
clause_of('c275_2025_et_0036','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0036','et_ocs_275_2025',paragraphs([36])).
et_provenance_page('c275_2025_et_0036','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',37,'1.2.6 RH00768 Virtual Datacenter Standard Não 2025-07-16 03:59:59 for SAP Solutions UTC').
et_source_item('et_ocs_275_2025',37,'1.2.6').
et_source_location('et_ocs_275_2025',37,pages([26])).
et_specification('et_ocs_275_2025',37,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.6 RH00768 Virtual Datacenter Standard Não 2025-07-16 03:59:59 for SAP Solutions UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0037','1.2.6','1.2.6 RH00768 Virtual Datacenter Standard Não 2025-07-16 03:59:59 for SAP Solutions UTC').
clause_of('c275_2025_et_0037','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0037','et_ocs_275_2025',paragraphs([37])).
et_provenance_page('c275_2025_et_0037','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',38,'1.2.7 RH00008 Physical/Virtual Premium Não 2025-07-28 03:59:59 Nodes UTC').
et_source_item('et_ocs_275_2025',38,'1.2.7').
et_source_location('et_ocs_275_2025',38,pages([26])).
et_specification('et_ocs_275_2025',38,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.7 RH00008 Physical/Virtual Premium Não 2025-07-28 03:59:59 Nodes UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0038','1.2.7','1.2.7 RH00008 Physical/Virtual Premium Não 2025-07-28 03:59:59 Nodes UTC').
clause_of('c275_2025_et_0038','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0038','et_ocs_275_2025',paragraphs([38])).
et_provenance_page('c275_2025_et_0038','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',39,'1.2.8 RH00009 Physical/Virtual Standard Não 2025-07-28 03:59:59 Nodes UTC').
et_source_item('et_ocs_275_2025',39,'1.2.8').
et_source_location('et_ocs_275_2025',39,pages([26])).
et_specification('et_ocs_275_2025',39,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.8 RH00009 Physical/Virtual Standard Não 2025-07-28 03:59:59 Nodes UTC').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0039','1.2.8','1.2.8 RH00009 Physical/Virtual Standard Não 2025-07-28 03:59:59 Nodes UTC').
clause_of('c275_2025_et_0039','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0039','et_ocs_275_2025',paragraphs([39])).
et_provenance_page('c275_2025_et_0039','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',40,'2.2. Datacenter Alternativo').
et_source_item('et_ocs_275_2025',40,'2.2').
et_source_location('et_ocs_275_2025',40,pages([26])).
et_specification('et_ocs_275_2025',40,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2. Datacenter Alternativo').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0040','2.2','2.2. Datacenter Alternativo').
clause_of('c275_2025_et_0040','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0040','et_ocs_275_2025',paragraphs([40])).
et_provenance_page('c275_2025_et_0040','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',41,'2.2.1. Para promover a continuidade dos serviços de TI, o BNDES possui um data center alternativo. No data center alternativo, os servidores físicos estão disponíveis para uso por soluções de alta disponibilidade, contingência e teste de simulação de contingência.').
et_source_item('et_ocs_275_2025',41,'2.2.1').
et_source_location('et_ocs_275_2025',41,pages([26])).
et_specification('et_ocs_275_2025',41,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2.1. Para promover a continuidade dos serviços de TI, o BNDES possui um data center alternativo. No data center alternativo, os servidores físicos estão disponíveis para uso por soluções de alta disponibilidade, contingência e teste de simulação de contingência.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0041','2.2.1','2.2.1. Para promover a continuidade dos serviços de TI, o BNDES possui um data center alternativo. No data center alternativo, os servidores físicos estão disponíveis para uso por soluções de alta disponibilidade, contingência e teste de simulação de contingência.').
clause_of('c275_2025_et_0041','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0041','et_ocs_275_2025',paragraphs([41])).
et_provenance_page('c275_2025_et_0041','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',42,'2.2.2. No uso por soluções de alta disponibilidade, as máquinas virtuais permanecem ativas, como integrantes de um nó da solução, e são licenciadas da mesma forma que as demais que estão no data center principal.').
et_source_item('et_ocs_275_2025',42,'2.2.2').
et_source_location('et_ocs_275_2025',42,pages([26])).
et_specification('et_ocs_275_2025',42,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2.2. No uso por soluções de alta disponibilidade, as máquinas virtuais permanecem ativas, como integrantes de um nó da solução, e são licenciadas da mesma forma que as demais que estão no data center principal.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0042','2.2.2','2.2.2. No uso por soluções de alta disponibilidade, as máquinas virtuais permanecem ativas, como integrantes de um nó da solução, e são licenciadas da mesma forma que as demais que estão no data center principal.').
clause_of('c275_2025_et_0042','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0042','et_ocs_275_2025',paragraphs([42])).
et_provenance_page('c275_2025_et_0042','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',43,'2.2.3. Nos casos de contingência ou teste de simulação de contingência, ocorre a indisponibilidade dos recursos de TI do data center principal, momento em que os serviços que normalmente executam no datacenter principal podem ser ativados no data center alternativo.').
et_source_item('et_ocs_275_2025',43,'2.2.3').
et_source_location('et_ocs_275_2025',43,pages([26])).
et_specification('et_ocs_275_2025',43,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2.3. Nos casos de contingência ou teste de simulação de contingência, ocorre a indisponibilidade dos recursos de TI do data center principal, momento em que os serviços que normalmente executam no datacenter principal podem ser ativados no data center alternativo.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0043','2.2.3','2.2.3. Nos casos de contingência ou teste de simulação de contingência, ocorre a indisponibilidade dos recursos de TI do data center principal, momento em que os serviços que normalmente executam no datacenter principal podem ser ativados no data center alternativo.').
clause_of('c275_2025_et_0043','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0043','et_ocs_275_2025',paragraphs([43])).
et_provenance_page('c275_2025_et_0043','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',44,'2.2.4. Os servidores físicos que utilizam o RHEL podem ser desativados no data center principal e ativados em outro hardware no data center alternativo, assim como as máquinas virtuais podem ser migradas para processamento em servidores hospedeiros (hosts) localizados no data center alternativo.').
et_source_item('et_ocs_275_2025',44,'2.2.4').
et_source_location('et_ocs_275_2025',44,pages([26])).
et_specification('et_ocs_275_2025',44,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2.4. Os servidores físicos que utilizam o RHEL podem ser desativados no data center principal e ativados em outro hardware no data center alternativo, assim como as máquinas virtuais podem ser migradas para processamento em servidores hospedeiros (hosts) localizados no data center alternativo.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0044','2.2.4','2.2.4. Os servidores físicos que utilizam o RHEL podem ser desativados no data center principal e ativados em outro hardware no data center alternativo, assim como as máquinas virtuais podem ser migradas para processamento em servidores hospedeiros (hosts) localizados no data center alternativo.').
clause_of('c275_2025_et_0044','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0044','et_ocs_275_2025',paragraphs([44])).
et_provenance_page('c275_2025_et_0044','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',45,'2.2.5. Anualmente são realizados testes de ativação dos servidores físicos e virtuais no datacenter alternativo para simulação de contingência.').
et_source_item('et_ocs_275_2025',45,'2.2.5').
et_source_location('et_ocs_275_2025',45,pages([26])).
et_specification('et_ocs_275_2025',45,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2.5. Anualmente são realizados testes de ativação dos servidores físicos e virtuais no datacenter alternativo para simulação de contingência.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0045','2.2.5','2.2.5. Anualmente são realizados testes de ativação dos servidores físicos e virtuais no datacenter alternativo para simulação de contingência.').
clause_of('c275_2025_et_0045','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0045','et_ocs_275_2025',paragraphs([45])).
et_provenance_page('c275_2025_et_0045','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',46,'2.2.6. As subscrições adquiridas para os servidores físicos e para os servidores hospedeiros de máquinas virtuais devem permitir o licenciamento do processamento, em situação de contingência e execução de testes, em outro hardware localizado no data center alternativo, sem custo adicional.').
et_source_item('et_ocs_275_2025',46,'2.2.6').
et_source_location('et_ocs_275_2025',46,pages([26])).
et_specification('et_ocs_275_2025',46,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2.6. As subscrições adquiridas para os servidores físicos e para os servidores hospedeiros de máquinas virtuais devem permitir o licenciamento do processamento, em situação de contingência e execução de testes, em outro hardware localizado no data center alternativo, sem custo adicional.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0046','2.2.6','2.2.6. As subscrições adquiridas para os servidores físicos e para os servidores hospedeiros de máquinas virtuais devem permitir o licenciamento do processamento, em situação de contingência e execução de testes, em outro hardware localizado no data center alternativo, sem custo adicional.').
clause_of('c275_2025_et_0046','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0046','et_ocs_275_2025',paragraphs([46])).
et_provenance_page('c275_2025_et_0046','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',47,'2.2.7. O quantitativo de subscrições contratadas já inclui subscrições necessárias para a processamento de máquinas virtuais que permanecem ativas no data center alternativo, como parte de soluções de alta disponibilidade.').
et_source_item('et_ocs_275_2025',47,'2.2.7').
et_source_location('et_ocs_275_2025',47,pages([26])).
et_specification('et_ocs_275_2025',47,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.2.7. O quantitativo de subscrições contratadas já inclui subscrições necessárias para a processamento de máquinas virtuais que permanecem ativas no data center alternativo, como parte de soluções de alta disponibilidade.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0047','2.2.7','2.2.7. O quantitativo de subscrições contratadas já inclui subscrições necessárias para a processamento de máquinas virtuais que permanecem ativas no data center alternativo, como parte de soluções de alta disponibilidade.').
clause_of('c275_2025_et_0047','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0047','et_ocs_275_2025',paragraphs([47])).
et_provenance_page('c275_2025_et_0047','et_ocs_275_2025',pages([26])).
et_source_paragraph('et_ocs_275_2025',48,'2.3. Serviço de Suporte Técnico e Atualização').
et_source_item('et_ocs_275_2025',48,'2.3').
et_source_location('et_ocs_275_2025',48,pages([27])).
et_specification('et_ocs_275_2025',48,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3. Serviço de Suporte Técnico e Atualização').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0048','2.3','2.3. Serviço de Suporte Técnico e Atualização').
clause_of('c275_2025_et_0048','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0048','et_ocs_275_2025',paragraphs([48])).
et_provenance_page('c275_2025_et_0048','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',49,'2.3.1. A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
et_source_item('et_ocs_275_2025',49,'2.3.1').
et_source_location('et_ocs_275_2025',49,pages([27])).
et_specification('et_ocs_275_2025',49,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.1. A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0049','2.3.1','2.3.1. A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
clause_of('c275_2025_et_0049','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0049','et_ocs_275_2025',paragraphs([49])).
et_provenance_page('c275_2025_et_0049','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',50,'2.3.2. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium.').
et_source_item('et_ocs_275_2025',50,'2.3.2').
et_source_location('et_ocs_275_2025',50,pages([27])).
et_specification('et_ocs_275_2025',50,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.2. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0050','2.3.2','2.3.2. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium.').
clause_of('c275_2025_et_0050','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0050','et_ocs_275_2025',paragraphs([50])).
et_provenance_page('c275_2025_et_0050','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',51,'2.3.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard.').
et_source_item('et_ocs_275_2025',51,'2.3.3').
et_source_location('et_ocs_275_2025',51,pages([27])).
et_specification('et_ocs_275_2025',51,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0051','2.3.3','2.3.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard.').
clause_of('c275_2025_et_0051','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0051','et_ocs_275_2025',paragraphs([51])).
et_provenance_page('c275_2025_et_0051','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',52,'2.3.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
et_source_item('et_ocs_275_2025',52,'2.3.4').
et_source_location('et_ocs_275_2025',52,pages([27])).
et_specification('et_ocs_275_2025',52,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0052','2.3.4','2.3.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of('c275_2025_et_0052','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0052','et_ocs_275_2025',paragraphs([52])).
et_provenance_page('c275_2025_et_0052','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',53,'2.3.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
et_source_item('et_ocs_275_2025',53,'2.3.5').
et_source_location('et_ocs_275_2025',53,pages([27])).
et_specification('et_ocs_275_2025',53,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0053','2.3.5','2.3.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software:').
clause_of('c275_2025_et_0053','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0053','et_ocs_275_2025',paragraphs([53])).
et_provenance_page('c275_2025_et_0053','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',54,'2.3.5.1. Resolução de incidentes e problemas;').
et_source_item('et_ocs_275_2025',54,'2.3.5.1').
et_source_location('et_ocs_275_2025',54,pages([27])).
et_specification('et_ocs_275_2025',54,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.5.1. Resolução de incidentes e problemas;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0054','2.3.5.1','2.3.5.1. Resolução de incidentes e problemas;').
clause_of('c275_2025_et_0054','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0054','et_ocs_275_2025',paragraphs([54])).
et_provenance_page('c275_2025_et_0054','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',55,'2.3.5.2. Resolução de problemas de desempenho;').
et_source_item('et_ocs_275_2025',55,'2.3.5.2').
et_source_location('et_ocs_275_2025',55,pages([27])).
et_specification('et_ocs_275_2025',55,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.5.2. Resolução de problemas de desempenho;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0055','2.3.5.2','2.3.5.2. Resolução de problemas de desempenho;').
clause_of('c275_2025_et_0055','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0055','et_ocs_275_2025',paragraphs([55])).
et_provenance_page('c275_2025_et_0055','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',56,'2.3.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
et_source_item('et_ocs_275_2025',56,'2.3.5.3').
et_source_location('et_ocs_275_2025',56,pages([27])).
et_specification('et_ocs_275_2025',56,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0056','2.3.5.3','2.3.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
clause_of('c275_2025_et_0056','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0056','et_ocs_275_2025',paragraphs([56])).
et_provenance_page('c275_2025_et_0056','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',57,'2.3.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
et_source_item('et_ocs_275_2025',57,'2.3.5.4').
et_source_location('et_ocs_275_2025',57,pages([27])).
et_specification('et_ocs_275_2025',57,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0057','2.3.5.4','2.3.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
clause_of('c275_2025_et_0057','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0057','et_ocs_275_2025',paragraphs([57])).
et_provenance_page('c275_2025_et_0057','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',58,'2.3.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
et_source_item('et_ocs_275_2025',58,'2.3.5.5').
et_source_location('et_ocs_275_2025',58,pages([27])).
et_specification('et_ocs_275_2025',58,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0058','2.3.5.5','2.3.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante;').
clause_of('c275_2025_et_0058','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0058','et_ocs_275_2025',paragraphs([58])).
et_provenance_page('c275_2025_et_0058','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',59,'2.3.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
et_source_item('et_ocs_275_2025',59,'2.3.5.6').
et_source_location('et_ocs_275_2025',59,pages([27])).
et_specification('et_ocs_275_2025',59,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0059','2.3.5.6','2.3.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
clause_of('c275_2025_et_0059','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0059','et_ocs_275_2025',paragraphs([59])).
et_provenance_page('c275_2025_et_0059','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',60,'2.3.6. O atendimento deverá ser prestado em idioma português do Brasil ou inglês.').
et_source_item('et_ocs_275_2025',60,'2.3.6').
et_source_location('et_ocs_275_2025',60,pages([27])).
et_specification('et_ocs_275_2025',60,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.6. O atendimento deverá ser prestado em idioma português do Brasil ou inglês.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0060','2.3.6','2.3.6. O atendimento deverá ser prestado em idioma português do Brasil ou inglês.').
clause_of('c275_2025_et_0060','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0060','et_ocs_275_2025',paragraphs([60])).
et_provenance_page('c275_2025_et_0060','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',61,'2.3.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
et_source_item('et_ocs_275_2025',61,'2.3.7').
et_source_location('et_ocs_275_2025',61,pages([27])).
et_specification('et_ocs_275_2025',61,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0061','2.3.7','2.3.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c275_2025_et_0061','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0061','et_ocs_275_2025',paragraphs([61])).
et_provenance_page('c275_2025_et_0061','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',62,'2.3.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
et_source_item('et_ocs_275_2025',62,'2.3.8').
et_source_location('et_ocs_275_2025',62,pages([27])).
et_specification('et_ocs_275_2025',62,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0062','2.3.8','2.3.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
clause_of('c275_2025_et_0062','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0062','et_ocs_275_2025',paragraphs([62])).
et_provenance_page('c275_2025_et_0062','et_ocs_275_2025',pages([27])).
et_source_paragraph('et_ocs_275_2025',63,'2.3.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
et_source_item('et_ocs_275_2025',63,'2.3.9').
et_source_location('et_ocs_275_2025',63,pages([28])).
et_specification('et_ocs_275_2025',63,'red_hat_enterprise_linux_subscriptions_support','documented_item','2.3.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0063','2.3.9','2.3.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of('c275_2025_et_0063','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0063','et_ocs_275_2025',paragraphs([63])).
et_provenance_page('c275_2025_et_0063','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',64,'3. VIGÊNCIA, PRAZOS E CONDIÇÕES DE ENTREGA').
et_source_item('et_ocs_275_2025',64,'3').
et_source_location('et_ocs_275_2025',64,pages([28])).
et_specification('et_ocs_275_2025',64,'red_hat_enterprise_linux_subscriptions_support','documented_item','3. VIGÊNCIA, PRAZOS E CONDIÇÕES DE ENTREGA').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0064','3','3. VIGÊNCIA, PRAZOS E CONDIÇÕES DE ENTREGA').
clause_of('c275_2025_et_0064','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0064','et_ocs_275_2025',paragraphs([64])).
et_provenance_page('c275_2025_et_0064','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',65,'3.1. A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 16/07/2025, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses.').
et_source_item('et_ocs_275_2025',65,'3.1').
et_source_location('et_ocs_275_2025',65,pages([28])).
et_specification('et_ocs_275_2025',65,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.1. A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 16/07/2025, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0065','3.1','3.1. A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 16/07/2025, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses.').
clause_of('c275_2025_et_0065','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0065','et_ocs_275_2025',paragraphs([65])).
et_provenance_page('c275_2025_et_0065','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',66,'3.2. O BNDES informará à contratada anualmente a quantidade de subscrições, de cada tipo, necessárias para ativação, respeitando os quantitativos mínimos e máximos,').
et_source_item('et_ocs_275_2025',66,'3.2').
et_source_location('et_ocs_275_2025',66,pages([28])).
et_specification('et_ocs_275_2025',66,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.2. O BNDES informará à contratada anualmente a quantidade de subscrições, de cada tipo, necessárias para ativação, respeitando os quantitativos mínimos e máximos,').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0066','3.2','3.2. O BNDES informará à contratada anualmente a quantidade de subscrições, de cada tipo, necessárias para ativação, respeitando os quantitativos mínimos e máximos,').
clause_of('c275_2025_et_0066','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0066','et_ocs_275_2025',paragraphs([66])).
et_provenance_page('c275_2025_et_0066','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',67,'3.3. As subscrições devem ser ativadas de modo que não ocorra a descontinuidade ou sobreposição em relação àquelas fornecidas no ano anterior.').
et_source_item('et_ocs_275_2025',67,'3.3').
et_source_location('et_ocs_275_2025',67,pages([28])).
et_specification('et_ocs_275_2025',67,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.3. As subscrições devem ser ativadas de modo que não ocorra a descontinuidade ou sobreposição em relação àquelas fornecidas no ano anterior.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0067','3.3','3.3. As subscrições devem ser ativadas de modo que não ocorra a descontinuidade ou sobreposição em relação àquelas fornecidas no ano anterior.').
clause_of('c275_2025_et_0067','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0067','et_ocs_275_2025',paragraphs([67])).
et_provenance_page('c275_2025_et_0067','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',68,'3.4. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES.').
et_source_item('et_ocs_275_2025',68,'3.4').
et_source_location('et_ocs_275_2025',68,pages([28])).
et_specification('et_ocs_275_2025',68,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.4. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0068','3.4','3.4. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES.').
clause_of('c275_2025_et_0068','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0068','et_ocs_275_2025',paragraphs([68])).
et_provenance_page('c275_2025_et_0068','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',69,'3.5. Após a comprovação da ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições em até 5 (cinco) dias úteis.').
et_source_item('et_ocs_275_2025',69,'3.5').
et_source_location('et_ocs_275_2025',69,pages([28])).
et_specification('et_ocs_275_2025',69,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.5. Após a comprovação da ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições em até 5 (cinco) dias úteis.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0069','3.5','3.5. Após a comprovação da ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições em até 5 (cinco) dias úteis.').
clause_of('c275_2025_et_0069','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0069','et_ocs_275_2025',paragraphs([69])).
et_provenance_page('c275_2025_et_0069','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',70,'3.6. Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
et_source_item('et_ocs_275_2025',70,'3.6').
et_source_location('et_ocs_275_2025',70,pages([28])).
et_specification('et_ocs_275_2025',70,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.6. Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0070','3.6','3.6. Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES.').
clause_of('c275_2025_et_0070','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0070','et_ocs_275_2025',paragraphs([70])).
et_provenance_page('c275_2025_et_0070','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',71,'3.7. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo.').
et_source_item('et_ocs_275_2025',71,'3.7').
et_source_location('et_ocs_275_2025',71,pages([28])).
et_specification('et_ocs_275_2025',71,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.7. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0071','3.7','3.7. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo.').
clause_of('c275_2025_et_0071','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0071','et_ocs_275_2025',paragraphs([71])).
et_provenance_page('c275_2025_et_0071','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',72,'3.8. Esta comprovação deverá ser emitida anualmente, dentro do período de vigência do serviço de atualização e suporte do sistema operacional RHEL.').
et_source_item('et_ocs_275_2025',72,'3.8').
et_source_location('et_ocs_275_2025',72,pages([28])).
et_specification('et_ocs_275_2025',72,'red_hat_enterprise_linux_subscriptions_support','documented_item','3.8. Esta comprovação deverá ser emitida anualmente, dentro do período de vigência do serviço de atualização e suporte do sistema operacional RHEL.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0072','3.8','3.8. Esta comprovação deverá ser emitida anualmente, dentro do período de vigência do serviço de atualização e suporte do sistema operacional RHEL.').
clause_of('c275_2025_et_0072','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0072','et_ocs_275_2025',paragraphs([72])).
et_provenance_page('c275_2025_et_0072','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',73,'4. ACORDO DE NÍVEL DE SERVIÇO').
et_source_item('et_ocs_275_2025',73,'4').
et_source_location('et_ocs_275_2025',73,pages([28])).
et_specification('et_ocs_275_2025',73,'red_hat_enterprise_linux_subscriptions_support','documented_item','4. ACORDO DE NÍVEL DE SERVIÇO').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0073','4','4. ACORDO DE NÍVEL DE SERVIÇO').
clause_of('c275_2025_et_0073','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0073','et_ocs_275_2025',paragraphs([73])).
et_provenance_page('c275_2025_et_0073','et_ocs_275_2025',pages([28])).
et_source_paragraph('et_ocs_275_2025',74,'4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa.').
et_source_item('et_ocs_275_2025',74,'4.1').
et_source_location('et_ocs_275_2025',74,pages([28,29])).
et_specification('et_ocs_275_2025',74,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0074','4.1','4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa.').
clause_of('c275_2025_et_0074','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0074','et_ocs_275_2025',paragraphs([74])).
et_provenance_page('c275_2025_et_0074','et_ocs_275_2025',pages([28,29])).
et_source_paragraph('et_ocs_275_2025',75,'4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas').
et_source_item('et_ocs_275_2025',75,'4.2').
et_source_location('et_ocs_275_2025',75,pages([29])).
et_specification('et_ocs_275_2025',75,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0075','4.2','4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas').
clause_of('c275_2025_et_0075','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0075','et_ocs_275_2025',paragraphs([75])).
et_provenance_page('c275_2025_et_0075','et_ocs_275_2025',pages([29])).
et_source_paragraph('et_ocs_275_2025',76,'4.3. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias').
et_source_item('et_ocs_275_2025',76,'4.3').
et_source_location('et_ocs_275_2025',76,pages([30])).
et_specification('et_ocs_275_2025',76,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.3. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0076','4.3','4.3. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias').
clause_of('c275_2025_et_0076','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0076','et_ocs_275_2025',paragraphs([76])).
et_provenance_page('c275_2025_et_0076','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',77,'4.4. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
et_source_item('et_ocs_275_2025',77,'4.4').
et_source_location('et_ocs_275_2025',77,pages([30])).
et_specification('et_ocs_275_2025',77,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.4. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0077','4.4','4.4. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados.').
clause_of('c275_2025_et_0077','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0077','et_ocs_275_2025',paragraphs([77])).
et_provenance_page('c275_2025_et_0077','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',78,'4.5. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte. Neste regime, 1 dia equivale a 9 horas, correndo apenas dentro do intervalo de horário definido.').
et_source_item('et_ocs_275_2025',78,'4.5').
et_source_location('et_ocs_275_2025',78,pages([30])).
et_specification('et_ocs_275_2025',78,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.5. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte. Neste regime, 1 dia equivale a 9 horas, correndo apenas dentro do intervalo de horário definido.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0078','4.5','4.5. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte. Neste regime, 1 dia equivale a 9 horas, correndo apenas dentro do intervalo de horário definido.').
clause_of('c275_2025_et_0078','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0078','et_ocs_275_2025',paragraphs([78])).
et_provenance_page('c275_2025_et_0078','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',79,'4.6. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
et_source_item('et_ocs_275_2025',79,'4.6').
et_source_location('et_ocs_275_2025',79,pages([30])).
et_specification('et_ocs_275_2025',79,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.6. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0079','4.6','4.6. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados.').
clause_of('c275_2025_et_0079','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0079','et_ocs_275_2025',paragraphs([79])).
et_provenance_page('c275_2025_et_0079','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',80,'4.6.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
et_source_item('et_ocs_275_2025',80,'4.6.1').
et_source_location('et_ocs_275_2025',80,pages([30])).
et_specification('et_ocs_275_2025',80,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.6.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0080','4.6.1','4.6.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico.').
clause_of('c275_2025_et_0080','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0080','et_ocs_275_2025',paragraphs([80])).
et_provenance_page('c275_2025_et_0080','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',81,'4.6.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES.').
et_source_item('et_ocs_275_2025',81,'4.6.2').
et_source_location('et_ocs_275_2025',81,pages([30])).
et_specification('et_ocs_275_2025',81,'red_hat_enterprise_linux_subscriptions_support','documented_item','4.6.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0081','4.6.2','4.6.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES.').
clause_of('c275_2025_et_0081','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0081','et_ocs_275_2025',paragraphs([81])).
et_provenance_page('c275_2025_et_0081','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',82,'5. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_275_2025',82,'5').
et_source_location('et_ocs_275_2025',82,pages([30])).
et_specification('et_ocs_275_2025',82,'red_hat_enterprise_linux_subscriptions_support','documented_item','5. CONDIÇÕES DE PAGAMENTO').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0082','5','5. CONDIÇÕES DE PAGAMENTO').
clause_of('c275_2025_et_0082','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0082','et_ocs_275_2025',paragraphs([82])).
et_provenance_page('c275_2025_et_0082','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',83,'5.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo:').
et_source_item('et_ocs_275_2025',83,'5.1').
et_source_location('et_ocs_275_2025',83,pages([30])).
et_specification('et_ocs_275_2025',83,'red_hat_enterprise_linux_subscriptions_support','documented_item','5.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo:').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0083','5.1','5.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo:').
clause_of('c275_2025_et_0083','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0083','et_ocs_275_2025',paragraphs([83])).
et_provenance_page('c275_2025_et_0083','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',84,'5.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
et_source_item('et_ocs_275_2025',84,'5.1.1').
et_source_location('et_ocs_275_2025',84,pages([30])).
et_specification('et_ocs_275_2025',84,'red_hat_enterprise_linux_subscriptions_support','documented_item','5.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0084','5.1.1','5.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
clause_of('c275_2025_et_0084','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0084','et_ocs_275_2025',paragraphs([84])).
et_provenance_page('c275_2025_et_0084','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',85,'5.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES.').
et_source_item('et_ocs_275_2025',85,'5.1.2').
et_source_location('et_ocs_275_2025',85,pages([30])).
et_specification('et_ocs_275_2025',85,'red_hat_enterprise_linux_subscriptions_support','documented_item','5.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0085','5.1.2','5.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES.').
clause_of('c275_2025_et_0085','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0085','et_ocs_275_2025',paragraphs([85])).
et_provenance_page('c275_2025_et_0085','et_ocs_275_2025',pages([30])).
et_source_paragraph('et_ocs_275_2025',86,'5.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
et_source_item('et_ocs_275_2025',86,'5.2').
et_source_location('et_ocs_275_2025',86,pages([31])).
et_specification('et_ocs_275_2025',86,'red_hat_enterprise_linux_subscriptions_support','documented_item','5.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0086','5.2','5.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA.').
clause_of('c275_2025_et_0086','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0086','et_ocs_275_2025',paragraphs([86])).
et_provenance_page('c275_2025_et_0086','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',87,'5.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
et_source_item('et_ocs_275_2025',87,'5.3').
et_source_location('et_ocs_275_2025',87,pages([31])).
et_specification('et_ocs_275_2025',87,'red_hat_enterprise_linux_subscriptions_support','documented_item','5.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0087','5.3','5.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
clause_of('c275_2025_et_0087','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0087','et_ocs_275_2025',paragraphs([87])).
et_provenance_page('c275_2025_et_0087','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',88,'6. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_275_2025',88,'6').
et_source_location('et_ocs_275_2025',88,pages([31])).
et_specification('et_ocs_275_2025',88,'red_hat_enterprise_linux_subscriptions_support','documented_item','6. AJUSTES DE PAGAMENTO').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0088','6','6. AJUSTES DE PAGAMENTO').
clause_of('c275_2025_et_0088','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0088','et_ocs_275_2025',paragraphs([88])).
et_provenance_page('c275_2025_et_0088','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',89,'6.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira:').
et_source_item('et_ocs_275_2025',89,'6.1').
et_source_location('et_ocs_275_2025',89,pages([31])).
et_specification('et_ocs_275_2025',89,'red_hat_enterprise_linux_subscriptions_support','documented_item','6.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira:').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0089','6.1','6.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira:').
clause_of('c275_2025_et_0089','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0089','et_ocs_275_2025',paragraphs([89])).
et_provenance_page('c275_2025_et_0089','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',90,'6.1.1. Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 0,5% sobre o valor da fatura anual correspondente;').
et_source_item('et_ocs_275_2025',90,'6.1.1').
et_source_location('et_ocs_275_2025',90,pages([31])).
et_specification('et_ocs_275_2025',90,'red_hat_enterprise_linux_subscriptions_support','documented_item','6.1.1. Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 0,5% sobre o valor da fatura anual correspondente;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0090','6.1.1','6.1.1. Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 0,5% sobre o valor da fatura anual correspondente;').
clause_of('c275_2025_et_0090','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0090','et_ocs_275_2025',paragraphs([90])).
et_provenance_page('c275_2025_et_0090','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',91,'6.1.2. Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,05% sobre o valor anual correspondente;').
et_source_item('et_ocs_275_2025',91,'6.1.2').
et_source_location('et_ocs_275_2025',91,pages([31])).
et_specification('et_ocs_275_2025',91,'red_hat_enterprise_linux_subscriptions_support','documented_item','6.1.2. Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,05% sobre o valor anual correspondente;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0091','6.1.2','6.1.2. Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,05% sobre o valor anual correspondente;').
clause_of('c275_2025_et_0091','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0091','et_ocs_275_2025',paragraphs([91])).
et_provenance_page('c275_2025_et_0091','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',92,'6.1.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
et_source_item('et_ocs_275_2025',92,'6.1.3').
et_source_location('et_ocs_275_2025',92,pages([31])).
et_specification('et_ocs_275_2025',92,'red_hat_enterprise_linux_subscriptions_support','documented_item','6.1.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0092','6.1.3','6.1.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1').
clause_of('c275_2025_et_0092','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0092','et_ocs_275_2025',paragraphs([92])).
et_provenance_page('c275_2025_et_0092','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',93,'6.1.4. Caso os ajustes no valor anual ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7.').
et_source_item('et_ocs_275_2025',93,'6.1.4').
et_source_location('et_ocs_275_2025',93,pages([31])).
et_specification('et_ocs_275_2025',93,'red_hat_enterprise_linux_subscriptions_support','documented_item','6.1.4. Caso os ajustes no valor anual ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0093','6.1.4','6.1.4. Caso os ajustes no valor anual ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7.').
clause_of('c275_2025_et_0093','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0093','et_ocs_275_2025',paragraphs([93])).
et_provenance_page('c275_2025_et_0093','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',94,'6.2. Os ajustes calculados no item 6.1 serão aplicados sobre o valor da fatura anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
et_source_item('et_ocs_275_2025',94,'6.2').
et_source_location('et_ocs_275_2025',94,pages([31])).
et_specification('et_ocs_275_2025',94,'red_hat_enterprise_linux_subscriptions_support','documented_item','6.2. Os ajustes calculados no item 6.1 serão aplicados sobre o valor da fatura anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0094','6.2','6.2. Os ajustes calculados no item 6.1 serão aplicados sobre o valor da fatura anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço.').
clause_of('c275_2025_et_0094','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0094','et_ocs_275_2025',paragraphs([94])).
et_provenance_page('c275_2025_et_0094','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',95,'6.3. Após o pagamento correspondente ao último período de 1 ano, na ausência de pagamento posterior, a CONTRATADA estará sujeita a penalidade descrita no item 7.1.3, sem prejuízo para a aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 6.1.').
et_source_item('et_ocs_275_2025',95,'6.3').
et_source_location('et_ocs_275_2025',95,pages([31])).
et_specification('et_ocs_275_2025',95,'red_hat_enterprise_linux_subscriptions_support','documented_item','6.3. Após o pagamento correspondente ao último período de 1 ano, na ausência de pagamento posterior, a CONTRATADA estará sujeita a penalidade descrita no item 7.1.3, sem prejuízo para a aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 6.1.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0095','6.3','6.3. Após o pagamento correspondente ao último período de 1 ano, na ausência de pagamento posterior, a CONTRATADA estará sujeita a penalidade descrita no item 7.1.3, sem prejuízo para a aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 6.1.').
clause_of('c275_2025_et_0095','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0095','et_ocs_275_2025',paragraphs([95])).
et_provenance_page('c275_2025_et_0095','et_ocs_275_2025',pages([31])).
et_source_paragraph('et_ocs_275_2025',96,'7. PENALIDADES').
et_source_item('et_ocs_275_2025',96,'7').
et_source_location('et_ocs_275_2025',96,pages([32])).
et_specification('et_ocs_275_2025',96,'red_hat_enterprise_linux_subscriptions_support','documented_item','7. PENALIDADES').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0096','7','7. PENALIDADES').
clause_of('c275_2025_et_0096','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0096','et_ocs_275_2025',paragraphs([96])).
et_provenance_page('c275_2025_et_0096','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',97,'7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_275_2025',97,'7.1').
et_source_location('et_ocs_275_2025',97,pages([32])).
et_specification('et_ocs_275_2025',97,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0097','7.1','7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c275_2025_et_0097','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0097','et_ocs_275_2025',paragraphs([97])).
et_provenance_page('c275_2025_et_0097','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',98,'7.1.1. Advertência;').
et_source_item('et_ocs_275_2025',98,'7.1.1').
et_source_location('et_ocs_275_2025',98,pages([32])).
et_specification('et_ocs_275_2025',98,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.1.1. Advertência;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0098','7.1.1','7.1.1. Advertência;').
clause_of('c275_2025_et_0098','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0098','et_ocs_275_2025',paragraphs([98])).
et_provenance_page('c275_2025_et_0098','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',99,'7.1.2. Multa de até 0,2% (dois décimos por cento) por dia corrido de atraso no fornecimento das subscrições para o primeiro ano de contrato e por dia de descontinuidade no fornecimento de subscrições para os anos subsequentes de contrato;').
et_source_item('et_ocs_275_2025',99,'7.1.2').
et_source_location('et_ocs_275_2025',99,pages([32])).
et_specification('et_ocs_275_2025',99,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.1.2. Multa de até 0,2% (dois décimos por cento) por dia corrido de atraso no fornecimento das subscrições para o primeiro ano de contrato e por dia de descontinuidade no fornecimento de subscrições para os anos subsequentes de contrato;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0099','7.1.2','7.1.2. Multa de até 0,2% (dois décimos por cento) por dia corrido de atraso no fornecimento das subscrições para o primeiro ano de contrato e por dia de descontinuidade no fornecimento de subscrições para os anos subsequentes de contrato;').
clause_of('c275_2025_et_0099','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0099','et_ocs_275_2025',paragraphs([99])).
et_provenance_page('c275_2025_et_0099','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',100,'7.1.3. Multa no valor do ajuste de pagamento, conforme o cálculo do item 6.1, para o caso de descumprimento dos níveis de serviço referente ao último ano contratual, na ausência de pagamento posterior, conforme o item 6.3;').
et_source_item('et_ocs_275_2025',100,'7.1.3').
et_source_location('et_ocs_275_2025',100,pages([32])).
et_specification('et_ocs_275_2025',100,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.1.3. Multa no valor do ajuste de pagamento, conforme o cálculo do item 6.1, para o caso de descumprimento dos níveis de serviço referente ao último ano contratual, na ausência de pagamento posterior, conforme o item 6.3;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0100','7.1.3','7.1.3. Multa no valor do ajuste de pagamento, conforme o cálculo do item 6.1, para o caso de descumprimento dos níveis de serviço referente ao último ano contratual, na ausência de pagamento posterior, conforme o item 6.3;').
clause_of('c275_2025_et_0100','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0100','et_ocs_275_2025',paragraphs([100])).
et_provenance_page('c275_2025_et_0100','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',101,'7.1.4. Multa de 0,1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1, por hora de atraso até o limite de 30% do valor global do contrato;').
et_source_item('et_ocs_275_2025',101,'7.1.4').
et_source_location('et_ocs_275_2025',101,pages([32])).
et_specification('et_ocs_275_2025',101,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.1.4. Multa de 0,1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1, por hora de atraso até o limite de 30% do valor global do contrato;').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0101','7.1.4','7.1.4. Multa de 0,1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1, por hora de atraso até o limite de 30% do valor global do contrato;').
clause_of('c275_2025_et_0101','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0101','et_ocs_275_2025',paragraphs([101])).
et_provenance_page('c275_2025_et_0101','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',102,'7.1.5. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
et_source_item('et_ocs_275_2025',102,'7.1.5').
et_source_location('et_ocs_275_2025',102,pages([32])).
et_specification('et_ocs_275_2025',102,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.1.5. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0102','7.1.5','7.1.5. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e').
clause_of('c275_2025_et_0102','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0102','et_ocs_275_2025',paragraphs([102])).
et_provenance_page('c275_2025_et_0102','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',103,'7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
et_source_item('et_ocs_275_2025',103,'7.1.6').
et_source_location('et_ocs_275_2025',103,pages([32])).
et_specification('et_ocs_275_2025',103,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0103','7.1.6','7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida.').
clause_of('c275_2025_et_0103','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0103','et_ocs_275_2025',paragraphs([103])).
et_provenance_page('c275_2025_et_0103','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',104,'7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
et_source_item('et_ocs_275_2025',104,'7.2').
et_source_location('et_ocs_275_2025',104,pages([32])).
et_specification('et_ocs_275_2025',104,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0104','7.2','7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei.').
clause_of('c275_2025_et_0104','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0104','et_ocs_275_2025',paragraphs([104])).
et_provenance_page('c275_2025_et_0104','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',105,'7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa, observado o disposto no Regulamento de Licitações e Contratos do BNDES.').
et_source_item('et_ocs_275_2025',105,'7.3').
et_source_location('et_ocs_275_2025',105,pages([32])).
et_specification('et_ocs_275_2025',105,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa, observado o disposto no Regulamento de Licitações e Contratos do BNDES.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0105','7.3','7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa, observado o disposto no Regulamento de Licitações e Contratos do BNDES.').
clause_of('c275_2025_et_0105','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0105','et_ocs_275_2025',paragraphs([105])).
et_provenance_page('c275_2025_et_0105','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',106,'7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
et_source_item('et_ocs_275_2025',106,'7.4').
et_source_location('et_ocs_275_2025',106,pages([32])).
et_specification('et_ocs_275_2025',106,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0106','7.4','7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato.').
clause_of('c275_2025_et_0106','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0106','et_ocs_275_2025',paragraphs([106])).
et_provenance_page('c275_2025_et_0106','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',107,'7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_item('et_ocs_275_2025',107,'7.5').
et_source_location('et_ocs_275_2025',107,pages([32])).
et_specification('et_ocs_275_2025',107,'red_hat_enterprise_linux_subscriptions_support','documented_item','7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0107','7.5','7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento.').
clause_of('c275_2025_et_0107','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0107','et_ocs_275_2025',paragraphs([107])).
et_provenance_page('c275_2025_et_0107','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',108,'8. REAJUSTE').
et_source_item('et_ocs_275_2025',108,'8').
et_source_location('et_ocs_275_2025',108,pages([32])).
et_specification('et_ocs_275_2025',108,'red_hat_enterprise_linux_subscriptions_support','documented_item','8. REAJUSTE').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0108','8','8. REAJUSTE').
clause_of('c275_2025_et_0108','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0108','et_ocs_275_2025',paragraphs([108])).
et_provenance_page('c275_2025_et_0108','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',109,'8.1. O Contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_275_2025',109,'8.1').
et_source_location('et_ocs_275_2025',109,pages([32])).
et_specification('et_ocs_275_2025',109,'red_hat_enterprise_linux_subscriptions_support','documented_item','8.1. O Contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0109','8.1','8.1. O Contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c275_2025_et_0109','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0109','et_ocs_275_2025',paragraphs([109])).
et_provenance_page('c275_2025_et_0109','et_ocs_275_2025',pages([32])).
et_source_paragraph('et_ocs_275_2025',110,'8.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
et_source_item('et_ocs_275_2025',110,'8.2').
et_source_location('et_ocs_275_2025',110,pages([33])).
et_specification('et_ocs_275_2025',110,'red_hat_enterprise_linux_subscriptions_support','documented_item','8.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0110','8.2','8.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato.').
clause_of('c275_2025_et_0110','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0110','et_ocs_275_2025',paragraphs([110])).
et_provenance_page('c275_2025_et_0110','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',111,'9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
et_source_item('et_ocs_275_2025',111,'9').
et_source_location('et_ocs_275_2025',111,pages([33])).
et_specification('et_ocs_275_2025',111,'red_hat_enterprise_linux_subscriptions_support','documented_item','9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0111','9','9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO').
clause_of('c275_2025_et_0111','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0111','et_ocs_275_2025',paragraphs([111])).
et_provenance_page('c275_2025_et_0111','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',112,'9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais. Item Código Tipo de Tipo de Resilient Qtd Valor Valor Anual Subscrição Suporte Storage Unitário Máxima Anual Virtual').
et_source_item('et_ocs_275_2025',112,'9.1').
et_source_location('et_ocs_275_2025',112,pages([33])).
et_specification('et_ocs_275_2025',112,'red_hat_enterprise_linux_subscriptions_support','documented_item','9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais. Item Código Tipo de Tipo de Resilient Qtd Valor Valor Anual Subscrição Suporte Storage Unitário Máxima Anual Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0112','9.1','9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais. Item Código Tipo de Tipo de Resilient Qtd Valor Valor Anual Subscrição Suporte Storage Unitário Máxima Anual Virtual').
clause_of('c275_2025_et_0112','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0112','et_ocs_275_2025',paragraphs([112])).
et_provenance_page('c275_2025_et_0112','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',113,'1.2.1 RH00021 Premium Sim 10 (A0) (A = 10 x A0) Datacenter Virtual').
et_source_item('et_ocs_275_2025',113,'1.2.1').
et_source_location('et_ocs_275_2025',113,pages([33])).
et_specification('et_ocs_275_2025',113,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.1 RH00021 Premium Sim 10 (A0) (A = 10 x A0) Datacenter Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0113','1.2.1','1.2.1 RH00021 Premium Sim 10 (A0) (A = 10 x A0) Datacenter Virtual').
clause_of('c275_2025_et_0113','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0113','et_ocs_275_2025',paragraphs([113])).
et_provenance_page('c275_2025_et_0113','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',114,'1.2.2 RH00022 Standard Sim 5 (B0) (B = 5 x B0) Datacenter Virtual').
et_source_item('et_ocs_275_2025',114,'1.2.2').
et_source_location('et_ocs_275_2025',114,pages([33])).
et_specification('et_ocs_275_2025',114,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.2 RH00022 Standard Sim 5 (B0) (B = 5 x B0) Datacenter Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0114','1.2.2','1.2.2 RH00022 Standard Sim 5 (B0) (B = 5 x B0) Datacenter Virtual').
clause_of('c275_2025_et_0114','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0114','et_ocs_275_2025',paragraphs([114])).
et_provenance_page('c275_2025_et_0114','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',115,'1.2.3 RH00006 Premium Não 17 (C0) (C = 17 x C0) Datacenter Virtual').
et_source_item('et_ocs_275_2025',115,'1.2.3').
et_source_location('et_ocs_275_2025',115,pages([33])).
et_specification('et_ocs_275_2025',115,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.3 RH00006 Premium Não 17 (C0) (C = 17 x C0) Datacenter Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0115','1.2.3','1.2.3 RH00006 Premium Não 17 (C0) (C = 17 x C0) Datacenter Virtual').
clause_of('c275_2025_et_0115','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0115','et_ocs_275_2025',paragraphs([115])).
et_provenance_page('c275_2025_et_0115','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',116,'1.2.4 RH00007 Standard Não 4 (D0) (D = 4 x D0) Datacenter Virtual').
et_source_item('et_ocs_275_2025',116,'1.2.4').
et_source_location('et_ocs_275_2025',116,pages([33])).
et_specification('et_ocs_275_2025',116,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.4 RH00007 Standard Não 4 (D0) (D = 4 x D0) Datacenter Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0116','1.2.4','1.2.4 RH00007 Standard Não 4 (D0) (D = 4 x D0) Datacenter Virtual').
clause_of('c275_2025_et_0116','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0116','et_ocs_275_2025',paragraphs([116])).
et_provenance_page('c275_2025_et_0116','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',117,'1.2.5 RH00767 Datacenter for Premium Não 6 (E0) (E = 6 x E0) SAP Solutions Virtual').
et_source_item('et_ocs_275_2025',117,'1.2.5').
et_source_location('et_ocs_275_2025',117,pages([33])).
et_specification('et_ocs_275_2025',117,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.5 RH00767 Datacenter for Premium Não 6 (E0) (E = 6 x E0) SAP Solutions Virtual').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0117','1.2.5','1.2.5 RH00767 Datacenter for Premium Não 6 (E0) (E = 6 x E0) SAP Solutions Virtual').
clause_of('c275_2025_et_0117','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0117','et_ocs_275_2025',paragraphs([117])).
et_provenance_page('c275_2025_et_0117','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',118,'1.2.6 RH00768 Datacenter for Standard Não 5 (F0) (F = 5 x F0) SAP Solutions Physical/').
et_source_item('et_ocs_275_2025',118,'1.2.6').
et_source_location('et_ocs_275_2025',118,pages([33])).
et_specification('et_ocs_275_2025',118,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.6 RH00768 Datacenter for Standard Não 5 (F0) (F = 5 x F0) SAP Solutions Physical/').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0118','1.2.6','1.2.6 RH00768 Datacenter for Standard Não 5 (F0) (F = 5 x F0) SAP Solutions Physical/').
clause_of('c275_2025_et_0118','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0118','et_ocs_275_2025',paragraphs([118])).
et_provenance_page('c275_2025_et_0118','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',119,'1.2.7 RH00008 Premium Não 20 (G0) (G = 20 x G0) Virtual Nodes Physical/').
et_source_item('et_ocs_275_2025',119,'1.2.7').
et_source_location('et_ocs_275_2025',119,pages([33])).
et_specification('et_ocs_275_2025',119,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.7 RH00008 Premium Não 20 (G0) (G = 20 x G0) Virtual Nodes Physical/').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0119','1.2.7','1.2.7 RH00008 Premium Não 20 (G0) (G = 20 x G0) Virtual Nodes Physical/').
clause_of('c275_2025_et_0119','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0119','et_ocs_275_2025',paragraphs([119])).
et_provenance_page('c275_2025_et_0119','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',120,'1.2.8 RH00009 Standard Não 17 (H0) (H = 17 x H0) Virtual Nodes Total Anual (T = A+B+C+D+E+F+G+H) Valor Global (T * 2)').
et_source_item('et_ocs_275_2025',120,'1.2.8').
et_source_location('et_ocs_275_2025',120,pages([33])).
et_specification('et_ocs_275_2025',120,'red_hat_enterprise_linux_subscriptions_support','documented_item','1.2.8 RH00009 Standard Não 17 (H0) (H = 17 x H0) Virtual Nodes Total Anual (T = A+B+C+D+E+F+G+H) Valor Global (T * 2)').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0120','1.2.8','1.2.8 RH00009 Standard Não 17 (H0) (H = 17 x H0) Virtual Nodes Total Anual (T = A+B+C+D+E+F+G+H) Valor Global (T * 2)').
clause_of('c275_2025_et_0120','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0120','et_ocs_275_2025',paragraphs([120])).
et_provenance_page('c275_2025_et_0120','et_ocs_275_2025',pages([33])).
et_source_paragraph('et_ocs_275_2025',121,'9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
et_source_item('et_ocs_275_2025',121,'9.2').
et_source_location('et_ocs_275_2025',121,pages([34])).
et_specification('et_ocs_275_2025',121,'red_hat_enterprise_linux_subscriptions_support','documented_item','9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0121','9.2','9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado.').
clause_of('c275_2025_et_0121','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0121','et_ocs_275_2025',paragraphs([121])).
et_provenance_page('c275_2025_et_0121','et_ocs_275_2025',pages([34])).
et_source_paragraph('et_ocs_275_2025',122,'9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE, ou do fabricante, de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
et_source_item('et_ocs_275_2025',122,'9.3').
et_source_location('et_ocs_275_2025',122,pages([34])).
et_specification('et_ocs_275_2025',122,'red_hat_enterprise_linux_subscriptions_support','documented_item','9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE, ou do fabricante, de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0122','9.3','9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE, ou do fabricante, de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade).').
clause_of('c275_2025_et_0122','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0122','et_ocs_275_2025',paragraphs([122])).
et_provenance_page('c275_2025_et_0122','et_ocs_275_2025',pages([34])).
et_source_paragraph('et_ocs_275_2025',123,'9.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
et_source_item('et_ocs_275_2025',123,'9.4').
et_source_location('et_ocs_275_2025',123,pages([34])).
et_specification('et_ocs_275_2025',123,'red_hat_enterprise_linux_subscriptions_support','documented_item','9.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0123','9.4','9.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$).').
clause_of('c275_2025_et_0123','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0123','et_ocs_275_2025',paragraphs([123])).
et_provenance_page('c275_2025_et_0123','et_ocs_275_2025',pages([34])).
et_source_paragraph('et_ocs_275_2025',124,'9.5. A Proposta de Preço deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos.').
et_source_item('et_ocs_275_2025',124,'9.5').
et_source_location('et_ocs_275_2025',124,pages([34])).
et_specification('et_ocs_275_2025',124,'red_hat_enterprise_linux_subscriptions_support','documented_item','9.5. A Proposta de Preço deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0124','9.5','9.5. A Proposta de Preço deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos.').
clause_of('c275_2025_et_0124','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0124','et_ocs_275_2025',paragraphs([124])).
et_provenance_page('c275_2025_et_0124','et_ocs_275_2025',pages([34])).
et_source_paragraph('et_ocs_275_2025',125,'10. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_275_2025',125,'10').
et_source_location('et_ocs_275_2025',125,pages([34])).
et_specification('et_ocs_275_2025',125,'red_hat_enterprise_linux_subscriptions_support','documented_item','10. VALOR ESTIMADO DA LICITAÇÃO').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0125','10','10. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c275_2025_et_0125','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0125','et_ocs_275_2025',paragraphs([125])).
et_provenance_page('c275_2025_et_0125','et_ocs_275_2025',pages([34])).
et_source_paragraph('et_ocs_275_2025',126,'10.1. O valor global máximo estimado para a contratação é de até R$ 4.120.469,52 (quatro milhões, cento e vinte mil, quatrocentos e sessenta e nove reais e cinquenta e dois centavos), conforme tabela a seguir. Valor Quantidade Valor Total Código Meses Unitário Máxima Anual(R$) Anual (R$) Virtual Datacenter RH00021 Premium R$ 39.420,50 10 R$ 394.205,00 RS Virtual Datacenter RH00022 R$ 28.965,00 5 R$ 144.825,00 Standard RS Virtual Datacenter RH00006 R$ 31.405,47 17 R$ 533.892,99 Premium Virtual Datacenter RH00007 R$ 23.645,49 4 R$ 94.581,96 Standard Virtual Datacenter RH00767 for SAP Solutions R$ 55.198,50 6 R$ 331.191,00 Premium RH00768 Virtual Datacenter for SAP Solutions R$ 45.917,52 5 R$ 229.587,60 Standard Physical/ Virtual RH00008 R$ 10.180,80 20 R$ 203.616,00 Nodes Premium Physical/ Virtual RH00009 R$ 7.549,13 17 R$ 128.335,21 Nodes Standard Total anual R$ 2.060.234,76 Valor Global R$ 4.120.469,52').
et_source_item('et_ocs_275_2025',126,'10.1').
et_source_location('et_ocs_275_2025',126,pages([34,35])).
et_specification('et_ocs_275_2025',126,'red_hat_enterprise_linux_subscriptions_support','documented_item','10.1. O valor global máximo estimado para a contratação é de até R$ 4.120.469,52 (quatro milhões, cento e vinte mil, quatrocentos e sessenta e nove reais e cinquenta e dois centavos), conforme tabela a seguir. Valor Quantidade Valor Total Código Meses Unitário Máxima Anual(R$) Anual (R$) Virtual Datacenter RH00021 Premium R$ 39.420,50 10 R$ 394.205,00 RS Virtual Datacenter RH00022 R$ 28.965,00 5 R$ 144.825,00 Standard RS Virtual Datacenter RH00006 R$ 31.405,47 17 R$ 533.892,99 Premium Virtual Datacenter RH00007 R$ 23.645,49 4 R$ 94.581,96 Standard Virtual Datacenter RH00767 for SAP Solutions R$ 55.198,50 6 R$ 331.191,00 Premium RH00768 Virtual Datacenter for SAP Solutions R$ 45.917,52 5 R$ 229.587,60 Standard Physical/ Virtual RH00008 R$ 10.180,80 20 R$ 203.616,00 Nodes Premium Physical/ Virtual RH00009 R$ 7.549,13 17 R$ 128.335,21 Nodes Standard Total anual R$ 2.060.234,76 Valor Global R$ 4.120.469,52').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0126','10.1','10.1. O valor global máximo estimado para a contratação é de até R$ 4.120.469,52 (quatro milhões, cento e vinte mil, quatrocentos e sessenta e nove reais e cinquenta e dois centavos), conforme tabela a seguir. Valor Quantidade Valor Total Código Meses Unitário Máxima Anual(R$) Anual (R$) Virtual Datacenter RH00021 Premium R$ 39.420,50 10 R$ 394.205,00 RS Virtual Datacenter RH00022 R$ 28.965,00 5 R$ 144.825,00 Standard RS Virtual Datacenter RH00006 R$ 31.405,47 17 R$ 533.892,99 Premium Virtual Datacenter RH00007 R$ 23.645,49 4 R$ 94.581,96 Standard Virtual Datacenter RH00767 for SAP Solutions R$ 55.198,50 6 R$ 331.191,00 Premium RH00768 Virtual Datacenter for SAP Solutions R$ 45.917,52 5 R$ 229.587,60 Standard Physical/ Virtual RH00008 R$ 10.180,80 20 R$ 203.616,00 Nodes Premium Physical/ Virtual RH00009 R$ 7.549,13 17 R$ 128.335,21 Nodes Standard Total anual R$ 2.060.234,76 Valor Global R$ 4.120.469,52').
clause_of('c275_2025_et_0126','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0126','et_ocs_275_2025',paragraphs([126])).
et_provenance_page('c275_2025_et_0126','et_ocs_275_2025',pages([34,35])).
et_source_paragraph('et_ocs_275_2025',127,'11. GARANTIA CONTRATUAL').
et_source_item('et_ocs_275_2025',127,'11').
et_source_location('et_ocs_275_2025',127,pages([35])).
et_specification('et_ocs_275_2025',127,'red_hat_enterprise_linux_subscriptions_support','documented_item','11. GARANTIA CONTRATUAL').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0127','11','11. GARANTIA CONTRATUAL').
clause_of('c275_2025_et_0127','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0127','et_ocs_275_2025',paragraphs([127])).
et_provenance_page('c275_2025_et_0127','et_ocs_275_2025',pages([35])).
et_source_paragraph('et_ocs_275_2025',128,'11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_source_item('et_ocs_275_2025',128,'11.1').
et_source_location('et_ocs_275_2025',128,pages([35,36])).
et_specification('et_ocs_275_2025',128,'red_hat_enterprise_linux_subscriptions_support','documented_item','11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
contract_clause('contrato_ocs_275_2025','c275_2025_et_0128','11.1','11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
clause_of('c275_2025_et_0128','contrato_ocs_275_2025').
et_provenance('c275_2025_et_0128','et_ocs_275_2025',paragraphs([128])).
et_provenance_page('c275_2025_et_0128','et_ocs_275_2025',pages([35,36])).
et_document_link('et_ocs_275_2025','contrato_ocs_275_2025','c275_2025_main_0010').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto as subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2025 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c275_2025_norm_0001','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0001','doc_ocs_275_2025',paragraphs([4])).
contract_provenance_page('c275_2025_norm_0001','doc_ocs_275_2025',pages([1])).
document_unit_parent('c275_2025_norm_0001','c275_2025_main_0004').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
contract_legal_relation('c275_2025_norm_0001','duty_to_act','c275_2025_provider','perform_contracted_service','none','general').
contract_action_target('c275_2025_norm_0001','perform_contracted_service','contracted_scope').
legal_relation_instance('c275_2025_norm_0001','duty_to_act','c275_2025_provider','perform_contracted_service').
instance_of('c275_2025_lm_0001','duty_to_act').
instance_of('c275_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0001','c275_2025_norm_0001').
legal_moment_bearer('c275_2025_lm_0001','c275_2025_provider').
legal_moment_action('c275_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c275_2025_lm_0001','none').
legal_moment_part_of_agreement('c275_2025_lm_0001','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0002','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 2.700.835,96 (dois milhões, setecentos mil, oitocentos e trinta e cinco reais e noventa e seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c275_2025_norm_0002','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0002','doc_ocs_275_2025',paragraphs([15])).
contract_provenance_page('c275_2025_norm_0002','doc_ocs_275_2025',pages([3])).
document_unit_parent('c275_2025_norm_0002','c275_2025_main_0015').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c275_2025_norm_0002','duty_to_act','c275_2025_customer','pay_contract_price','according_to_contract_payment_conditions','general').
contract_action_target('c275_2025_norm_0002','pay_contract_price','contract_price').
instance_of('c275_2025_lm_0002','duty_to_act').
instance_of('c275_2025_lm_0002','sc_burden_or_lack').
legal_moment_source('c275_2025_lm_0002','c275_2025_norm_0002').
legal_moment_bearer('c275_2025_lm_0002','c275_2025_customer').
legal_moment_action('c275_2025_lm_0002','pay_contract_price').
legal_moment_condition('c275_2025_lm_0002','according_to_contract_payment_conditions').
legal_moment_part_of_agreement('c275_2025_lm_0002','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0003','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c275_2025_norm_0003','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0003','doc_ocs_275_2025',paragraphs([11])).
contract_provenance_page('c275_2025_norm_0003','doc_ocs_275_2025',pages([2])).
document_unit_parent('c275_2025_norm_0003','c275_2025_main_0011').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c275_2025_norm_0003','duty_to_act','c275_2025_provider','meet_contract_service_levels','none','general').
contract_action_target('c275_2025_norm_0003','meet_contract_service_levels','contracted_service_levels').
legal_relation_instance('c275_2025_norm_0003','duty_to_act','c275_2025_provider','meet_contract_service_levels').
instance_of('c275_2025_lm_0003','duty_to_act').
instance_of('c275_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0003','c275_2025_norm_0003').
legal_moment_bearer('c275_2025_lm_0003','c275_2025_provider').
legal_moment_action('c275_2025_lm_0003','meet_contract_service_levels').
legal_moment_condition('c275_2025_lm_0003','none').
legal_moment_part_of_agreement('c275_2025_lm_0003','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0004','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c275_2025_norm_0004','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0004','doc_ocs_275_2025',paragraphs([141])).
contract_provenance_page('c275_2025_norm_0004','doc_ocs_275_2025',pages([14])).
document_unit_parent('c275_2025_norm_0004','c275_2025_main_0141').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
contract_legal_relation('c275_2025_norm_0004','duty_to_act','c275_2025_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c275_2025_norm_0004','comply_with_signed_confidentiality_term','representative_confidentiality_term').
legal_relation_instance('c275_2025_norm_0004','duty_to_act','c275_2025_provider','comply_with_signed_confidentiality_term').
instance_of('c275_2025_lm_0004','duty_to_act').
instance_of('c275_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0004','c275_2025_norm_0004').
legal_moment_bearer('c275_2025_lm_0004','c275_2025_provider').
legal_moment_action('c275_2025_lm_0004','comply_with_signed_confidentiality_term').
legal_moment_condition('c275_2025_lm_0004','none').
legal_moment_part_of_agreement('c275_2025_lm_0004','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0005','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, Vitor Moutela da Silva, que atualmente exerce a função de Coordenador de Serviço da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c275_2025_norm_0005','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0005','doc_ocs_275_2025',paragraphs([168])).
contract_provenance_page('c275_2025_norm_0005','doc_ocs_275_2025',pages([17])).
document_unit_parent('c275_2025_norm_0005','c275_2025_main_0168').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c275_2025_norm_0005','right_to_action','c275_2025_customer','audit_contract_execution','none','general').
contract_action_target('c275_2025_norm_0005','audit_contract_execution','contract_execution').
legal_relation_instance('c275_2025_norm_0005','right_to_action','c275_2025_customer','audit_contract_execution').
instance_of('c275_2025_lm_0005','right_to_action').
instance_of('c275_2025_lm_0005','sc_entitlement').
legal_moment_source('c275_2025_lm_0005','c275_2025_norm_0005').
legal_moment_bearer('c275_2025_lm_0005','c275_2025_customer').
legal_moment_action('c275_2025_lm_0005','audit_contract_execution').
legal_moment_condition('c275_2025_lm_0005','none').
legal_moment_part_of_agreement('c275_2025_lm_0005','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c275_2025_norm_0006','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0006','doc_ocs_275_2025',paragraphs([116])).
contract_provenance_page('c275_2025_norm_0006','doc_ocs_275_2025',pages([11])).
document_unit_parent('c275_2025_norm_0006','c275_2025_main_0116').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
contract_legal_relation('c275_2025_norm_0006','duty_to_act','c275_2025_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c275_2025_norm_0006','return_customer_resources','customer_resources').
instance_of('c275_2025_lm_0006','duty_to_act').
instance_of('c275_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0006','c275_2025_norm_0006').
legal_moment_bearer('c275_2025_lm_0006','c275_2025_provider').
legal_moment_action('c275_2025_lm_0006','return_customer_resources').
legal_moment_condition('c275_2025_lm_0006','at_contract_end_if_provided').
legal_moment_part_of_agreement('c275_2025_lm_0006','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0007','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c275_2025_norm_0007','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0007','doc_ocs_275_2025',paragraphs([116])).
contract_provenance_page('c275_2025_norm_0007','doc_ocs_275_2025',pages([11])).
document_unit_parent('c275_2025_norm_0007','c275_2025_main_0116').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
contract_legal_relation('c275_2025_norm_0007','duty_to_act','c275_2025_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c275_2025_norm_0007','revoke_professional_access_profiles','provider_staff_access_profiles').
instance_of('c275_2025_lm_0007','duty_to_act').
instance_of('c275_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0007','c275_2025_norm_0007').
legal_moment_bearer('c275_2025_lm_0007','c275_2025_provider').
legal_moment_action('c275_2025_lm_0007','revoke_professional_access_profiles').
legal_moment_condition('c275_2025_lm_0007','at_contract_end_if_existing').
legal_moment_part_of_agreement('c275_2025_lm_0007','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0008','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c275_2025_norm_0008','contrato_ocs_275_2025').
contract_provenance('c275_2025_norm_0008','doc_ocs_275_2025',paragraphs([116])).
contract_provenance_page('c275_2025_norm_0008','doc_ocs_275_2025',pages([11])).
document_unit_parent('c275_2025_norm_0008','c275_2025_main_0116').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
contract_legal_relation('c275_2025_norm_0008','duty_to_act','c275_2025_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c275_2025_norm_0008','delete_professional_mailboxes','provider_staff_mailboxes').
instance_of('c275_2025_lm_0008','duty_to_act').
instance_of('c275_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0008','c275_2025_norm_0008').
legal_moment_bearer('c275_2025_lm_0008','c275_2025_provider').
legal_moment_action('c275_2025_lm_0008','delete_professional_mailboxes').
legal_moment_condition('c275_2025_lm_0008','at_contract_end_if_existing').
legal_moment_part_of_agreement('c275_2025_lm_0008','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0009','2.1.9','2.1.9. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento.').
clause_of('c275_2025_norm_0009','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0009','et_ocs_275_2025',paragraphs([29])).
et_provenance_page('c275_2025_norm_0009','et_ocs_275_2025',pages([25])).
document_unit_parent('c275_2025_norm_0009','c275_2025_et_0029').
action_type('provide_customer_download_portal_access').
action_label('provide_customer_download_portal_access','provide customer download portal access').
et_legal_relation('c275_2025_norm_0009','duty_to_act','c275_2025_provider','provide_customer_download_portal_access','none','general').
et_action_target('c275_2025_norm_0009','provide_customer_download_portal_access','customer_red_hat_subscriptions').
et_clause_scope('c275_2025_norm_0009','general').
legal_relation_instance('c275_2025_norm_0009','duty_to_act','c275_2025_provider','provide_customer_download_portal_access').
instance_of('c275_2025_lm_0009','duty_to_act').
instance_of('c275_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0009','c275_2025_norm_0009').
legal_moment_bearer('c275_2025_lm_0009','c275_2025_provider').
legal_moment_action('c275_2025_lm_0009','provide_customer_download_portal_access').
legal_moment_condition('c275_2025_lm_0009','none').
legal_moment_part_of_agreement('c275_2025_lm_0009','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0010','2.3.1','2.3.1. A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto.').
clause_of('c275_2025_norm_0010','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0010','et_ocs_275_2025',paragraphs([49])).
et_provenance_page('c275_2025_norm_0010','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0010','c275_2025_et_0049').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
et_legal_relation('c275_2025_norm_0010','duty_to_act','c275_2025_provider','provide_software_updates_and_support','none','general').
et_action_target('c275_2025_norm_0010','provide_software_updates_and_support','customer_software_platform').
et_clause_scope('c275_2025_norm_0010','general').
legal_relation_instance('c275_2025_norm_0010','duty_to_act','c275_2025_provider','provide_software_updates_and_support').
instance_of('c275_2025_lm_0010','duty_to_act').
instance_of('c275_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0010','c275_2025_norm_0010').
legal_moment_bearer('c275_2025_lm_0010','c275_2025_provider').
legal_moment_action('c275_2025_lm_0010','provide_software_updates_and_support').
legal_moment_condition('c275_2025_lm_0010','none').
legal_moment_part_of_agreement('c275_2025_lm_0010','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0011','2.3.2','2.3.2. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium.').
clause_of('c275_2025_norm_0011','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0011','et_ocs_275_2025',paragraphs([50])).
et_provenance_page('c275_2025_norm_0011','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0011','c275_2025_et_0050').
action_type('provide_premium_support_24x7').
action_label('provide_premium_support_24x7','provide premium support 24x7').
et_legal_relation('c275_2025_norm_0011','duty_to_act','c275_2025_provider','provide_premium_support_24x7','none','general').
et_action_target('c275_2025_norm_0011','provide_premium_support_24x7','customer_red_hat_premium_subscriptions').
et_clause_scope('c275_2025_norm_0011','general').
legal_relation_instance('c275_2025_norm_0011','duty_to_act','c275_2025_provider','provide_premium_support_24x7').
instance_of('c275_2025_lm_0011','duty_to_act').
instance_of('c275_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0011','c275_2025_norm_0011').
legal_moment_bearer('c275_2025_lm_0011','c275_2025_provider').
legal_moment_action('c275_2025_lm_0011','provide_premium_support_24x7').
legal_moment_condition('c275_2025_lm_0011','none').
legal_moment_part_of_agreement('c275_2025_lm_0011','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0012','2.3.3','2.3.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard.').
clause_of('c275_2025_norm_0012','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0012','et_ocs_275_2025',paragraphs([51])).
et_provenance_page('c275_2025_norm_0012','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0012','c275_2025_et_0051').
action_type('provide_standard_support_9x5').
action_label('provide_standard_support_9x5','provide standard support 9x5').
et_legal_relation('c275_2025_norm_0012','duty_to_act','c275_2025_provider','provide_standard_support_9x5','none','general').
et_action_target('c275_2025_norm_0012','provide_standard_support_9x5','customer_red_hat_standard_subscriptions').
et_clause_scope('c275_2025_norm_0012','general').
legal_relation_instance('c275_2025_norm_0012','duty_to_act','c275_2025_provider','provide_standard_support_9x5').
instance_of('c275_2025_lm_0012','duty_to_act').
instance_of('c275_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0012','c275_2025_norm_0012').
legal_moment_bearer('c275_2025_lm_0012','c275_2025_provider').
legal_moment_action('c275_2025_lm_0012','provide_standard_support_9x5').
legal_moment_condition('c275_2025_lm_0012','none').
legal_moment_part_of_agreement('c275_2025_lm_0012','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0013','2.3.4','2.3.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares.').
clause_of('c275_2025_norm_0013','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0013','et_ocs_275_2025',paragraphs([52])).
et_provenance_page('c275_2025_norm_0013','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0013','c275_2025_et_0052').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
et_legal_relation('c275_2025_norm_0013','duty_to_act','c275_2025_provider','provide_technical_support','none','general').
et_action_target('c275_2025_norm_0013','provide_technical_support','customer_systems').
et_clause_scope('c275_2025_norm_0013','general').
legal_relation_instance('c275_2025_norm_0013','duty_to_act','c275_2025_provider','provide_technical_support').
instance_of('c275_2025_lm_0013','duty_to_act').
instance_of('c275_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0013','c275_2025_norm_0013').
legal_moment_bearer('c275_2025_lm_0013','c275_2025_provider').
legal_moment_action('c275_2025_lm_0013','provide_technical_support').
legal_moment_condition('c275_2025_lm_0013','none').
legal_moment_part_of_agreement('c275_2025_lm_0013','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0014','2.3.5.1','2.3.5.1. Resolução de incidentes e problemas;').
clause_of('c275_2025_norm_0014','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0014','et_ocs_275_2025',paragraphs([54])).
et_provenance_page('c275_2025_norm_0014','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0014','c275_2025_et_0054').
action_type('resolve_incidents_and_problems').
action_label('resolve_incidents_and_problems','resolve incidents and problems').
et_legal_relation('c275_2025_norm_0014','duty_to_act','c275_2025_provider','resolve_incidents_and_problems','none','general').
et_action_target('c275_2025_norm_0014','resolve_incidents_and_problems','customer_operating_systems').
et_clause_scope('c275_2025_norm_0014','general').
legal_relation_instance('c275_2025_norm_0014','duty_to_act','c275_2025_provider','resolve_incidents_and_problems').
instance_of('c275_2025_lm_0014','duty_to_act').
instance_of('c275_2025_lm_0014','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0014','c275_2025_norm_0014').
legal_moment_bearer('c275_2025_lm_0014','c275_2025_provider').
legal_moment_action('c275_2025_lm_0014','resolve_incidents_and_problems').
legal_moment_condition('c275_2025_lm_0014','none').
legal_moment_part_of_agreement('c275_2025_lm_0014','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0015','2.3.5.3','2.3.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional.').
clause_of('c275_2025_norm_0015','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0015','et_ocs_275_2025',paragraphs([56])).
et_provenance_page('c275_2025_norm_0015','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0015','c275_2025_et_0056').
action_type('resolve_application_execution_problems_related_to_operating_system').
action_label('resolve_application_execution_problems_related_to_operating_system','resolve application execution problems related to operating system').
et_legal_relation('c275_2025_norm_0015','duty_to_act','c275_2025_provider','resolve_application_execution_problems_related_to_operating_system','none','general').
et_action_target('c275_2025_norm_0015','resolve_application_execution_problems_related_to_operating_system','customer_operating_systems').
et_clause_scope('c275_2025_norm_0015','general').
legal_relation_instance('c275_2025_norm_0015','duty_to_act','c275_2025_provider','resolve_application_execution_problems_related_to_operating_system').
instance_of('c275_2025_lm_0015','duty_to_act').
instance_of('c275_2025_lm_0015','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0015','c275_2025_norm_0015').
legal_moment_bearer('c275_2025_lm_0015','c275_2025_provider').
legal_moment_action('c275_2025_lm_0015','resolve_application_execution_problems_related_to_operating_system').
legal_moment_condition('c275_2025_lm_0015','none').
legal_moment_part_of_agreement('c275_2025_lm_0015','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0016','2.3.5.4','2.3.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades;').
clause_of('c275_2025_norm_0016','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0016','et_ocs_275_2025',paragraphs([57])).
et_provenance_page('c275_2025_norm_0016','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0016','c275_2025_et_0057').
action_type('advise_on_functionality_and_configuration').
action_label('advise_on_functionality_and_configuration','advise on functionality and configuration').
et_legal_relation('c275_2025_norm_0016','duty_to_act','c275_2025_provider','advise_on_functionality_and_configuration','none','general').
et_action_target('c275_2025_norm_0016','advise_on_functionality_and_configuration','customer_operating_systems').
et_clause_scope('c275_2025_norm_0016','general').
legal_relation_instance('c275_2025_norm_0016','duty_to_act','c275_2025_provider','advise_on_functionality_and_configuration').
instance_of('c275_2025_lm_0016','duty_to_act').
instance_of('c275_2025_lm_0016','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0016','c275_2025_norm_0016').
legal_moment_bearer('c275_2025_lm_0016','c275_2025_provider').
legal_moment_action('c275_2025_lm_0016','advise_on_functionality_and_configuration').
legal_moment_condition('c275_2025_lm_0016','none').
legal_moment_part_of_agreement('c275_2025_lm_0016','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0017','2.3.5.6','2.3.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches);').
clause_of('c275_2025_norm_0017','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0017','et_ocs_275_2025',paragraphs([59])).
et_provenance_page('c275_2025_norm_0017','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0017','c275_2025_et_0059').
action_type('inform_customer_about_bugs_and_patches').
action_label('inform_customer_about_bugs_and_patches','inform customer about bugs and patches').
et_legal_relation('c275_2025_norm_0017','duty_to_act','c275_2025_provider','inform_customer_about_bugs_and_patches','none','general').
et_action_target('c275_2025_norm_0017','inform_customer_about_bugs_and_patches','customer_operating_systems').
et_clause_scope('c275_2025_norm_0017','general').
legal_relation_instance('c275_2025_norm_0017','duty_to_act','c275_2025_provider','inform_customer_about_bugs_and_patches').
instance_of('c275_2025_lm_0017','duty_to_act').
instance_of('c275_2025_lm_0017','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0017','c275_2025_norm_0017').
legal_moment_bearer('c275_2025_lm_0017','c275_2025_provider').
legal_moment_action('c275_2025_lm_0017','inform_customer_about_bugs_and_patches').
legal_moment_condition('c275_2025_lm_0017','none').
legal_moment_part_of_agreement('c275_2025_lm_0017','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0018','2.3.7','2.3.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c275_2025_norm_0018','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0018','et_ocs_275_2025',paragraphs([61])).
et_provenance_page('c275_2025_norm_0018','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0018','c275_2025_et_0061').
action_type('access_from_external_networks').
action_label('access_from_external_networks','access from external networks').
et_legal_relation('c275_2025_norm_0018','duty_to_omit','c275_2025_provider','access_from_external_networks','unless_customer_authorizes_exception','general').
et_action_target('c275_2025_norm_0018','access_from_external_networks','customer_it_resources').
et_clause_scope('c275_2025_norm_0018','general').
instance_of('c275_2025_lm_0018','duty_to_omit').
instance_of('c275_2025_lm_0018','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0018','c275_2025_norm_0018').
legal_moment_bearer('c275_2025_lm_0018','c275_2025_provider').
legal_moment_action('c275_2025_lm_0018','access_from_external_networks').
legal_moment_condition('c275_2025_lm_0018','unless_customer_authorizes_exception').
legal_moment_part_of_agreement('c275_2025_lm_0018','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0019','2.3.7','2.3.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos.').
clause_of('c275_2025_norm_0019','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0019','et_ocs_275_2025',paragraphs([61])).
et_provenance_page('c275_2025_norm_0019','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0019','c275_2025_et_0061').
action_type('access_from_external_networks_using_approved_tools').
action_label('access_from_external_networks_using_approved_tools','access from external networks using approved tools').
et_legal_relation('c275_2025_norm_0019','permission_to_act','c275_2025_provider','access_from_external_networks_using_approved_tools','subject_to_customer_approval','general').
et_action_target('c275_2025_norm_0019','access_from_external_networks_using_approved_tools','customer_it_resources').
et_clause_scope('c275_2025_norm_0019','general').
instance_of('c275_2025_lm_0019','permission_to_act').
instance_of('c275_2025_lm_0019','hsp_entitlement').
legal_moment_source('c275_2025_lm_0019','c275_2025_norm_0019').
legal_moment_bearer('c275_2025_lm_0019','c275_2025_provider').
legal_moment_action('c275_2025_lm_0019','access_from_external_networks_using_approved_tools').
legal_moment_condition('c275_2025_lm_0019','subject_to_customer_approval').
legal_moment_part_of_agreement('c275_2025_lm_0019','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0020','2.3.8','2.3.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software.').
clause_of('c275_2025_norm_0020','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0020','et_ocs_275_2025',paragraphs([62])).
et_provenance_page('c275_2025_norm_0020','et_ocs_275_2025',pages([27])).
document_unit_parent('c275_2025_norm_0020','c275_2025_et_0062').
action_type('open_unlimited_support_requests').
action_label('open_unlimited_support_requests','open unlimited support requests').
et_legal_relation('c275_2025_norm_0020','right_to_action','c275_2025_customer','open_unlimited_support_requests','none','general').
et_action_target('c275_2025_norm_0020','open_unlimited_support_requests','customer_operating_systems').
et_clause_scope('c275_2025_norm_0020','general').
legal_relation_instance('c275_2025_norm_0020','right_to_action','c275_2025_customer','open_unlimited_support_requests').
instance_of('c275_2025_lm_0020','right_to_action').
instance_of('c275_2025_lm_0020','sc_entitlement').
legal_moment_source('c275_2025_lm_0020','c275_2025_norm_0020').
legal_moment_bearer('c275_2025_lm_0020','c275_2025_customer').
legal_moment_action('c275_2025_lm_0020','open_unlimited_support_requests').
legal_moment_condition('c275_2025_lm_0020','none').
legal_moment_part_of_agreement('c275_2025_lm_0020','contrato_ocs_275_2025').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0021','2.3.9','2.3.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação.').
clause_of('c275_2025_norm_0021','contrato_ocs_275_2025').
et_provenance('c275_2025_norm_0021','et_ocs_275_2025',paragraphs([63])).
et_provenance_page('c275_2025_norm_0021','et_ocs_275_2025',pages([28])).
document_unit_parent('c275_2025_norm_0021','c275_2025_et_0063').
action_type('make_patches_fixes_versions_and_documentation_available').
action_label('make_patches_fixes_versions_and_documentation_available','make patches fixes versions and documentation available').
et_legal_relation('c275_2025_norm_0021','duty_to_act','c275_2025_provider','make_patches_fixes_versions_and_documentation_available','none','general').
et_action_target('c275_2025_norm_0021','make_patches_fixes_versions_and_documentation_available','customer_operating_systems').
et_clause_scope('c275_2025_norm_0021','general').
legal_relation_instance('c275_2025_norm_0021','duty_to_act','c275_2025_provider','make_patches_fixes_versions_and_documentation_available').
instance_of('c275_2025_lm_0021','duty_to_act').
instance_of('c275_2025_lm_0021','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0021','c275_2025_norm_0021').
legal_moment_bearer('c275_2025_lm_0021','c275_2025_provider').
legal_moment_action('c275_2025_lm_0021','make_patches_fixes_versions_and_documentation_available').
legal_moment_condition('c275_2025_lm_0021','none').
legal_moment_part_of_agreement('c275_2025_lm_0021','contrato_ocs_275_2025').
annex_document_status('contrato_ocs_275_2025',1,'executed_contract_annex').
annex_source_unit('doc_ocs_275_2025',1,'page_23',[23],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – TERMO DE REFERÊNCIA DO PREGÃO ELETRÔNICO Nº 018/2025 - BNDES 1. OBJETO 1.1. Contratação de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, nas quantidades e especificações descritas na tabela a seguir, para atender às necessidades do BNDES, pelo período de 24 (vinte e quatro) meses, prorrogáveis até o limite de 60 (sessenta) meses, contados a partir da assinatura do CONTRATO. 1.2. Para cada tipo de subscrição, serão licenciadas anualmente até a quantidade máxima de subscrições, garantindo o quantitativo mínimo abaixo: Item Código Tipo de Tipo de Resilient Qtd Qtd Subscrição Suporte Storage Máxima Mínima 1.2.1. RH00021 Virtual Datacenter Premium Sim 7 10 1.2.2. RH00022 Virtual Datacenter Standard Sim 2 5 1.2.3. RH00006 Virtual Datacenter Premium Não 5 17 1.2.4. RH00007 Virtual Datacenter Standard Não 3 4 Virtual Datacenter 1.2.5. RH00767 Premium Não 3 6 for SAP Solutions Virtual Datacenter 1.2.6. RH00768 Standard Não 3 5 for SAP Solutions Physical/Virtual 1.2.7. RH00008 Premium Não 14 20 Nodes Physical/Virtual 1.2.8. RH00009 Standard Não 9 17 Nodes ATI/DESET 23 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_24',[24],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2. DESCRIÇÃO DO OBJETO 2.1. Subscrições 2.1.1. As subscrições de serviços de atualização e suporte devem contar com recurso Smart Management, o qual deve permitir o gerenciamento dos servidores físicos licenciados além de todas as máquinas virtuais hospedadas nestes servidores. Essas subscrições também devem contemplar as ferramentas de gerenciamento Red Hat Satellite e Red Hat Insights. 2.1.2. O Red Hat Satellite deve permitir o gerenciamento de quantidade ilimitada de servidores físicos e virtuais, inclusive aqueles com sistemas operacionais compatíveis que não requerem subscrição de serviços de atualização e suporte, por exemplo, servidores com sistema operacional CentOS. 2.1.3. As subscrições de serviços de atualização e suporte do tipo Virtual Datacenter devem permitir a execução e licenciamento de quantidade ilimitada de servidores virtuais nos servidores físicos subscritos, observando que: 2.1.3.1. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento. 2.1.4. As subscrições de serviços de atualização e suporte do tipo Physical/Virtual Nodes devem permitir a execução de um servidor virtual ou um servidor físico, observando que: 2.1.4.1. No caso da subscrição de servidores virtuais, cada subscrição deve permitir, no mínimo, o correto licenciamento de dois servidores virtuais, independentemente do servidor físico, número de processadores, número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; 2.1.4.2. No caso da subscrição de servidores físicos, cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores (socket-pair), independentemente do número de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento; e 2.1.4.3. As subscrições devem ser elegíveis para o uso em Nuvem. 2.1.5. As subscrições de serviço de atualização e suporte do tipo Virtual Datacenter for SAP Solutions devem permitir a execução e licenciamento de servidores virtuais utilizando RHEL versão 8 ou superior, com aplicações SAP, incluindo SAP Netweaver, SAP S/4 HANA e a base SAP HANA. 2.1.5.1. As subscrições devem possuir o add-on smart management, conforme item 2.1.1. 2.1.5.2. Cada subscrição deve permitir, no mínimo, o correto licenciamento de até dois processadores de um servidor físico (socket-pair), independentemente do número ATI/DESET 24 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_25',[25],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de núcleos (cores), quantidade de memória RAM, número de placas de rede e espaço de armazenamento. 2.1.6. As subscrições com suporte Premium ou Standard devem permitir o uso das mesmas funcionalidades, diferenciando-se apenas pelos horários de atendimento e níveis de serviços descritos, respectivamente, na Subseção 2.3 e Seção 4. 2.1.7. As subscrições com Resilient Storage devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores com acesso concorrente a armazenamento compartilhado. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos Resilient Storage e High Availability. 2.1.8. As subscrições com High Availability devem permitir a configuração de cluster para garantir redundância e alta disponibilidade dos servidores. Todos os servidores virtuais hospedados em servidores com essa subscrição devem contar com os complementos High Availability. 2.1.9. A CONTRATADA deve disponibilizar ao BNDES acesso ao site oficial da Red Hat para download das versões do sistema operacional Red Hat Enterprise Linux, pacotes, atualizações e documentação, bem como o registro de atendimentos, gerenciamento das subscrições contratadas e acesso a base de conhecimento. 2.1.10.Caso as condições de subscrição do produto sejam alteradas, as funcionalidades e os quantitativos definidos na tabela do subitem 1.1 não deverão ser prejudicados, devendo a CONTRATADA comunicar ao BNDES e proceder com a atualização das subscrições, preservando os direitos decorrentes da relação contratual firmada. 2.1.11.A validade das subscrições a serem entregues deve iniciar imediatamente após o término da validade das subscrições que o BNDES possui, conforme a tabela abaixo: Item Código Tipo de Tipo de Resilient Término da Subscrição Suporte Storage validade (End Date) 1.2.1 RH00021 Virtual Datacenter Premium Sim 2025-07-28 03:59:59 UTC 1.2.2 RH00022 Virtual Datacenter Standard Sim 2025-07-28 03:59:59 UTC 1.2.3 RH00006 Virtual Datacenter Premium Não 2025-07-28 03:59:59 UTC 1.2.4 RH00007 Virtual Datacenter Standard Não 2025-07-28 03:59:59 UTC ATI/DESET 25 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_26',[26],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 1.2.5 RH00767 Virtual Datacenter Premium Não 2025-07-16 03:59:59 for SAP Solutions UTC 1.2.6 RH00768 Virtual Datacenter Standard Não 2025-07-16 03:59:59 for SAP Solutions UTC 1.2.7 RH00008 Physical/Virtual Premium Não 2025-07-28 03:59:59 Nodes UTC 1.2.8 RH00009 Physical/Virtual Standard Não 2025-07-28 03:59:59 Nodes UTC 2.2. Datacenter Alternativo 2.2.1. Para promover a continuidade dos serviços de TI, o BNDES possui um data center alternativo. No data center alternativo, os servidores físicos estão disponíveis para uso por soluções de alta disponibilidade, contingência e teste de simulação de contingência. 2.2.2. No uso por soluções de alta disponibilidade, as máquinas virtuais permanecem ativas, como integrantes de um nó da solução, e são licenciadas da mesma forma que as demais que estão no data center principal. 2.2.3. Nos casos de contingência ou teste de simulação de contingência, ocorre a indisponibilidade dos recursos de TI do data center principal, momento em que os serviços que normalmente executam no datacenter principal podem ser ativados no data center alternativo. 2.2.4. Os servidores físicos que utilizam o RHEL podem ser desativados no data center principal e ativados em outro hardware no data center alternativo, assim como as máquinas virtuais podem ser migradas para processamento em servidores hospedeiros (hosts) localizados no data center alternativo. 2.2.5. Anualmente são realizados testes de ativação dos servidores físicos e virtuais no datacenter alternativo para simulação de contingência. 2.2.6. As subscrições adquiridas para os servidores físicos e para os servidores hospedeiros de máquinas virtuais devem permitir o licenciamento do processamento, em situação de contingência e execução de testes, em outro hardware localizado no data center alternativo, sem custo adicional. 2.2.7. O quantitativo de subscrições contratadas já inclui subscrições necessárias para a processamento de máquinas virtuais que permanecem ativas no data center alternativo, como parte de soluções de alta disponibilidade. ATI/DESET 26 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_27',[27],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.3. Serviço de Suporte Técnico e Atualização 2.3.1. A subscrição de serviços de atualização e suporte do Red Hat Enterprise Linux deve incluir serviço de suporte técnico oficial da Red Hat e o serviço de atualização do sistema operacional, bem como acesso às bases de conhecimento do produto. 2.3.2. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 24 horas por 7 dias (24x7), inclusive em feriados e finais de semana, para as subscrições licenciadas na modalidade Premium. 2.3.3. O serviço de suporte técnico para abertura e acompanhamento dos chamados técnicos deve ser prestado em regime de 9 horas por 5 dias (9x5) para as subscrições licenciadas na modalidade Standard. 2.3.4. O serviço de suporte técnico compreende, no mínimo, o suporte técnico do fabricante, prestado de modo remoto por telefone disponibilizado pela CONTRATADA e através da Internet para tratar incidentes e investigações de problemas relacionados aos respectivos softwares. 2.3.5. O serviço de suporte envolverá, ainda, a prestação das seguintes atividades necessárias para garantir a operação contínua do software: 2.3.5.1. Resolução de incidentes e problemas; 2.3.5.2. Resolução de problemas de desempenho; 2.3.5.3. Resolução de problemas que limitem ou impeçam o desenvolvimento e/ou execução das aplicações do BNDES que façam uso efetivo das funcionalidades do sistema operacional. 2.3.5.4. Esclarecimentos relativos à utilização e configuração de funcionalidades; 2.3.5.5. Esclarecimentos relativos à subscrição do software e conformidade do ambiente do BNDES em relação às regras definidas pelo fabricante; 2.3.5.6. Comunicado sobre a descoberta de erros (bugs) no software, seus possíveis impactos e respectivas correções (patches); 2.3.6. O atendimento deverá ser prestado em idioma português do Brasil ou inglês. 2.3.7. Não será permitido acesso remoto a partir de redes externas ao BNDES para a execução do serviço de suporte técnico. Entretanto, em situações excepcionais onde haja o interesse e a autorização do BNDES, poderá ser utilizado este recurso, estando este condicionado ao uso de ferramentas homologadas pelo BNDES e de controles por este estabelecidos. 2.3.8. O BNDES pode efetuar um número ilimitado de chamados de suporte durante a vigência do contrato para suprir suas necessidades de utilização do software. ATI/DESET 27 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_28',[28],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 2.3.9. O serviço de atualização compreende, no mínimo, a disponibilização dos conjuntos de correções de software, aprimoramentos funcionais (patches e fixes), novas versões e releases dos softwares, bem como a respectiva documentação. 3. VIGÊNCIA, PRAZOS E CONDIÇÕES DE ENTREGA 3.1. A vigência do Contrato será de 24 (vinte e quatro) meses a contar da data de sua assinatura ou de 16/07/2025, o que ocorrer por último, prorrogável até o limite legal de 60 (sessenta) meses. 3.2. O BNDES informará à contratada anualmente a quantidade de subscrições, de cada tipo, necessárias para ativação, respeitando os quantitativos mínimos e máximos, 3.3. As subscrições devem ser ativadas de modo que não ocorra a descontinuidade ou sobreposição em relação àquelas fornecidas no ano anterior. 3.4. A CONTRATADA deve ativar o serviço junto à Red Hat em até 10 dias corridos, contados da solicitação do BNDES. 3.5. Após a comprovação da ativação das subscrições de serviços de atualização e suporte, o BNDES emitirá o Termo de Recebimento Provisório das subscrições em até 5 (cinco) dias úteis. 3.6. Todas as subscrições de serviços de atualização e suporte do sistema operacional e componentes do objeto deverão ser fornecidas com a documentação comprobatória do direito de utilização em nome do BNDES. 3.7. A Comissão de Recebimento terá o prazo de até 5 (cinco) dias úteis após emissão do Termo de Recebimento Provisório, para verificação da adequação da solução aos critérios definidos nestas Especificações Técnicas. Após tal verificação, será emitido o Termo de Recebimento Definitivo. 3.8. Esta comprovação deverá ser emitida anualmente, dentro do período de vigência do serviço de atualização e suporte do sistema operacional RHEL. 4. ACORDO DE NÍVEL DE SERVIÇO 4.1. Ao abrir um chamado, o BNDES deve classificá-lo de acordo com o seu nível de severidade, conforme apresentado na tabela a seguir: ATI/DESET 28 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_29',[29],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Severidade e Descrição Urgente Um problema que afeta gravemente o uso do software em um ambiente de produção (tal como a perda de dados de produção ou o não funcionamento dos sistemas de produção). A situação interrompe suas operações comerciais e não existe nenhuma solução alternativa. Alta Um problema em que o software continua funcionando, mas seu uso em um ambiente de produção está severamente reduzido. A situação está causando um alto impacto em algumas partes das suas operações comerciais e não existe nenhuma solução alternativa. Média Um problema que envolve a perda parcial e não crítica do uso do software em um ambiente de produção ou desenvolvimento. Tratando-se de ambientes de produção, o problema caracteriza-se quando há um impacto médio ou baixo nos seus negócios, mas suas atividades continuam em funcionamento, inclusive por meio do uso de uma solução alternativa. Tratando-se de ambientes de desenvolvimento, o problema caracteriza-se quando o projeto deixa de continuar ou de migrar para o ambiente de produção. Baixa Questões de uso geral, notificações de um erro de documentação ou recomendações para um futuro aperfeiçoamento ou modificação de produto. Para ambientes de produção, quando houver um impacto baixo para nulo nos seus negócios, ou no desempenho ou funcionalidade do seu sistema. Para ambientes de desenvolvimento, quando houver um impacto médio para baixo nos seus negócios, mas suas atividades continuarem em funcionamento, inclusive através de uma solução alternativa. 4.2. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Premium: Severidade Regime Tempo para início de atendimento Urgente 24x7 1 hora Alta 24x7 2 horas Média 9x5 4 horas Baixa 9x5 8 horas ATI/DESET 29 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_30',[30],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 4.3. A CONTRATADA deve garantir os Níveis Mínimos de Serviço definidos na tabela abaixo, que serão apurados pelo BNDES durante a prestação do serviço de Suporte técnico na modalidade Standard: Severidade Regime Tempo para início de atendimento Urgente 9x5 1 hora Alta 9x5 4 horas Média 9x5 1 dia Baixa 9x5 2 dias 4.4. No Regime 24x7, o tempo para início do atendimento é contabilizado de forma ininterrupta, ou seja, os tempos serão computados normalmente, mesmo fora do horário comercial e em fins de semana e feriados. 4.5. No Regime 9x5, o tempo para início do atendimento compreende apenas o horário entre 9h e 18h, no horário de Brasília, em dias úteis. Desta forma, por exemplo, um chamado de severidade Alta aberto às 17h de uma segunda-feira, deverá ter seu atendimento iniciado até às 12h do dia seguinte. Neste regime, 1 dia equivale a 9 horas, correndo apenas dentro do intervalo de horário definido. 4.6. A CONTRATADA deve seguir a classificação inicial realizada pelo BNDES, devendo observar os tempos de início de atendimento anteriormente elencados. 4.6.1. No decorrer do seu ciclo de vida, ou seja, até a sua resolução, o chamado poderá sofrer reclassificação pelo BNDES quanto à sua severidade no processo de diagnóstico. 4.6.2. A CONTRATADA poderá pleitear a reclassificação com base em evidências técnicas que justifiquem esta alteração, que deverão ser analisadas e aprovadas ou não pela equipe técnica do BNDES. 5. CONDIÇÕES DE PAGAMENTO 5.1. O BNDES efetuará o pagamento referente aos serviços de garantia de atualização e suporte remoto, de forma antecipada em duas parcelas anuais, conforme abaixo: 5.1.1. Primeiro ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES; 5.1.2. Segundo ano: Mediante comprovação de que o Contratado firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES. ATI/DESET 30 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_31',[31],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 5.2. O pagamento a ser efetuado em favor da CONTRATADA estará sujeito, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pela CONTRATADA. 5.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes aos ajustes de pagamentos, às multas e indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA. 6. AJUSTES DE PAGAMENTO 6.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos na Seção 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: 6.1.1. Para cada hora de atraso nas solicitações de Severidade urgente e alta será aplicado desconto de 0,5% sobre o valor da fatura anual correspondente; 6.1.2. Para cada hora comercial de atraso nas solicitações de Severidade média e baixa será aplicado desconto de 0,05% sobre o valor anual correspondente; 6.1.3. O desconto, caso o atraso se constitua em fração de hora, será aplicado conforme a seguinte tabela: Intervalo (em Fração de hora a ser minutos de atraso) considerada no desconto De 0 a 15 0,25 De 16 a 30 0,50 De 31 a 45 0,75 De 46 a 60 1 6.1.4. Caso os ajustes no valor anual ultrapassem o limite permitido no contrato, a CONTRATADA estará sujeita às penalidades descritas no Item 7. 6.2. Os ajustes calculados no item 6.1 serão aplicados sobre o valor da fatura anual correspondente à competência posterior àquela da ocorrência de violação dos níveis de serviço. 6.3. Após o pagamento correspondente ao último período de 1 ano, na ausência de pagamento posterior, a CONTRATADA estará sujeita a penalidade descrita no item 7.1.3, sem prejuízo para a aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 6.1. ATI/DESET 31 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_32',[32],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 7. PENALIDADES 7.1. Em caso de descumprimento das exigências expressamente formuladas pelo BNDES ou inobservância de quaisquer obrigações contratuais e/ou legais, sem motivo justificado, a CONTRATADA ficará sujeita às seguintes penalidades: 7.1.1. Advertência; 7.1.2. Multa de até 0,2% (dois décimos por cento) por dia corrido de atraso no fornecimento das subscrições para o primeiro ano de contrato e por dia de descontinuidade no fornecimento de subscrições para os anos subsequentes de contrato; 7.1.3. Multa no valor do ajuste de pagamento, conforme o cálculo do item 6.1, para o caso de descumprimento dos níveis de serviço referente ao último ano contratual, na ausência de pagamento posterior, conforme o item 6.3; 7.1.4. Multa de 0,1%, para o caso de ajuste de pagamento ultrapassar o limite do item 6.1, por hora de atraso até o limite de 30% do valor global do contrato; 7.1.5. Multa de até 10%, apurada de acordo com a gravidade da infração, incidente sobre o valor global do Contrato; e 7.1.6. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a dois anos, apurado em razão da natureza e gravidade da infração cometida. 7.2. O valor da multa poderá ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relação à CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferença será cobrada na forma da lei. 7.3. Em qualquer hipótese de aplicação de sanções serão assegurados à CONTRATADA o contraditório e a ampla defesa, observado o disposto no Regulamento de Licitações e Contratos do BNDES. 7.4. O total das multas aplicadas não poderá exceder a 30% do valor global do contrato. 7.5. A aplicação das sanções previstas não impede a extinção do Contrato pelo BNDES nas hipóteses legalmente previstas e conforme estabelecido naquele instrumento. 8. REAJUSTE 8.1. O Contrato poderá ser reajustado anualmente, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. ATI/DESET 32 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_33',[33],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 8.2. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no Contrato. 9. DOCUMENTAÇÃO PARA ACEITAÇÃO DA PROPOSTA DE PREÇO 9.1. Os Licitantes deverão apresentar Planilha de Preços, observando o modelo a seguir, contendo valores unitários anuais e totais. Item Código Tipo de Tipo de Resilient Qtd Valor Valor Anual Subscrição Suporte Storage Unitário Máxima Anual Virtual 1.2.1 RH00021 Premium Sim 10 (A0) (A = 10 x A0) Datacenter Virtual 1.2.2 RH00022 Standard Sim 5 (B0) (B = 5 x B0) Datacenter Virtual 1.2.3 RH00006 Premium Não 17 (C0) (C = 17 x C0) Datacenter Virtual 1.2.4 RH00007 Standard Não 4 (D0) (D = 4 x D0) Datacenter Virtual 1.2.5 RH00767 Datacenter for Premium Não 6 (E0) (E = 6 x E0) SAP Solutions Virtual 1.2.6 RH00768 Datacenter for Standard Não 5 (F0) (F = 5 x F0) SAP Solutions Physical/ 1.2.7 RH00008 Premium Não 20 (G0) (G = 20 x G0) Virtual Nodes Physical/ 1.2.8 RH00009 Standard Não 17 (H0) (H = 17 x H0) Virtual Nodes Total Anual (T = A+B+C+D+E+F+G+H) Valor Global (T * 2) ATI/DESET 33 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_34',[34],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 9.2. Nos preços cotados devem estar incluídas todas as despesas com encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicáveis, necessários ao integral cumprimento do objeto contratado. 9.3. Caso a LICITANTE VENCEDORA não seja o próprio fabricante da solução, deverá ser apresentada declaração da própria LICITANTE, ou do fabricante, de que está autorizada pelo fabricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais junto ao fabricante (registro de oportunidade). 9.4. A Proposta de Preço deverá ser redigida em língua portuguesa, salvo quanto às expressões técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sendo firme e precisa, sem alternativas de preços ou qualquer outra condição que induza o julgamento a ter mais de um resultado, com todos os preços expressos em Reais (R$). 9.5. A Proposta de Preço deverá ter prazo de validade não inferior a 60 (sessenta) dias corridos. 10. VALOR ESTIMADO DA LICITAÇÃO 10.1. O valor global máximo estimado para a contratação é de até R$ 4.120.469,52 (quatro milhões, cento e vinte mil, quatrocentos e sessenta e nove reais e cinquenta e dois centavos), conforme tabela a seguir. ATI/DESET 34 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_35',[35],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Valor Quantidade Valor Total Código Meses Unitário Máxima Anual(R$) Anual (R$) Virtual Datacenter RH00021 Premium R$ 39.420,50 10 R$ 394.205,00 RS Virtual Datacenter RH00022 R$ 28.965,00 5 R$ 144.825,00 Standard RS Virtual Datacenter RH00006 R$ 31.405,47 17 R$ 533.892,99 Premium Virtual Datacenter RH00007 R$ 23.645,49 4 R$ 94.581,96 Standard Virtual Datacenter RH00767 for SAP Solutions R$ 55.198,50 6 R$ 331.191,00 Premium RH00768 Virtual Datacenter for SAP Solutions R$ 45.917,52 5 R$ 229.587,60 Standard Physical/ Virtual RH00008 R$ 10.180,80 20 R$ 203.616,00 Nodes Premium Physical/ Virtual RH00009 R$ 7.549,13 17 R$ 128.335,21 Nodes Standard Total anual R$ 2.060.234,76 Valor Global R$ 4.120.469,52 11. GARANTIA CONTRATUAL 11.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente ATI/DESET 35 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',1,'page_36',[36],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. ATI/DESET 36 Elaborado por: Revisado por: Igor de Souza Pontes Marcio dos Santos Fernandes Alexandre Britto Goulart Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviço ATI/DESET/GPRO').
annex_document_status('contrato_ocs_275_2025',2,'executed_contract_annex').
annex_source_unit('doc_ocs_275_2025',2,'page_37',[37],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II – PROPOSTA 37').
annex_source_unit('doc_ocs_275_2025',2,'page_38',[38],'Telefone e WhatsApp: (41) 2118-7021 \\. 11-io.4T.4 @vsdata.com.br / governo@vsdata.com.br li MATRIZ - Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 9 PROPOSTA COMERCIAL AO PREGÃO ELETRÔNICO N º 018/2025 - BNDES Ao, BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES EDITAL DE PREGÃO ELETRÔNICO Nº 018/2025 - BNDES DESCRIÇÃO DO OBJETO OFERTADO: Contratação de subscrições de serviços de atualização e suporte do sistema operacional Red Hat Enterprise Linux with Smart Management, conforme as especificações do edital e seus anexos. UNIDADE DE FATURAMENTO (FILIAL) NOME DA EMPRESA DO LICITANTE: VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ DA EMPRESA DO LICITANTE: 07.268.152/0004-61 ENDEREÇO: ROO. ANTONIO HEIL, 6250, KM 06 GALPAOC MODULO 38 BAIRRO: ITAIPAVA CIDADE/ ESTADO: ITAJAÍ/SC CEP: 88.318-112 CONTATO: SETOR DE LICITAÇÕES TELEFONE: 41 2118-7021 E- MAIL: ~oyerno@ysdata com br @ysdata com br @ysdata com br RESPONSÁVEL PELA ASSINATURA DO CONTRATO/ PREPOSTO: Nome: CARLOS EDUARDO VIANNA SANTOS Cargo: DIRETOR Documento de Identidade: no órgão Expedidor: PROPOSTA COMERCIAL DETALHADA O Licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 2.700.835,96 (dois milhões, setecentos mil, oitocentos e trinta e cinco reais e noventa e seis centavos), observados os valores unitários cotados na tabela a seguir: Tipo de Tipo de Resilient Item Código Qtd Máxima Valor Unitário Anual Valor Anual Subscrição Suporte Storage Virtual 1.2.1 RH00021 Premium Sim 10 R$ 24.758,60 R$ 247.586,00 Datacenter Virtual 1.2.2 RH00022 Standard Sim 5 R$ 18.408,00 R$ 92.040,00 Datacenter Virtual 1.2.3 RH00006 Premium Não 17 R$ 22.116,89 R$ 375.987,13 Datacenter Virtual 1.2.4 RH00007 Standard Não 4 R$ 15.766,29 R$ 63.065,16 Datacenter A VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-fi nanceiro do contrato no caso de majoração da carga tributária efetiva suportada por ela em decorrência do impacto da instituição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Servi s ela l ei Com !ementar 214/2025').
annex_source_unit('doc_ocs_275_2025',2,'page_39',[39],'Telefone e WhatsApp: (41) 2118-7021 \\. 11-io.4T.4 @vsdata.com.br / governo@vsdata.com.br li MATRIZ - Av. Silva Jardim, 2600 - CJ 204 - Curitiba/ PR 9 Virtual 1.2.5 RH00767 Datacenter for Premium Não 6 R$ 34.536,79 R$ 207.220,74 SAP Solutions Virtual 1.2.6 RH00768 Datacenter for Standard Não 5 R$ 28.440,90 R$ 142.204,50 SAP Solutions Physical/ Virtual 1.2.7 RH00008 Premium Não 20 R$ 6.981, 11 R$ 139.622,20 Nades Physical/ Virtual 1.2.8 RH00009 Standard Não 17 R$ 4.864,25 R$ 82.692,25 Nades Total Anual: R$ 1.350.4 17,98 Total Global: R$ 2.700.835,96 Declara ainda, conforme disposto no Anexo I da Instrução Normativa SGD/ME n°01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, a não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Declara que está autorizada pe lo fa bricante para comercializar as subscrições da solução integrante do objeto destas Especificações Técnicas, e de que não obteve vantagens comerciais j unto ao fabricante. Por fim, o Licitante VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA informa que a validade da presente proposta é de 60 (sessenta) dias. CONTAS BANCÁRIAS: VSDATA FILIAL SC BANCO CNPJ AG ÊNCIA C/C ITAÚ 07.268.152/0004-61 548 78012-1 BANCO DO BRASIL 07.268.152/0004-61 3406-1 5832-7 CAIXA 07.268.152/0004-61 4267 405224-0 ltajaí/SC, 17 de julho de 2025. LETICYA HILARIO RADDI Assinadodeformadigital porlETICYA HILARIO RADDI MI M IRA ■ 0ac1os, 2025.01.1 115:58:45 -03•00· VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA CNPJ 07.268.152/0004-61 Leticya Hilário Raddi Mira Rc t 1 1 • • · · · - 1 CPF Diretora de Alianças e Operações Procuradora A VS DATA COMÉRCIO & DISTRIBU IÇÃO LTDA informa que fica assegurado o direito da proponente quanto ao reestabelecimento do equilíbrio econômico-fi nanceiro do contrato no caso de majoração da carga tributária efetiva suportada por ela em decorrência do impacto da instituição do IBS (Imposto sobre Bens e Serviços) e da CBS (Contribuição Social sobre Bens e Servi s ela Lei Com !ementar 214/2025').
annex_document_status('contrato_ocs_275_2025',3,'executed_contract_annex').
annex_source_unit('doc_ocs_275_2025',3,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Níveis mínimos de serviços contratual por culpa da serviços de suporte e orientação estabelecidos e previsão de Contratada. técnica e aplicação de ajustes de pagamento e penalidades. penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. 03. O pagamento só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. ATI/DESET 40 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',3,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Variação da inflação. Aumento do custo do produto 01. Planejamento orçamentário. e/ou do serviço. Perda da condição de parceira Período sem cobertura dos 01. Negociação com fabricante comercial do fabricante por serviços de suporte e orientação para manter a prestação do parte da Contratada, ou outra técnica. serviço. condição da Contratada que I. Contratação do serviço impossibilite o seu remanescente. relacionamento com a fabricante. ATI/DESET 41 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
annex_source_unit('doc_ocs_275_2025',3,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Descrição Consequência Medidas Mitigadoras Alterações no modelo de Possível alteração no número 01. Negociação com fabricante comercialização e prestação do de chamados que podem ser para se adequar ao novo serviço pela fabricante. abertos e eventual aumento do modelo. custo para prestação do serviço. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação necessário, ou ainda de com valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. ATI/DESET 42 Elaborado por: Revisado por: Alexandre Britto Goulart Roberto P. Nemirovsky Coordenador. de Serviço Gerente ATI/DESET/GPRO ATI/DESET/GPRO').
annex_document_status('contrato_ocs_275_2025',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_275_2025',4,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV – TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS VS DATA COMÉRCIO & DISTRIBUIÇÃO LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 275/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 43').
annex_source_unit('doc_ocs_275_2025',4,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 275/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 275/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 275/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 44').
annex_source_unit('doc_ocs_275_2025',4,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 275/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 45').
annex_source_unit('doc_ocs_275_2025',4,'page_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 275/2025. DE ACORDO, RESPONSÁVEL 46').
annex_document_status('contrato_ocs_275_2025',5,'template_not_executed').
annex_source_unit('doc_ocs_275_2025',5,'page_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V – MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 275/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 47').
annex_source_unit('doc_ocs_275_2025',5,'page_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 275/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 275/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 275/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso 48').
annex_source_unit('doc_ocs_275_2025',5,'page_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 275/2025, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 49').
annex_source_unit('doc_ocs_275_2025',5,'page_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 275/2025, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 50').
annex_source_unit('doc_ocs_275_2025',4,'clausula_primeira',[43],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 275/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_275_2025',4,'clausula_primeira','c275_2025_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_275_2025','c275_2025_norm_0022','ANEXO IV / CLÁUSULA PRIMEIRA','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 275/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c275_2025_norm_0022','contrato_ocs_275_2025').
annex_provenance('c275_2025_norm_0022','doc_ocs_275_2025',4,'clausula_primeira',[43]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c275_2025_norm_0022','duty_to_act','c275_2025_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c275_2025_norm_0022','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
legal_relation_instance('c275_2025_norm_0022','duty_to_act','c275_2025_provider','maintain_confidentiality_of_private_bndes_system_information').
instance_of('c275_2025_lm_0022','duty_to_act').
instance_of('c275_2025_lm_0022','hsp_burden_or_lack').
legal_moment_source('c275_2025_lm_0022','c275_2025_norm_0022').
legal_moment_bearer('c275_2025_lm_0022','c275_2025_provider').
legal_moment_action('c275_2025_lm_0022','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c275_2025_lm_0022','none').
legal_moment_part_of_agreement('c275_2025_lm_0022','contrato_ocs_275_2025').
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_40_102','Riscos atinentes ao tempo da execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Níveis mínimos de serviços estabelecidos e previsão de ajustes de pagamento e penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. 03. O pagamento só é efetuado após a comprovação da ativação do serviço de atualização e suporte técnico no sistema de licenciamento do fabricante.','Contratada').
contract_risk_allocation_source('c275_2025_risk_40_102','doc_ocs_275_2025',40,102).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_40_103','Riscos atinentes ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de assistência técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c275_2025_risk_40_103','doc_ocs_275_2025',40,103).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_40_202','Riscos atinentes ao tempo da execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de assistência técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('c275_2025_risk_40_202','doc_ocs_275_2025',40,202).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_41_102','Riscos atinentes ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.','BNDES').
contract_risk_allocation_source('c275_2025_risk_41_102','doc_ocs_275_2025',41,102).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_41_202','Riscos da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('c275_2025_risk_41_202','doc_ocs_275_2025',41,202).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_41_203','Riscos da Atividade Empresarial','Variação da inflação.','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.','Contratada').
contract_risk_allocation_source('c275_2025_risk_41_203','doc_ocs_275_2025',41,203).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_41_302','Riscos da Atividade Empresarial','Variação da inflação.','Aumento do custo do produto e/ou do serviço.','01. Planejamento orçamentário.','BNDES').
contract_risk_allocation_source('c275_2025_risk_41_302','doc_ocs_275_2025',41,302).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_41_303','Riscos da Atividade Empresarial','Perda da condição de parceira comercial do fabricante por parte da Contratada, ou outra condição da Contratada que impossibilite o seu relacionamento com a fabricante.','Período sem cobertura dos serviços de suporte e orientação técnica.','01. Negociação com fabricante para manter a prestação do serviço. I. Contratação do serviço remanescente.','BNDES').
contract_risk_allocation_source('c275_2025_risk_41_303','doc_ocs_275_2025',41,303).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_42_102','Riscos da Atividade Empresarial','Alterações no modelo de comercialização e prestação do serviço pela fabricante.','Possível alteração no número de chamados que podem ser abertos e eventual aumento do custo para prestação do serviço.','01. Negociação com fabricante para se adequar ao novo modelo.','BNDES').
contract_risk_allocation_source('c275_2025_risk_42_102','doc_ocs_275_2025',42,102).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_42_202','Riscos Técnicos e Operacionais','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação da solução.','01. Mapeamento de customizações e planejamento das ações de implementação.','BNDES').
contract_risk_allocation_source('c275_2025_risk_42_202','doc_ocs_275_2025',42,202).
contract_risk_allocation('contrato_ocs_275_2025','c275_2025_risk_42_302','Riscos Tributários e Fiscais','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c275_2025_risk_42_302','doc_ocs_275_2025',42,302).
