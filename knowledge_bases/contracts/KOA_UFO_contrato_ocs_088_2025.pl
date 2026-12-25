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

% === ABox: OCS 088/2025 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_088_2025','Contrato_OCS_088_2025.pdf','bdd7eb3a0ea53554bd6326cfcb7ec588aae65b20552b89126deb76baafeb2ad2',100).
fkm_document_for_contract('doc_ocs_088_2025','contrato_ocs_088_2025').
source_page('doc_ocs_088_2025',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 088/2025 CONTRATO SAP Nº 4400006353 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA, NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede em Rodovia SP -101- trecho Campinas – Monte Mor, Km 9 – Hortolândia – SP, CEP 13185-900, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78 e filial em Avenida Pasteur, 138/146 – Rio de Janeiro – RJ, CEP 22.296- 900, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0001-56, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitação nº 014/2025 - BNDES, autorizado em 07/03/2025, por intermédio da IP ATI/DESET nº 004/2025, de 28/02/2025, conforme previsão orçamentária sob as rubricas n° 3101700010, 3101700020 e 3101700021, centro de custos nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: 1').
source_page('doc_ocs_088_2025',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de manutenção de hardware para os Mainframes principal e de contingência, bem como a cessão de uso de licença do software z/OS e seus componentes, cessão de uso de licença do software COBOL, cessão de uso de licença do software DITTO, suporte técnico do software IBM Workload Scheduler Server, além do serviço de telessuporte aos softwares contratados, conforme especificações constantes do Projeto Básico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de até 12 meses, a contar de 16/03/2025 ou da data de sua assinatura, o que ocorrer por último, observando-se os seguintes prazos de execução: a) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de manutenção do hardware referente ao mainframe principal; b) Até 3 (três) meses, a partir da vigência do Contrato, para o serviço de manutenção de hardware referente ao mainframe de contingência; c) Até 12 (doze) meses, a partir da vigência do Contrato, para a cessão de uso de licença dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU; d) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de suporte técnico para o software IBM Workload Scheduler (IWS); e e) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de telessuporte para os softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e seus componentes. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Projeto Básico (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. 2').
source_page('doc_ocs_088_2025',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Projeto Básico) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Projeto Básico) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com o apoio dos membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Projeto Básico) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 7.462.684,53 (sete milhões, quatrocentos e sessenta e dois mil, seiscentos e oitenta e quatro reais e cinquenta e três centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. 3').
source_page('doc_ocs_088_2025',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Projeto Básico) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. 4').
source_page('doc_ocs_088_2025',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; 5').
source_page('doc_ocs_088_2025',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: 6').
source_page('doc_ocs_088_2025',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/03/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI (Índice de Custo de Tecnologia da Informação), sobre o preço referido na Cláusula de Preço deste Instrumento. 7').
source_page('doc_ocs_088_2025',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; 8').
source_page('doc_ocs_088_2025',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 373.134,23 (trezentos e setenta e três mil, cento e trinta e quatro reais e vinte e três centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; 9').
source_page('doc_ocs_088_2025',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. 10').
source_page('doc_ocs_088_2025',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. 11').
source_page('doc_ocs_088_2025',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; 12').
source_page('doc_ocs_088_2025',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato; XII. apresentar, em até 10 (dez) dias úteis após a assinatura do contrato, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. Informar ao BNDES sobre a publicação de novas datas de descontinuação de serviços relacionados aos equipamentos e softwares componentes do objeto contratado e de suas atualizações pela fabricante, com no mínimo de seis meses de antecedência; XIV. No início da prestação dos serviços, a Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da Contratada que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em 13').
source_page('doc_ocs_088_2025',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos 14').
source_page('doc_ocs_088_2025',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; 15').
source_page('doc_ocs_088_2025',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros 16').
source_page('doc_ocs_088_2025',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; V.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VI.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; VIII.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; IX.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; X.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XI.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as 17').
source_page('doc_ocs_088_2025',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIII.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro Na contratação proposta, em relação à proteção e acesso de dados pessoais, a Contratada não exercerá papel de Controlador, ou seja, de "pessoa natural ou jurídica, de direito público ou privado, a quem competem as decisões referentes ao tratamento de dados pessoais", mas exercerá apenas papel de Operador, ou seja, de "pessoa natural ou jurídica, de direito público ou privado, que realiza o tratamento de dados pessoais em nome do controlador, exercendo atividade de tratamento no âmbito de contrato ou instrumento congênere. O papel de Controlador no Contrato será exercido pelo BNDES. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, 18').
source_page('doc_ocs_088_2025',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de o Coordenador da (ATI/DESET/GPRO), a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; 19').
source_page('doc_ocs_088_2025',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. X. O BNDES deve enviar à CONTRATADA, no início de cada mês, o relatório de sub- capacidade do Mainframe em uso como principal. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. 20').
source_page('doc_ocs_088_2025',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: 21').
source_page('doc_ocs_088_2025',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 I. advertência; II. multa, de acordo com o Anexo I (Projeto Básico); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada à 10% do valor global do contrato. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 22').
source_page('doc_ocs_088_2025',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Projeto Básico). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Projeto Básico (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. 23').
source_page('doc_ocs_088_2025',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; 24').
source_page('doc_ocs_088_2025',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e XIII na hipótese de aquisição de uma nova solução com o fabricante IBM para substituir a solução atual. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I – Projeto Básico Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 25').
source_page('doc_ocs_088_2025',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA Testemunhas: __________________________________ __________________________________ 26').
source_page('doc_ocs_088_2025',27,'@)BNDES 1.1. 1.2. 1.3. 1.4. 1.5. 2.1, 2.1.1. 2.1.2. 2.1.3. 2.1.4. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 ANEXO I - PROJETO BASICO OBJETO Contratac¢ao do servigo de manutengao ao equipamento Mainframe principal por 12 meses. Contratagéo do servico de manutencgdo ao equipamento Mainframe de contingéncia por 3 meses. Contratacdo de cess&o de uso de licenga dos softwares z/OS, COBOL, DITTO e seus Componentes para capacidade de 145 MSU por 12 meses. Contratacdo do servico de suporte técnico para o software IBM Workload Scheduler (IWS) por 12 meses. Contratacdo do servico de telessuporte para os softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e seus componentes por 12 meses. DESCRICAO DO OBJETO DESCRIGAO DOS EQUIPAMENTOS A solucgdo de processamento de ambiente de grande porte é composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe Business Class, modelo z14-3907-ZR1. O Mainframe principal é do tipo IBM Mainframe Business Class, modelo z14- 3907-ZR1-NO3, com capacidade de processamento de 145 (cento e quarenta e cinco) MSU e 1.166 (um mil, cento e sessenta e seis) MIPS. O Mainframe de contingéncia é do tipo IBM Business Class, modelo z14-3907- ZR1-A01, com a mesma capacidade do principal, licenciada como CBU (Capacity BackUp). Cada Mainframe possui as seguintes caracteristicas técnicas: 2.1.4.1. Possui 64 gigabytes de memoria principal ativa e disponivel para uso nas LPARs. 2.1.4.2. Possui os processadores listados na tabela a seguir, todos independentes um dos outros: 27').
source_page('doc_ocs_088_2025',28,'A] BND ES Classificagdo: Documento Ostensivo (Lei n? 13.303/2016) a: Unidade Gestora: AJI/JULIC/GLIC3 Quantidade | Tipo 3 cP Para uso geral, totalizando, no minimo de 145 MSU e 1.166 MIPS. 1 ziIP Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping). 2 SAP (System Assist Processor) 2.1.5. Os Mainframes possuem as conexées listadas nas tabelas a seguir: 2.1.5.1. Mainframe principal: 2.1.5.2. Quantidade Tipo 2 OSA-Express6S 10 GbE Ethernet Para acesso a rede do BNDES. OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe. OSA-Express6S 1000BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express16 10KM LX Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfaces de 4 Gbps e 8 Gbps. FICON Express16 SX Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps Mainframe de contingéncia: Quantidade Tipo 2 OSA-Express6S 10 GbE Ethernet Para acesso a rede do BNDES. 28').
source_page('doc_ocs_088_2025',29,'@)BNDES 2.1.6. 2.2. 2.2.1. 2.2.2. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 Quantidade | Tipo 2 OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe. 6 OSA-Express6S 1000BASE-T Dispostas em placas independentes de 2 portas cada, para acesso a rede 10 FICON Express16 10KM LX Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 8 Gbps. 8 FICON Express16 SX Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 4 e 8 Gbps. Cada Mainframe possui console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack, padrao 19 polegadas, instalados nos mesmos racks dos Mainframes. SERVICO DE MANUTENCAO DOS MAINFRAMES O servigo de manutencao consiste na realizac¢do de reparos e na substituigdo de qualquer peca, componente ou acessorio dos Mainframes que compdem a solucdo, com o objetivo de garantir a perfeita operacdo da solucdo. O servicgo de manutengao também engloba: 2.2.2.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pe¢as, componentes e acessérios, bem como define nivel de servico para inicio de atendimento e resolugdo dos problemas relatados nesses chamados. 2.2.2.2. Os servicos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter o equipamento em plena operacao. 29').
source_page('doc_ocs_088_2025',30,'@)BNDES 2.2.3. 2.2.4. 2.2.5. 2.2.6. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 Durante o periodo de vigéncia do servico de manutencdo, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de origem ou de projeto, observando que: 2.2.3.1. As pecas, componentes e acessdrios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicdo, tais como transporte, tributos, seguros e quaisquer outras. 2.2.3.2. Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo desempenho e caracteristicas daqueles originalmente fornecidos. 2.2.3.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA devera efetuar a reposi¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores ao daqueles descontinuados. 2.2.3.4. O tempo necessdrio ao recebimento das pecgas, componentes ou acessorios nado sera descontado do tempo para resolucdo do chamado, para efeito de avaliacdo dos niveis de servico. O servigo de manutengao deve: 2.2.4.1. Ser prestado pelo fabricante dos Mainframes. 2.2.4.2. Ser prestado por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades demandadas; A CONTRATADA deve realizar manuteng¢do preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que os Mainframes fiquem_ indisponiveis ou tenham o seu desempenho significativamente reduzido. A manutengao preventiva deve: 2.2.6.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupcdo do funcionamento do Mainframe. 2.2.6.2. Ser agendada com antecedéncia minima de 72 horas quando implicar na indisponibilidade ou interrupcdo do funcionamento do Mainframe. 30').
source_page('doc_ocs_088_2025',31,'@)BNDES 2.2.7. 2.2.8. 2.3. 2.3.1. 2.3.2. 2.3.3. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 2.2.6.3. Ser realizada em dia e horario previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do Mainframe. O servico de manutengao deve incluir 0 acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solugao dos problemas. As intervengées para manutencgao devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condigdes em caso de falhas, compreendendo: reparo e prevengdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificacées, limpeza interna, teste geral de operacdo, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e corre¢ao/atualizagado de microcddigos e firmwares. CESSAO DE USO DE LICENCA DOS SOFTWARES Z/OS, COBOL, DITTO E COMPONENTES O licenciamento tera como base a capacidade de processamento da solucdo, que é de 145 MSU. Além do Mainframe principal, 0 licenciamento deve contemplar o Mainframe de contingéncia sem custos adicionais, visto que ele é licenciado em modo CBU, portando esta normalmente desligado. 2.3.2.1. O software do Mainframe de contingéncia deve estar licenciado para a execucao de testes, respeitando o limite de uso aplicado na modalidade CBU. 2.3.2.2. O software do Mainframe de contingéncia deve estar licenciado caso ocorra falha do Mainframe principal que enseje a ativagdo do Mainframe de contingéncia, respeitando o limite de uso aplicado na modalidade CBU. A modalidade de cobranga usada na cessdo de uso de licenga dos softwares z/OS, COBOL e seus componentes é a Sub-Capacity AEVWLC (Advanced Entry Variable Workload License Charges). Nesta modalidade de cobranga, o valor a ser pago mensalmente é baseado na maior média de consumo de processamento de um periodo de quatro horas consecutivas aferida no més, limitada a capacidade plena do Mainframe. 31').
source_page('doc_ocs_088_2025',32,'@)BNDES 2.3.4. 2.3.5. 2.4. 2.4.1. 2.4.2. 2.4.3. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 2.3.3.1. Caso o BNDES aplique procedimento para redugdo de capacidade, chamado capping, a nova capacidade passa a limitar o valor a ser pago referente aquele més, conforme apuragao do relatorio SCRT. A modalidade de cobranga usada na cessdo de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cobrado é fixo, independente do consumo efetivo do equipamento. As duas modalidades de cobranca, AEVWLC e TWLC, abarcam também 0 servico de manutencdo e suporte técnico (S&S), possibilitando ao BNDES efetuar chamados telefénicos e receber suporte técnico remoto, atualizagdes de subversdes e correces dos softwares licenciados. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES O servico de suporte técnico (S&S) contempla os softwares da IBM: z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e demais componentes e permite que o BNDES: 2.4.1.1. Abra chamados para resolugao de problemas, pedido de informagées e esclarecimento de duvidas; 2.4.1.2. Receba atualizagdes dos softwares, contendo dentre outros, as corregdes de bugs, corregdes de seguranga e novas funcionalidades disponiveis nos softwares; 2.4.1.3. Acesse os cdédigos-fonte ou executaveis das ultimas versdes e subversGes dos softwares. O servico telessuporte deve permitir a abertura de chamados com, pelo menos, os seguintes objetivos: 2.4.2.1. Auxilio na investigacdo de causa raiz de problemas ocorridos (através, por exemplo, da interpretagdo de “traces” e “dumps”); 2.4.2.2. Orientagdéo a respeito de instalacgdo, atualizagdo e configuracgao de software IBM no grande porte; e 2.4.2.3. Orientagéo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado. A prestacao dos servicos de suporte técnico (S&S) e telessuporte deve ser feita por meio de contato telefénico ou em site disponibilizado pela IBM. 32').
source_page('doc_ocs_088_2025',33,'@)BNDES 2.4.4, 3.2. 4.1. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 Os softwares IBM instalados no Mainframe do BNDES encontram-se atualmente nas seguintes versdes: Software Versao z/OS 2.5 COBOL 6.4 DITTO 1.3 IWS Server 10.1 2.4.4.1. Caso os softwares sejam atualizados para novas versées devidamente suportadas pela IBM, a IBM deve continuar prestando os servicos de suporte técnico (S&S) e telessuporte para as novas vers6es, sem custos adicionais ou qualquer prejuizo para o BNDES. VIGENCIA O prazo de vigéncia do contrato sera de 12 meses, a contar de 16/03/2025 ou da data da assinatura, o que ocorrer depois, observando-se os seguintes prazos de execucdo: 3.1.1. Até 12 meses para o servico de servico de manuten¢ao do equipamento Mainframe principal; 3.1.2. Até 3 meses para o servico de servi¢o de manutengdo do equipamento Mainframe de contingéncia; 3.1.3. Até 12 meses para a cessdo de uso de licenga, servico de suporte e telessuporte dos softwares da IBM. O CONTRATO podera ser rescindido pelo BNDES antecipadamente, antes do término dos prazos fixados, sem qualquer Gnus ou pagamento de indenizacado pelas partes, em data vinculada a data de entrada em vigor do servico de manutencdo dos equipamentos da nova solugdo Mainframe a ser adquirida pelo BNDES, mediante comunicagaéo formal 4 CONTRATADA, com pelo menos 30 (trinta) dias de antecedéncia. LOCAL DA PRESTAGAO DE SERVICO Para o Mainframe principal, a prestagdo de servico deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ. 33').
source_page('doc_ocs_088_2025',34,'@)BNDES 4.2. 4.3. 5.1. 5.2. 5.3. 5.4. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 Para o Mainframe de contingéncia, a prestacdo de servico deve ser realizada em dias Uteis, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito no item 4.1. 4.2.1. Atualmente, o datacenter alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111. Os servigos de manutengdo dos Mainframes, cessGo de uso de licenga de software e o suporte técnico para o software IBM Workload Scheduler (IWS) devem ser prestados nos enderecos descritos nos itens 4.1 e 4.2. O telessuporte dos softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) devem ser prestados remotamente. 4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o local do datacenter principal ou alternativo para outro local, nado ultrapassando 100 km das dependéncias do BNDES (Av. Reptiblica do Chile, 100). 4.3.2. Caso o BNDES altere o enderego dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para o BNDES e sem prejuizo dos niveis de servico. CONDICOES DE PAGAMENTO O pagamento referente ao servic¢o de manuten¢ao do Mainframe principal sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia. O pagamento referente ao servico de manutengdo do Mainframe de contingéncia sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 3 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia. O pagamento referente aos servic¢os de cessdo de uso de licenca de software e suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia. O pagamento referente ao servico de cessdo de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.3.3. A parcela mensal é calculada com base na capacidade efetiva maxima do equipamento em 34').
source_page('doc_ocs_088_2025',35,'@)BNDES 5.5. 5.6. 5.7. 5.8. 5.9. 5.10. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois de cada més. O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu vencimento, e conter sempre o numero do contrato. O BNDES efetuara o pagamento do objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias Uteis, a contar da data de apresentacdo da nota fiscal. As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a corre¢ao dos valores contestados pelo BNDES. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo documento de cobran¢a com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidacao da despesa, aquela sera devolvida a Contratada e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizacdo da situacdo ou reapresentacdo do documento fiscal, ndo acarretando qualquer 6nus para o BNDES. As atividades que devam ser realizadas exclusivamente pela equipe do BNDES nao poderdo ser faturadas pela Contratada. 35').
source_page('doc_ocs_088_2025',36,'@)BNDES 6. 6.1. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 ACORDO DE NIVEL DE SERVICO Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir: Severidade e Descri¢ao Critica Falha critica ou grave (ou risco iminente) que comprometa o funcionamento do equipamento ou software incorrendo em: e Indisponibilidade (total ou parcial) do servigo ou ambiente. e Desempenho muito abaixo do usual que impossibilite 0 uso razoavel do equipamento. e Falha que ocasione perda de dados e seja necessaria a recuperagao via copia de seguranga. e Software ou componente indisponivel ou com _ funcionamento comprometido. Alta Falha que comprometa o funcionamento do equipamento, software ou componente incorrendo em: e Falha de componente redundante critico resultando na formagao de ponto Unico de falha. e Impacto moderado no ambiente. e¢ Desempenho abaixo do esperado. Média Problemas com solucdo de contorno disponivel e que pouco impactam 0 uso ou o desempenho do equipamento ou software, por exemplo: e Falha em canal de comunicac¢do redundante que nao impacte a utilizagdo dos equipamentos. e Problemas que criam algumas restrigdes a operacdo do sistema. Baixa Demais assuntos sem impactos ao uso e operagao do equipamento ou software, incluindo servigos de configuragdéo, resolugdo de duvidas e informagées adicionais. 36').
source_page('doc_ocs_088_2025',37,'@)BNDES 6.2. 6.3. 6.4. 6.5. 6.5.1. 6.5.2. Classificacdo: Documento Ostensivo (Lei n® 13, Unidade Gestora: AJIJULIC/GLIC3 03/2016) A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de manutencao do Mainframe principal: abaixo para o servico de m Limite Severidade | Regime | Resolucdo Anual Critica 24x7 10 horas 2 Alta 24x7 10 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias - A CONTRATADA deve garantir os Niveis Minimos de Si anutencgdo do Mainframe d ervico definidos na tabela le contingéncia: Limite Severidade | Regime | Resolucdo Anual Critica 24x7 24 horas 2 Alta 24x7 24 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias - A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade | Regime | atendimento Resolugao Anual Critica 24x7 2 horas - 2 Alta 9x5 2 horas - 5 Média 9x5 4 horas - 10 Baixa 9x5 11 horas - - Os Niveis Minimos de Servigo serao apurados pelo BNDES durante a prestacado do contrato e devem observar que: Os prazos de atendimento e resolucdo sao contados a partir da abertura do chamado técnico pelo BNDES. Os prazos em regime 24x7 sao contabilizados de forma continua, independente do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sao contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 9h as 18h (horario de Brasilia). 37').
source_page('doc_ocs_088_2025',38,'@)BNDES 6.5.3. 6.5.4. 6.5.5. 6.5.6. 6.6. 6.6.1. 6.6.2. 6.6.3. 6.7. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 7.1. O objetivo dos Niveis Minimos de Servico a serem atingidos pela CONTRATADA no periodo de cobertura mensal é 0 de atender 95% (noventa e cinco por cento) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagdes sobre o andamento dos chamados através da central de atendimento IBM. Uma vez que os servicos serdo prestados em regime ininterrupto, os tempos de solugdo serao computados normalmente, mesmo fora do horario comercial (compreendido entre 9h e 18h) e em fins de semana e feriados. O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecimento do instante de resolugao do problema é realizado pelo BNDES apos analise do relatorio do técnico da Contratada que realizar a intervengdo no equipamento. Entende-se como resolugdo do problema a correcdo do defeito ou a implementacgdo de solugdo de contorno para o retorno dos equipamentos a operacdo. O intervalo de tempo em que o chamado técnico ficar dependendo exclusivamente de acdes do BNDES, tais como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informagées, nao sera considerado no tempo para resolucdo do chamado para efeito de avaliacdo dos niveis de servico. Para o servigo de manutencado dos Mainframes: O atendimento dos chamados técnicos com severidade Critica ou Alta deve ser obrigatoriamente presencial (on-site) e o inicio do atendimento é considerado no momento de chegada do técnico da CONTRATADA ao BNDES. O atendimento dos chamados técnicos com severidade Média e Baixa pode ser realizado através do telefone ou e-mail quando nao for necessaria a realizagao de procedimentos presenciais. O inicio do atendimento é considerado no momento do contato efetuado pelo técnico da CONTRATADA. O tempo necessario ao recebimento das pecas de reposi¢ado nao sera descontado do tempo para resolugdo do chamado, para efeito de avaliacdo dos niveis de servico. A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados técnicos em quantidades superiores ao nivel de servigo acordado. 38').
source_page('doc_ocs_088_2025',39,'@)BNDES 6.8. 6.9. 6.10. 7.1. 7.1.1. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamento de chamados técnicos, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana. A CONTRATADA deve apresentar relatério mensal, em formato eletrénico, contendo as seguintes informagées para cada chamado técnico: a) Numero identificador do chamado técnico; b) Data e hora do inicio e do término do atendimento; c) Descrigado do defeito; d) Providéncias adotadas; e e) Tempo para resposta do inicial do chamado; f) Tempo para resolugdo do chamado, considerando apenas o tempo aferido para questGes de SLA. A CONTRATADA deve apresentar relatério mensal, em formato eletrénico, contendo as seguintes informagées: a) A medida de disponibilidade do equipamento objeto do servico de assisténcia técnica; b) A descrigdo resumida das intervengées corretivas e preventivas; AJUSTES DE PAGAMENTOS Na hipdtese de a CONTRATADA deixar de garantir o acordo nivel de servico previstos na secdo 6, ficara sujeita a aplicagdo de desconto na fatura mensal referente ao(s) servico(s) em que houve descumprimento, conforme os percentuais definidos a seguir: Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias Critica 3% por hora excedente 10% por ocorréncia excedente Alta 2% por hora excedente 10% por ocorréncia excedente Média 3% por dia util excedente 10% por ocorréncia excedente Baixa 2% por dia util excedente - Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima. 39').
source_page('doc_ocs_088_2025',40,'@)BNDES 7.1.2. 7.1.3. 8.1. 8.2. 8.3. 8.4. 8.5. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes. Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO. PENALIDADES Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo justificado, a Contratada ficara sujeita as seguintes penalidades: 8.1.1. Adverténcia; 8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do Contrato; e 8.1.3. Suspensdo temporaria de participacdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infracdo cometida. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei. Em qualquer hipdotese de aplicagdo de sangdes sera assegurado a Contratada o contraditdrio e a ampla defesa. O total das multas aplicadas nado podera exceder a 10% (dez por cento) do valor global do contrato. A aplicagdo das sangdes previstas ndo impede a extingdo do Contrato pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido naquele instrumento. 40').
source_page('doc_ocs_088_2025',41,'@)BNDES 9. 9.1. 9.2. 9.3. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 DOCUMENTAGAO PARA ACEITAGAO DA PROPOSTA DE PREGO A CONTRATADA deve apresentar Planilha de Precos, conforme modelo apresentado a seguir: Valor Meses Valor Total Mensal Servigo de manutencao do Mainframe (AO) 12 meses (A= 12 x AO) principal Servigo de manutencao do Mainframe (BO) 3 meses (B= 3x BO) de contingéncia Cessdo de uso de licenca do software (Co) 12 meses (C=12x CO) z/OS e componentes Cessdo de uso de licenca do software (DO) 12 meses (D=12x D0) COBOL Cessdo de uso de licenca do software (EO) 12 meses (E = 12 x £0) DITTO Servigo de suporte técnico para o (FO) 12 meses (F = 12x FO) software IWS Server Servico de telessuporte para os (GO) 12 meses (G =12x G0) softwares Valor Global (A+B+C+D+E+F+G) Nos precos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a prestacdo dos servicos. A Proposta de Preco devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os precos expressos em Reais (RS). 4').
source_page('doc_ocs_088_2025',42,'@)BNDES 10. 10.1. 10.1.1. 10.1.2. 11. 11.1. 12. 12.1. Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 OBRIGAGOES ESPECIAIS DA CONTRATADA Cabera a Contratada cumprir as disposic¢6es regulamentares pertinentes aos servigos a serem prestados, ficando ainda responsdavel, além de outras obrigacgées estipuladas no contrato e neste Anexo, por: Informar ao BNDES sobre a publicagdéo de novas datas de descontinuacdo de servicos relacionados aos equipamentos e softwares componentes do objeto contratado e de suas atualizagdes pela fabricante, com no minimo de seis meses de antecedéncia. No inicio da prestagdo dos servicos, a Contratada devera designar um profissional responsavel pelo acompanhamento das solicitagées abertas pelo BNDES. Cabera a este profissional supervisionar os técnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuara como o preposto perante o BNDES para assuntos relativos a execucdo dos servigos contratados. A comunicagdo do BNDES com esse profissional sera realizada obrigatoriamente em portugués do Brasil. OBRIGAGOES ESPECIAIS DO BNDES O BNDES deve enviar a CONTRATADA, no inicio de cada més, 0 relatdorio de sub- capacidade do Mainframe em uso como principal. GARANTIA CONTRATUAL A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias uteis, prorrogavel por igual periodo, a critério do BNDES, contado a partir da convocacdo do BNDES. 42').
source_page('doc_ocs_088_2025',43,'@)BNDES Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 ANEXO II —- PROPOSTA 43').
source_page('doc_ocs_088_2025',44,'Proposta Comercial para a Solucado de Software e Servicos Apresentada ao Cliente: Banco Nacional de Desenvolvimento Econémico e Social - BNDES Cédigo do Cliente: 052700 Endereco: Av. Republica do Chile, 100 — CEP: 20031-917 — Rio de Janeiro, RJ CNPJ: 33.657.248/0001-89 Pelo Representante de Vendas: Helio Rodrigo Alves da Silva Endereco de E-mail: heliors@br.ibm.com Data de Emisso da Proposta: 10/03/2025 Numero da Proposta: OO6KaQOO00NTYlelAH Esta Proposta esta condicionada ao aceite, por parte de V.S.as. dos termos e condic¢ées ora fornecidos, até 31/03/2025. A IBM poderd considerar a mesma rejeitada e, reserva-se o direito de recusd-la, dando-a por nao valida, caso a mesma seja devolvida assinada, apos a citada data.').
source_page('doc_ocs_088_2025',45,'IBM BRASIL - Industria, Maquinas e Servicos Ltda. Av. Pasteur, 138/146 - Rio de Janeiro - RJ CEP 22296-900 Tel.: (21) 2132-5252 Internet: WWW.1BM.COM.BR CNPJ:33.372.251/0001-56 IBM BRASIL - Industria, Maquinas e Servicos Ltda Rodovia SP-101 - Trecho Campinas - Monte Mor, Km9 - Hortolandia - SP CEP 13185-900 Tel.: (19)3887-7000 Internet: WWW.IBIM.COM.BR CNP4J: 33.372.251/0062-78 © International Business Machines Corporation 2025 Todos os Direitos Reservados. IBM Corporation O contetido desta Proposta destina-se exclusivamente a andlise do BNDES, nao sendo permitida a sua divulgacdo a qualquer pessoa nado envolvida no projeto a que esta se destina ou a terceiros, sem a autorizagao prévia da IBM Brasil - Industria Maquinas e Servicos Ltda. (IBM). Este documento é de propriedade da IBM, nao sendo permitido o uso, copia ou divulgacao do todo ou parte do seu contetido, para qualquer outro propdsito que nao o de avaliacdo desta Proposta, sem autoriza¢ao prévia e por escrito da IBM. Todas as premissas assumidas na elaboragdo desta Proposta sdo es- tritamente baseadas em informagées fornecidas pelo BNDES. Quaisquer alteragdes que venham a ser realizadas no contetdo das informagées fornecidas, bem como a emissdo / publicacgdo de quaisquer documentos que afetem direta ou indiretamente as premissas aqui referidas e defini- das, implicarao em revisdo, pela IBM, dos termos e condi¢ées aqui propostos. Salvo por imposicao legal, a informagao contida nesta Proposta nao deve ser divulgada fora da organizagdo do BNDES e nao pode ser duplicada, usada ou revelada, no todo ou em parte, para qualquer proposito que nao seja o de avaliagdo da mesma pelo BNDES, ficando entendido que se um contrato for celebrado pela IBM como resultado desta Proposta, o BNDES podera duplicar, usar ou divulgar a informagao conforme disposto no contrato. Esta restrigdo nao limita o direito do BNDES de usar a informacdo contida nesta Proposta quando tal informacao tiver sido obtida de outra fonte sem restri¢ao. Os precos citados aqui refletem os precos atuais da IBM a partir da data da cotacdo, para o mo- delo/configuragao aplicavel. Os Produtos IBM est&o sujeitos a descontinuac¢do mediante aviso sendo certo que alteracdes nas configuragdes dos produtos ou produtos descontinuados podem resultar em alteragées de precos. Este documento e todas as informacées aqui contidas sao fornecidos NO ESTADO, sem garantia, e nada aqui contido, total ou parcialmente, sera considerado como constitui¢do de garantia. As Ma- quinas IBM estao sujeitas as condi¢ées do Certificado de Garantia que acompanha a respectiva Maquina. Os Produtos de Programas IBM sdo fornecidos sob seus respectivos termos de licenga. AIBM nao efetua qualquer declaracgdo que seja a respeito do tratamento contabil do BNDES apli- cavel ao presente contrato e suas condi¢ées de financiamento. A IBM contabiliza a presente de acordo com padrées de contabilidade locais e de acordo com os padrées de contabilidade geral- mente aceitos dos EUA para propésitos de divulgacado de informacées em tal pais. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 2 de 49').
source_page('doc_ocs_088_2025',46,'Na IBM, a responsabilidade social é tratada como Cidadania Corporativa, ou seja, a empresa con- duz os seus processos de negocios de forma a produzir um impacto positivo na sociedade. A Cida- dania Corporativa é para a IBM um imperativo de negocio e faz parte de suas estratégias e opera- ¢6es. Para isso, alinha os negocios, valores sociais e interesse dos investidores com impactos am- bientais, sociais e econdmicos. AIBM tem a Cidadania Corporativa integrada aos negécios, passando por transparéncia e ética na forma de conduzi-los, praticas de Responsabilidade Social, departamentos que tratam de segu- ranga e meio ambiente, investimentos macicos em pesquisas para desenvolver produtos e proces- sos para melhorar o meio ambiente, praticas de recursos humanos considerando as necessidades e individualidades dos empregados, politicas de diversidade, processos de Compras com fornece- dores de minorias, relagdes com Governo discutindo melhorias na sociedade e relagdes com Insti- tuigdes de ensino ajudando a desenvolver as atuais e as futuras geracdes. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 3 de 49').
source_page('doc_ocs_088_2025',47,'Proposta de Software e Servicgos indice 1 ~Precos 11 1.2 1.3 1.4 1s 1.6 Prego Total do Projeto 1.1.1 Prego dos Produtos e Servicgos 1.1.2. Encargos Adicionais 1.1.3 Equilibrio Programagao de Faturamento Condi¢ées de Pagamento 1.3.1 Pagamento 1.3.2. Encargos Moratorios Tributos Reajuste do Prego dos Servicos Encargos por Cancelamento 2 Outros Termos e Condigées 2.1 2.2 2.3 2.4 Prazos Endereco de Faturamento dos Produtos e Servi¢os Endereco de Entrega dos Produtos e Servicos Propriedade e Risco de Perda 3 Termos Contratuais Anexo 1 - Proposta de SW - Encargos zMLC (Monthly License Charges) 14 Anexo 2 — Suplemento De Programas OTC IPLA e Subscrigao e Suporte (S&S) zSeries para Sub-Capacidade 36 Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 4 de 49').
source_page('doc_ocs_088_2025',48,'roposta de Software e Se 1 Precos 1.1 Prego Total do Projeto PRECO TOTAL ESTIMADO DO PROJETO: R$ 7.462.684,53 (sete milhdes, quatrocentos e ses- senta e dois mil, seiscentos e oitenta e quatro reais e cinquenta e trés centavos) Data-Base do Preco: 01/03/2025. 1.1.1 Prego dos Produtos e Servigos Descricao Valor Mensal Meses Valor Total see ISSO) DR c/n gz40coe) Prin | R$ 60.403,87 12 meses A=RS 724.846,44 se unpenes (904281 ain Bodocas) RS 33.829,91 3 meses B=RS$ 101.489,73 Cessdo de uso de licenga do software z/OS e RS 425.186,03 12 meses C= R$ 5,102.232,36 componentes Cess&o de uso de Menca do software CO- RS 33.456,11 12 meses D=R$ 401.473,32 Cessdo de uso de licenca do software DITTO RS 8.394,13 12 meses E=RS$ 100.729,56 Subscrigao e Suporte para o software IWS RS 22,898.83 12 meses F=274.785,96 Server Servico de telessuporte para os softwares RS 63.093,93 12 meses G = R$ 757.127,16 Valor Global RS 7.462.684,53 Os termos de proposta para a Cessao de uso de licenc¢a do software z/OS, COBO! e DITTO es- tao descritos no Anexo 1 - Proposta de SW - Encargos zMLC (Monthly License Charges), e para Subscri¢do e Suporte para o software IWS Server, estao descritos no Anexo 2 - Subscri- Gao e Suporte para o software IWS Server. 1.1.2 Encargos Adicionais Dependendo do Produto, Servigo ou circunstancias particulares, poderdo ser aplicados encar- gos adicionais, como por exemplo, despesas de viagem. Tais despesas compreendem: despe- sas com alimentagado, hospedagem, tempo de permanéncia na localidade, bem como trans- porte aéreo e terrestre, os quais serdo reembolsadas pelo Cliente mediante a apresentacao dos respectivos comprovantes e de faturamento complementar, e desde que a viagem tenha Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 5 de 49').
source_page('doc_ocs_088_2025',49,'‘oposta de Software e Servigos sido previamente solicitada e autorizada pelo Cliente. A estes encargos cobrados a titulo de reembolso de despesas, serdo adicionados todos os tributos incidentes ou que venham a in- cidir sobre tais faturamentos, em conformidade com a legislagao vigente. 1.1.3. Equilibrio As Partes se comprometem a rever o equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposigdo de um 6nus excessivo para qualquer uma delas, re- fletido nos valores e precos dos produtos e servicos objeto deste instrumento. Entre outros, considera-se caracterizado o 6nus excessivo quando o valor do Délar Norte Americano acu- mular uma varia¢ao positiva ou negativa igual ou superior a 5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior a emissdo do presente instrumento e o dia imedi- atamente anterior 4 data do faturamento. A variagado sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informa¢ées do Banco Central do Brasil (SISBACEN), transagado PTAX. Para efeitos de aplicacdo desta disposi¢ao, a Parte que se considerar em desequilibrio contratual deverd notificar a outra até o dia imediatamente an- terior 4 emissdo da fatura, apresentando as razGes que justifiquem seu pedido. Apos esta data, o desequilibrio contratual nado mais poderd ser invocado em relagao a fatura emitida. Fica estabelecido que as Partes terao até 30 (trinta) dias corridos, contados a partir da comu- nicac¢do formal de uma Parte, para chegarem ao acordo com relacao ao precos dos Produtos e/ou Servicos afetados. Findo o prazo acima citado, caso as Partes ndo tenham chegado a um acordo, fica facultado a qualquer das Partes a rescisdo deste instrumento, sendo que neste caso o CLIENTE devera pagar a IBM os Produtos entregues ou ja adquiridos pela IBM, os Ser- vigos prestados até a data da efetiva rescisdo, e eventuais dispéndios comprovadamente in- corridos pela IBM e que nao possam ser recuperados até a efetivacao da rescisdo. 1.2 Programagdo de Faturamento Valor do Preco devido ou % do Preco jo do Evento de Faturamento Servicos de Manutengo Itens A + B 100% (cem por cento) Mensal Software IBM Itens C+D+E+F 100% (cem por centos) Mensal Servicos de Telesuporte Item G 100% (cem por cento) Mensal 1.3 Condigées de Pagamento 1.3.1 Pagamento O pagamento dos encargos sera devido contra apresentacdo da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que sé havera incidéncia de encargos moratorios, caso o referido pagamento nao seja efeti- vado dentro dos prazos previstos no item Encargos Moratorios, abaixo. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 6 de 49').
source_page('doc_ocs_088_2025',50,'Proposta de Software e Servicgos Todos os pagamentos serdo feitos nos bancos autorizados ou a pessoa a quem a IBM conferir procuracao especifica. 1.3.2 Encargos Moratorios Os encargos moratérios, para os casos de encargos mensais, passarao a incidir a partir do primeiro dia do més seguinte em que o servigo foi prestado ou 30 (trinta) dias, contados da data de emissdo da NFF ou Fatura, inclusive, o que ocorrer por ultimo. Para outros encargos (de cardter ndo continuo), os encargos moratérios passar4o a incidir 30 (trinta) dias, contados da data de emissdo da NFF ou Fatura, inclusive. O nao pagamento de quaisquer valores devidos pelo Cliente nos periodos acima mencionados implicard na incidéncia dos seguintes encargos moratorios, até a data do efetivo pagamento: Corregdéo Monetaria com base na evolugdo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposi- ¢do legal ou, por qualquer outro motivo seja impossivel a sua utilizagéo, as Partes concordam na utilizagao do [Indice de Precos ao Consumidor da Fundacao Instituto de Pesquisas Econémicas (IPC-FIPE). Qs encargos moratorios constaraéo do documento de cobran¢a e deverdo ser pagos através desse documento enquanto a fatura permanecer em cobranga bancaria. Poderdo participar das atividades de execu¢Go do objeto da presente Proposta as seguintes filiais IBM: Inscrigao Esta- dual Localidade Endereco A Av. Gov. José Malcher, 815 SBU - SL11 Belém 33.372251/0103-80 ¢13 - Ed. Paladium Center - Nazaré PA | 66055-260 15.000.923-0 Belo Hort 33.372.251/0028-76 | Av: Alvares Cabral, 1741 2° andar MG | 30017-001 | 620.020.210.093 zonte Santo Agostinho SCN Quadra 04 bloco "B" n? 100 torre Brasilia 33.372.251/0100-38 wae pF | 70714-900 | 733.352.200.244 ‘A sala 701 = 102 Curitiba 33.372.251/0080-50 | AY Marechal Deodoro 747 toPAndar | pe | g0020-320 | 1.012.722.814 Rua Adolfo Melo, 35 sala 101/102 Cen- Floriandpolis | 33.372.251/0123-24 tro sc 88015-090 250.166.526 2 |. Fortaleza 33.372.251/0066-00 | AV: Santos Dumont 1789 2 andar Al ce | 60150-160 06.100.082-5 Rodovia SP - 101 —- Trecho Campinas - Hortolandia | 33.372.251/0062-78 Monte Mor - Km 09 sP 13185-900 | 748.000.503.112 Av. Constantino Nery, 4165 Ed.:Empire Manaus 33.372.251/0093-74 Center - 104 - Chapada AM | 69050-002 04106820-3 Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 7 de 49').
source_page('doc_ocs_088_2025',51,'Rua Washington Luiz, 820 - 5¢andar - Porto Alegre | 33.372.251/0069-44 eee doe Contre RS | 90010-460 960372741 Recife 33.372.251/0085-64 | Cais do Apolo, 222 130.e14%andar- | 46 |) sonsq.930 | 181.001.0001121-1 Bairro: Recife Rio de Janeiro | _33.372.251/0128-39 Av. Pasteur, 138/146 - Urca Ri__| 22290-903 81.213.534 Av. Tancredo Neves, 450 ~ Sala 3201 - 41.820- Salvador | 33.372.251/0072-40 Bairro: Camtaho des Arvores BA Son 0.124.085 S80 Paulo | _33.372.251/0126-77 Rua Tutdia,1157 sp__| 04007-900 | 102.631.940.110 vee Av.Nossa Senhora da Penha, 1255 Sala Vitoria 33.372.251/0140-25 101/102. Senta Lista es | 29055-131 08126052-0 1.4 Tributos Os precos dos Servicos e/ou Produtos, objeto desta Proposta, incluem todos os tributos inci- dentes na data base, os quais sdo de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o Cliente que, caso ocorra alteragado quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto a forma de recolhimento, e/ou quanto a tributacao dos itens que integram o custo dos Servi- ¢os/ Produtos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decisao judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operagao, os precos contratados serdo alterados de forma a refletir a diminui¢ao ou o aumento efetivamente ocorrido. Da mesma forma, caso ocorra alteracdo do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de prestagdo dos Servicos, e/ou a alteracgdo da forma de comercializacdo dos Produtos e/ou Servicos, e/ou, ainda, a alteracdo da classificagao tributaria dos Servicos, os precgos contratados serdo alterados de forma a refletir o aumento ou a diminuicado efetiva da aliquota de tributos cabiveis. Nos contratos de servigos ndo devera ser deduzido do valor a pagar junto a IBM qualquer retencdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de reten¢do que de- vem ser observadas pelos Municipios na edigdo de regras de retencao de ISS. 1.5 Reajuste do Prego dos Servi¢os Os Precos/Encargos estabelecidos neste documento foram estabelecidos em 01 de marco de 2025 (“data base”) e serdo reajustados a cada 12 (doze) meses a partir da data de assinatura deste documento, com base na variagao do Indice de Precos ao Consumidor Amplo (IPCA) - do Instituto Brasileiro de Geografia e Estatistica (IBGE), ocorrida entre o més anterior a data base e o més anterior ao més em que o reajuste for aplicado. Caso o IPCA seja extinto, venha a se tornar inaplicavel em virtude de disposi¢do legal ou, por qualquer outro motivo, seja im- possivel a sua utilizagdo, as Partes concordam com a utilizag3o do Indice de Precgos ao Consu- midor da Fundagao Instituto de Pesquisas Econémicas (IPC-FIPE) e caso este também venha a ser extinto ou se torne por qualquer razdo inaplicavel, as Partes concordam com a utilizagéo Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 8 de 49').
source_page('doc_ocs_088_2025',52,'‘oposta de Software e Servigos de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Para servicos de manutencao, quando objeto desta Proposta, sero utilizados o indice Geral de Precos de Mercado, da Fundacao Gettlio Vargas (IGP-M/FGV) e o indice de Precos ao Con- sumidor Amplo do Instituto Brasileiro de Geografia e Estatistica IPCA (IBGE). O [ndice de Rea- juste ("IR") sera calculado pela média ponderada das variagdes dos indices estabelecidos neste pardgrafo, conforme a seguinte formula: IR = {55 % (cinqiienta e cinco por cento) da variagdo do IGP-M(FGV) + 45 % (quarenta e cinco por cento) da variacdo do IPCA(IBGE)}. Caso um ou ambos indices que integram o indice composto, mencionados neste paragrafo, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢do legal ou, por qualquer ou- tro motivo, seja impossivel a sua utilizagéo, as Partes concordam na utilizagdo de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisi- tivo da moeda, dentre os legalmente aplicaveis. Caso, durante a vigéncia da presente Proposta, em decorréncia de alteracdo na legislagao vi- gente, venha a ser possivel o reajuste dos precos em periodicidade inferior a 12 (doze) meses, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, mantidas as demais condi¢des previstas nesta Proposta. Extin¢ao dos indices: Caso um ou ambos os indices que integram o indice composto, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impos- sivel a sua utilizagdo, as Partes concordam na utilizagdo de indice de reconhecida idoneidade e abrangéncia nacional, que reflita de maneira mais acurada a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. 1.6 Encargos por Cancelamento Para Servicos de Manutencao com pagamento Mensal (**ou Trimestral) No caso dos Servigos de Manutencao o Cliente podera rescindir os Servigos para um ou mais produtos cobertos por este documento, com aviso prévio e por escrito de 30 (trinta) dias, sem 6nus, depois dele(s) ter(em) estado sob cobertura deste documento ou de outro Contrato de Servigos IBM equivalente por pelo menos 12 (doze) meses. Ocorrendo a rescisdo em menos de 12 (doze) meses, o Cliente concorda em pagar um encargo por cancelamento correspon- dente a 3 (trés) vezes o Prego Mensal de Servigos de Manutengao em vigor correspondente a(os) produtos(s) em questdo constante(s) na relagdo de produtos. Tal encargo devera ser pago dentro de 30 (trinta) dias corridos da data de emissao da fatura. O Cliente nao incorrera neste encargo por cancelamento caso venha, de fato, tirar o(s) produto(s) de uso produtivo dentro da sua Empresa. A IBM podera rescindir o Servigo de Manutencao para um produto com aviso prévio e por escrito de 30 (trinta) dias, desde que o produto tenha estado sob cobertura deste documento por pelo menos 12 (doze) meses. Para Servicos de Telesuporte com pagamento Mensal Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 9 de 49').
source_page('doc_ocs_088_2025',53,'Proposta de Software e Servicgos Qualquer das Partes poderd rescindir imotivadamente os Servicos de Suporte Remoto a SW sob Descritivo apds 0 122 (décimo - segundo) més de vigéncia, desde que comunique a sua decisdo de rescindir, por escrito 4 outra parte, com pelo menos um més de antecedéncia; Se o Cliente decidir cancelar os Servigos de Suporte Remoto a SW antes do término de 12 (doze) meses, devera pagar a IBM: 1) 0 valor dos servicos prestados até a efetiva rescisdo; 2) multa de 25% (vinte e cinco por cento) da diferenga entre o valor dos encargos relativos aos Servigos de Suporte Remoto a SW menos os encargos efetivamente pagos / recebidos até a solicitagdo do cancelamento. Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 10 de 49').
source_page('doc_ocs_088_2025',54,'roposta de Software e Se 2 Outros Termos e Condigdes 2.1 Prazos Data de Entrega dos Produtos solicitado pelo Cliente: Imediatamente apds assinatura do contrato/emissdo da ordem de compra, mediante disponibilidade do(s) equipamento(s)". Prazo Estimado de Entrega da IBM: A IBM envidarda esforcos para atender os prazos solicita- dos pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relacdo a previsdo de entrega. Em relacao a Programas que a IBM fornece ao Cliente por meio de midia (forma tangivel), a IBM tera cumprido suas obrigagdes de remessa e envio mediante a entrega destes a transportadora designada pela IBM, salvo se acordado diversamente por escrito entre o Cliente e a IBM. O Prazo de Entrega é estimado e estara sujeito a disponibilidade do produto junto ao fabri- cante. Prazo de licenciamento do Software: 12 meses Prazo de Servicos de Manutengao: Em até 12 (doze) meses. 2.2 Enderego de Faturamento dos Produtos e Servigos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Endereco: Av. Republica do Chile, 100 — CEP: 20031-917 — Rio de Janeiro, RJ 2.3 Enderego de Entrega dos Produtos e Servi¢os Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Endereco: Av. Republica do Chile, 100 — CEP: 20031-917 — Rio de Janeiro, RJ 2.4 Propriedade e Risco de Perda A propriedade de cada Maquina sera transferida da IBM ao CLIENTE ou, se o CLIENTE preferir, seu arrendador, apos o pagamento de todos os valores devidos. Com relagdo a um dispositivo, conversao ou atualizagdo das maquinas, a propriedade da(s) nova(s) pega(s) sera transferida ao CLIENTE quando a IBM tiver recebido todos os valores devidos. O CLIENTE declara-se ciente de que as pecas removidas deverdo ser devolvidas a IBM para descarte adequado, cabendo ao CLIENTE a emissdo do documento fiscal de transito das refe- ridas pegas. Para cada Maquina, a IBM assume 0 risco de perda ou dano até o momento em que a IBMa entrega a transportadora por ela designada para envio ao Cliente ou ao local designado pelo Cliente. A partir da entrega a transportadora, o Cliente assume este risco. Cada Maquina sera objeto de seguro contratado e pago pela IBM, tendo como beneficiario o Cliente, com cober- tura até que a Maquina seja entregue ao Cliente ou no local por ele designado. Para qualquer hipdtese de perda ou dano, o Cliente devera i) notificar a IBM, por escrito, sobre a perda ou dano no prazo de 10 (dez) dias Uteis contados da data da entrega, e ii) seguir o procedimento de reclamacao aplicavel. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 11 de 49').
source_page('doc_ocs_088_2025',55,'‘oposta de Software e Servigos 3 Termos Contratuais Mediante a assinatura do presente Instrumento, o Cliente declara ter conhecimento dos ter- mos e condi¢ées do Contrato de Relacionamento com o Cliente, doravante denominado "Con- trato", aceitando que o mesmo fa¢a parte integrante do presente Instrumento como se nele estivesse transcrito. O Contrato se encontra registrado no sistema e-Sign sob o n. QP20190729222041, na sua versdo n. Z126-6548-BR-904-2019, que esta disponivel para con- sulta) no endereco da_Internet:https://www.ibm.com/easytools/runtime/prod/pu- blic/esign/Customer/download.wss?docid=63554&file=CRA_LEGAL+BR_Z126-6548-09-04- 2019-br-pt-br.pdf. O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicadveis sao aplicados a dados pessoais contidos no Contetido, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protecdo de dados identificadas em http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicdvel ao Servigo pode ser encontrado em: http://www- 03.ibm.com/software/sla/sladb.nsf/sla/dpa, Protecdo de Dados - O Anexo de Processamento de Dados (DPA em inglés) que pode ser visu- alizado em http://ibm.com/dpa e seu Suplemento_https://www.ibm.com/mysupport/s/arti- cle/support-privacy, aplicam-se e modificam o contrato anteriormente referenciado no caso e a medida em que o Regulamento Geral de Protecdo de Dados UE UE 2016/679 (GDPR) seja aplicavel aos Dados Pessoais do Cliente, conforme descrito no DPA. Todas as relagdes referentes ao objeto deste Instrumento, serao regidas Unica e exclusiva- mente pelos seus termos e condi¢des. Todo e qualquer Pedido ou Ordem de Compra ("Or- dem"), ou documento equivalente, emitido pelo Cliente, devera mencionar, explicitamente, o numero deste Instrumento e a emissdo dentro da validade do mesmo, sem o que a Ordem nao sera aceita pela IBM. Em caso de conflito, os termos e condigées deste Instrumento pre- valecerao sobre a Ordem. Quaisquer condicdes eventualmente existentes na referida Ordem que aqui nado tenham respaldo serdo consideradas sem efeito e nulas de pleno direito, nado gerando quaisquer obrigagées entre as Partes. Quaisquer sugestdes de alteracdo dos termos e condic¢ées deste Instrumento deverdo ser apresentados pelo Cliente através de contraproposta formal a IBM, antes da assinatura deste documento. A contraproposta devera ser negociada pelas Partes para e produzir qualquer efeito. Todas as Ordens enviados pelo Cliente a IBM antes da apreciacgdo da contraproposta serdo regidas pelos termos e condicées apresentados neste Instrumento. Esta Proposta, seus respectivos Anexos, Contratos e/ou Formularios referenciados na Clausula TERMOS CONTRATUAIS acima, e recebidos pelo Cliente, constituem o acordo completo rela- tivo a esta Proposta e substituem qualquer comunicagao prévia, verbal ou escrita, relativa ao objeto aqui especificado. A assinatura pelas Partes, desta Proposta, representa a plena e total aceitac¢do dos termos e condi¢ées constantes dos citados documentos. E, por estarem assim justas e contratadas, as Partes, através de seus representantes legais abaixo assinados, assinam o presente Instrumento em 2 (duas) vias, na presenga das teste- munhas abaixo firmadas. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 12 de 49').
source_page('doc_ocs_088_2025',56,'Proposta de Software e Servicgos de de IBM Brasil — Industria, Maquinas e Servicgos LTDA. e-Signed by Guilherme Salazar 2025-03-10 Por. Representante Legal Nome: CPF: Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 13 de 49').
source_page('doc_ocs_088_2025',57,'Proposta de Software e Servicgos Anexo 1 - Proposta de SW - Encargos zMLC (Monthly License Char- ges) Maquina Designada Tipo/Modelo 3907-NO3 8240C98 Encargos Continuos — Licenciamento Revere " Encargos DataSolictada ot ge Licenca/ Part Number Desericdo : Unitérios (R$) Totais (R$) ben a Referéncia (**) 5655103 DITTO/ESA for MVS 1 NC NC 07/03/2025 01/02/2025 “5001819 DITTO/ESA FOR MVS LICENSED | Ne Ne . ; FUN __awaxooos — |DITTO/ESA FORNNSHICENSED |g 8.394,13, 8.394,13 - - Total WO - : : 8.394,13 : - S655EC6 Enterprise COBOL 2/OSVé | 1 NC NC 07/03/2025 | 01/02/2025 _SO17RBR IBM Enterprise COBOL for z/OS] - NC NC : - _AAAB0127_—_‘| IBM Enterprise COBOL for 2/05] 1 5.064,79 5.064,79 : - _-AAAB0128 ‘| IBM Enterprise COBOL for 2/os | 14 208,50 2.919,00 : . —AAABO0129 IBM Enterprise COBOL for z/OS| 13 409,59 5.324,67 - : —AAABO0130 IBM Enterprise COBOL for z/OS| 15 647,91 9.718,65 - - __AAABO131 IBM Enterprise COBOL for z/OS| 42 104,29 4.380,18 - : —AAAB0132 IBM Enterprise COBOL for z/OS| 58 104,29 6.048,82 - - Total SWO - - - 33.456,11 - - 5655Z0S 2/0S3 1 NC NC 07/03/2025 | 01/02/2025 _S018NKS 2/OS V3 DFSORT - NC NC - - _60000F2R 2/OS V3 DFSORT 1 1.977,75 1.977,75 - - _S018NL3 2/0S V3 Security Server : NC Nc - - _G0000H24 2/08 V3 Security Server | 13, 180,47 2.34611 - - _G0000H26 2/08 V3 Security Server | 58 150,35 8.720,30 : - _G0000H27 2/0S V3 Security Server 1 1.413,77 1.413,77 : . —G0000H29 z/OS V3 Security Server 14 180,47 2.526,58 - : _—G0000H2B 2/OS V3 Security Server 15 180,47 2.707,05, - - _G0000H2C z/OS V3 Security Server 42 150,35 6.314,70 - - Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 14 de 49').
source_page('doc_ocs_088_2025',58,'_SO18NKK 2/OS V3 Base - NC NC - - _GO000CLD 2/OS V3 Base 58 2.120,51 122.989,58 - - __G0000CLG 2/OS V3 Base 1 23.875,12 23.875,12 - - _G0000cL) 2/OS V3 Base 14 2.624,34 36.740,76 - - __GOOOOCLL 2/OS V3 Base 13 2.624,34 34,116,42 - - _GO000CLM 2/OS V3 Base 15 2.624,34 39.365,10 - - __GOOO0CLN 2/OS V3 Base 42 2.135,62 89.696,04 - - _SO18NKN 2/OS V3 DFSMS dsshsm - NC NC : - __g0000D4s 2/OS V3 DFSMS dsshsm 58 142,85 8.285,30 : - __G0000D4T 2/OS V3 DFSMS dsshsm 1 5.722,49 5.722,49 - - _Go000D4w 2/OS V3 DFSMS dsshsm 14 150,35 2.104,90 - - __Goo00D4y 2/OS V3 DFSMS dsshsm 13 150,35 1.95455 - - _G0000D50 2/OS V3 DFSMS dsshsm 15 150,35 2.255,25 - - 0000051 2/OS V3 DFSMS dsshsm 42 127,79 5.367,18 - - _S018NLO 2/OS V3 RMF - NC NC - - _.G0000GBT 2/OS V3 RMF 42 108,23 4.545,66 - - __G0000GBV z/OS V3 RMF 58 108,23 6.27734 - - _G00006BW 2/OS V3 RMF 1 1.127,97 1.127,97 - - _G0000GBx 2/OS V3 RMF 13 126,36 1.642,68 - - _G0000GBZ 2/OS V3 RMF 15 126,36 1.895,40 - - _G0000GC1 2/OS V3 RMF 14 126,36 1.769,04 : - _SO18NL2 2/OS V3 SDSF - NC NC - - _G00006X6 2/OS V3 SDSF 42 52,00 2.184,00 - : _.G00006X7 2/OS V3 SDSF 58 52,00 3.016,00 - - _G00006x8 2/OS V3 SDSF 1 2.064,99 2.064,99 - - _.G00006x9 2/OS V3 SDSF 13 52,00 676,00 - - _G00006XC 2/OS V3 SDSF 15 52,00 780,00 - - _G0000GXF 2/OS V3 SDSF 14 52,00 728,00 - - Total Swo : : - 425.186,03 - : Totais (R$) - - - 467.036,27 - : Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 15 de 49').
source_page('doc_ocs_088_2025',59,'Produtos sem encargos Prog./ Disp. sob Encargos Data Solicitada | Data de Licenga/ Part Descrigao Qtd. para Entrega | Referéncia Number Unitarios (R$) Totais (R$) “ oy 5655Z0S 2/083 1 NC NC 07/03/2025 01/02/2025 _SO18NKS 2/OS V3 DFSORT - NC NC - - _G0000F2) 2/OS V3 DFSORT 14 0,00 0,00 - - _GO000F2L 2/OS V3 DFSORT 13 0,00 0,00 - - _GO000F2N 2/OS V3 DFSORT 15 0,00 0,00 - : _.G0000F2P 2/OS V3 DFSORT 42 0,00 0,00 - - _G0000F2Q 2/OS V3 DFSORT 58 0,00 0,00 - - Total SWO - : - 0,00 - - Totais (RS) - - - 0,00 - - Proposta de Programas IBM Proposta de SW - Encargos zMLC (Monthly License Charges) A IBM, em resposta a sua solicitagdo, apresenta a presente proposta para o fornecimento de licengas de uso de software dos programas listados neste documento ("Programas"), segundo os termos a seguir expostos que deverdo pautar a emissdo do contrato pelo Cliente. Os Programas estado protegidos por direitos autorais, razdo pela qual sdo licenciados e nao vendidos. A propriedade nao é, assim, transferida ao Cliente, sendo que os encargos cobrados referem-se ao direito de uso dos softwares. Os programas somente podem ser usados na(s) maquina(s) para a(s) qual(is) o Cliente obteve a(s) licenga(s) e, portanto, fica o Cliente declara estar ciente de que nao pode sublicenciar, ceder ou transferir a(s) mesma(s), copiar e distribuir a terceiros, reverter a montagem ou a compilagao ou, de qualquer forma, traduzir os Programas. Encargos Os encargos dos Programas, informados na "Configuracao de Programas", ja incluem todas as despesas de producdo e envio, bem como os impostos que incidem sobre os mesmos. Condigdes de Pagamento Encargos Continuos AIBM faturara mensalmente os encargos continuos (definidos como aqueles devidos durante 0 prazo do contrato), cabendo ao Cliente paga-lo até o dia 5 (cinco) do més subseqiiente ao més em que o servico for prestado, ou em 30 (trinta) dias corridos da data de emissdo da fatura, inclusive, o que ocorrer por Ultimo. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 16 de 49').
source_page('doc_ocs_088_2025',60,'‘oposta de Software e Servigos Pagamento Os valores dos encargos deverdo ser pagos na data de vencimento da Nota Fiscal Fatura de Servicos (NFFS). Reajuste Na hipotese de prazos contratuais, incluindo renovacées, superiores a 24 (vinte e quatro) me- ses, as partes deverdo negociar reajuste especifico para o MLC com base no percentual infla- cionario acumulado dos 24 (vinte e quatro) meses antecedentes, de acordo com 0 indice ofi- cial estipulado, o qual devera ser formalizado por meio de aditivo contratual. Encargos de Licenca de Software zSeries Os encargos relativos aos programas executados em uma maquina IBM,devem ser pagos de acordo com os termos e condi¢ées do Anexo de Encargos de Licencgas para Capacidade Utili- zada (INTC-6516-10), abaixo. Relatérios de Sub-Capacidade (SCRT), conforme definigdo contida no INTC-6516-10, nao po- dem ser usados para efetuar novos pedidos ou descontinuagées de licengas, tampouco para mover as licencas entre maquinas, reportar ampliagdes de modelo de maquina ou ativar/de- sativar dispositivos de Programa. Qualquer alteracgado na configuracdo atual da maquina do Cliente e/ou nas licengas de Programa deve ser refletida em um Termo de Alteragao Contra- tual (Aditivo), ou mediante a celebragao de um novo Contrato, a ser assinado pelas partes, que indicara claramente os encargos revisados. Ambas as partes concordam que o aumento da capacidade da(s) maquina(s), por meio da aquisigdo de nova(s) maquina(s) ou ampliagdo de modelo(s) de maquina(s) ja instaladas, sera utilizado como base para a elaboragao do Termo de Alteragao Contratual (Aditivo) ou a cele- bracdo de um novo Contrato, concomitantemente com a celebracdo do Contrato de Compra e Venda de Maquinas. Os precos dos softwares MLC (Monthly License Charge) descritos no presente documento fo- ram calculados para utilizagdo exclusiva sob a familia/tipo de hardware(s) mencionada(s) na tabela "Maquina Designada". Caso o cliente opte por fazer upgrade de processadores dentro da mesma familia/tipo de hardware, por exemplo apenas aumentar o ntimero de processadores de um hardware z13 (tipo 2964), os precos de referéncia serao mantidos. Contudo, caso seja ativado um novo hardware de uma nova familia/tipo - por exemplo a substituicdo um 213 (tipo 2964) por um 214 (tipo 3906) - havendo o upgrade de familia/tipo, toda a tabela de preco de referéncia descrita no presente documento deveraser atualizada. Para os casos onde houver multiplos hardwares conectados através de um sysplex, haveraa necessidade de atualizacdo da tabela de precos referéncia somente quando ocorrer o upgrade para nova familia/tipo de todos hardwares participantes do sysplex. Caso o ambiente seja composto por diferentes familias/tipo de maquinas, o sysplex deverdseguir o os pregos de referéncia para ambientes mistos. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 17 de 49').
source_page('doc_ocs_088_2025',61,'‘oposta de Software e Servigos Os precos considerando a nova referéncia passardo a ser validos a partir do més subsequente a instalagao dos softwares no novo hardware comprovado através do relatério de consumo SCRT. Sem prejuizo do disposto acima, com base na elaboracgdo do Termo de Alteracdo Contratual (Aditivo) ou a celebracgao de um novo Contrato, o Cliente autoriza a IBM a faturar: a) efetu- ando qualquer aumento ou diminuicdo de capacidade conforme Relatorio de Sub-Capacidade, b) o produto reportado no relatério de sub-capacidade e nao licenciado para aquela maquina, de acordo com os termos e condi¢ées de licenciamento daquele produto contratado para ou- tra maquina. O Cliente concorda em pagar tais encargos revisados na forma prevista nesta Proposta. Relatorios de Sub-Capacidade que nao sejam enviados até a data considerada "data limite" (dia 9), resultarao no faturamento em funcdo da Capacidade Plena do Modelo Ldgico, tendo em vista a configuragdo da maquina do Cliente efetivamente em uso a época. Trata-se de uma regra mundial, prevista no link do Subcapacity Corner: http://www-03.ibm.com/sys- tems/z/resources/swprice/subcap/index.html, o qual delimita a data de envio do relatério SCRT como segundo dia do més, com tolerancia até 0 nono dia. Migracao entre versdes de produtos Os programas constantes dos Contratos/Aditivos anteriores, que tiveram suas novas versdes contratadas pelo presente Instrumento, se reportadas no Relatério de Sub-Capacidade (SCRT), apds assinatura deste, terdo sua cobran¢a efetuada conforme segue abaixo. Quando a nova versdo e a versdo antiga(s) sdo elegiveis para os pregos em Sub-Capacidade, a nova versdo sera cobrada pela combinacdo entre o pico simultaneo de MSUs de ambas as vers6es, como reportado no relatdério de Sub-Capacidade do cliente. Quando ambas as ver- s6es do produto estado em execugado, o SCRT vai reportar a combinagao corrente do pico de MSUs das duas versdes em uma linha contendo o nome do produto com um sufixo "(All)", por exemplo, "DB2 for z/OS (All)". Se apenas uma versao do produto érelatada pelo SCRT, entao, a nova versdo écobrada conforme o relatério de MSU’s da versdo reportada. Quando os encargos de Full-Capacidade se aplicam, os encargos para a nova versdo e a versdo antiga(s) sio baseados no valor de MSUs da capacidade total da Maquina e faturadas pelo preco da nova versdo a partir da data de licenciamento da nova versao. Quando o faturamento baseado na capacidade total da maquina se aplicar, a quantidade de MSUs para a nova versdo sera a correspondente a capacidade total da maquina. Novos programas contratados, estando o Cliente ja em sub-capacidade, serdo faturados da seguinte forma: a. més da instalagao (x-2) - nada sera faturado independente do dia que processou a instala- Gao. b. més seguinte a instalagdo (x-1) - sera faturado baseado na capacidade utilizada pelo z/OS. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 18 de 49').
source_page('doc_ocs_088_2025',62,'‘oposta de Software e Servigos c. dois meses apés a instalagdo em Cliente (x) - por ja estar em sub-capacidade, sera faturado baseado na quantidade de MSUs reportada no relatério enviado com os dados coletados no més x-2. Independente da data de desligamento do SW, os encargos serdo devidos até o Ultimo dia do més em que ocorre referido desligamento. Os produtos de encargos unicos, que ja tiverem sido pagos pelo Cliente em contratos anteri- ores, ndo serao devidos novamente, a menos que haja alguma diferenga com relagao a au- mento de capacidade, quando deverd ser faturada apenas a diferenga. Cancelamento de Produtos Para o cancelamento de produtos, a IBM ndo pratica pro-rata. Cancelamentos solicitados no més corrente serdo processados no més seguinte, quando nado havera cobran¢a do referido produto. Migracado de maquinas Durante uma migragdo entre maquinas, o cliente se compromete a enviar relatérios mensais (SCRT) de ambas as maquinas até a conclusdo da migracdo no prazo de um més calendario - dia 02 de um més atéo dia 01 do més seguinte (més calendario segundo os relatdrios SCRT). Durante esse periodo serdconsiderado o maior consumo entre os relatérios segundo os pre- Gos da maquina mais atualizada. Caso a migragado exceda o prazo de um més, o cliente sera cobrado por ambos os relatérios até a conclusdo da migracao. Caso o cliente utilize qualquer valor acima das MSUs contratadas,, devera haver o acerto de contas no prazo maximo de 30 dias para a cobranga adicional desse uso nao autorizado, apds envio da proposta IBM contemplando esta capacidade. Delivery A IBM no realiza entrega via midia fisica. O delivery dos produtos sera feito exclusivamente via Shopz. Suporte incluso no licenciamento zMLC Suporte remoto cobrindo busca de solucdo de defeito e busca de determinacao de problemas dos produtos MLC (licenga com pagamento mensal) de mainframe. O suporte telefénico esta disponivel através dos numeros (11) 3885-9966 (SP) ou 0800-728- 7378 (demais localidades) e na internet com abertura de um chamado eletrénico (ESR) no seguinte endereco: http://www.ibm.com/support/br/pt/ Horario de atendimento: 22 a 6afeira, em horario comercial (das 8h30m as 17h30m), exceto feriados, para duvidas ou problema; Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 19 de 49').
source_page('doc_ocs_088_2025',63,'‘oposta de Software e Servigos Diretrizes para Ambiente de Contingéncia e Disaster Recovery Classificagdes de Ambiente de Contingéncia (Backup) O Hardware por si s6 nao é classificado como backup, apenas os programas que rodam nele serao classificados numa das seguintes maneiras: COLD Maquina ligada contendo cépias dos programas que podem ser armazenadas para fins de backup no HW desde que os programas nao sejam inicializados ou executados. Nao havera custos de licenciamento p/ esta modalidade. WARM Maquina ligada contendo cdpias dos programas que podem ser hospedadas para fins de backup no HW, os programas podem ser inicializado contudo devem permanecer inativos sem autorizac3o para executar qualquer tipo de workload, NAO devendo haver duplexing, espe- lhamento de dados, atualizacgdo de arquivos, sincronizagdo de programas, dados e outros re- cursos e também a comunicagado com outras maquinas que estejam em produgao. Nao haverd custos de licenciamento p/ esta modalidade. HOT Maquina ligada contendo cépias dos programas podem ser hospedadas para fins de backup no HW e estas serem inicializadas e executarem workload, contudo deve ser aberto um pe- dido de licenciamento para os programas junto a IBM, podendo neste caso haver duplexing, espelhamento de dados, atualizacao de arquivos, sincronizagado de programas, dados e outros recursos e também a comunicagao com outras maquinas que estejam em producao. Havera custos de licenciamento p/ esta modalidade. Esta operacao suplementar dos programas pode se prolongar por um periodo determinado enquanto o HW de produgao se encontra inoperavel. Se este periodo se tornar excessivo (ex. 3 semanas), o cliente e a IBM devem rever a situagdo de Disaster Recovery (DR) do HW em questao. Para consulta temos os links: http://www-03.ibm.com/software/sla/sladb.nsf/pdf/poli- cies/Sfile/Feb-2003-ICA-backup.pdf oe também ° http://www-03.ibm.com/sof- tware/sla/sladb.nsf/pdf/policies/Sfile/Feb-2003-IPLA-backup.pdf Politica de testes de Ambiente de Contingéncia (Backup) Quanto aos Testes para Ambiente de Contingéncia, podem ser realizados simultaneamente em Maquina Designada em Producao. Os testes nao incluem Trabalho Produtivo, Desenvolvi- mento, Manutengao de Programa ou Teste de Programa. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 20 de 49').
source_page('doc_ocs_088_2025',64,'‘oposta de Software e Servigos Nao haverd custos para testes, havendo limitagdo de 1-3 testes por ano, cada um com 2-3 dias de durac¢do. Se mais ou mais testes forem necessdarios, sera necessaria regularizagdo contra- tual. Testes em CBU — Para CBU, o Cliente deve observar os termos e condigées estabelecidos no Contrato CBU que prevalecerao sobre os demais termos e condicées. Encargos Moratorios O nao pagamento de quaisquer valores devidos pelo Cliente nas datas acima mencionadas das NFF e Faturas Comerciais implicara a incidéncia dos seguintes encargos moratdrios, até a data do efetivo pagamento: . Correcdo Monetaria com base na evolucgdo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e . Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso Os encargos moratérios constardo do documento de cobranga e deverdo ser pagos através desse documento enquanto a fatura permanecer em cobran¢a bancaria. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagdo, as Partes concordam na utili- zac&o do {ndice de Precos ao Consumidor da Fundaco Instituto de Pesquisas Econémicas (IPC-FIPE). Tabela de Encargos de Licenca por Capacidade Utilizada IBM Sistema z (Exhibit) - (INTC 6324- 11) 1. Sistemas Operacionais Elegiveis z/OS 5650-ZOS 2/OS 5694-A01 2/OS.e 5655-G52 (0 proprio z/OS.e nao é elegivel a WLC) 2/TPF 5748-115 (z/ TPF nao é elegivel para encargos agregados, e nao oferece suporte para a fungdo limitadora) 2. Maquinas Elegiveis Para informacgées de produto, consulte http://www.ibm.com/zseries/library/swpriceinfo/ 3. Dispositivos de Acoplamento Aplicaveis Facilidades Standalone de Acoplamento em um Sistema z, como listado na coluna de Maqui- nas da secdo Facilidades Standalone de Acoplamento em http://www.ibm.com/zseries/li- brary/swpriceinfo/ Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 21 de 49').
source_page('doc_ocs_088_2025',65,'roposta de Software e Se Sistemas de Maquinas z nas quais as LPARs podem ser configurados para atuar como Facili- dades de Acoplamento como listado em http://www.ibm.com/zseries/library/swpriceinfo/. Maquinas qualificadas sao designadas pelas letras "CF" na coluna Facilidade de Acoplamento. Ambos requerem que a Maquina esteja rodando com o cddigo de controle Facilidade de Aco- plamento. 4. Fungées de Habilitagao de Sistemas 1) Compartilhamento de Dados entre Aplicagées, incluindo: IMS TM com IMS DB ou DB2 CICS: com IMS DB ou DB2 ou VSAM RLS Compartilhamento de dados entre TSO e DB2 ADAPLEX+ (Um produto do Software AG) ORACLE7 Servidor Paralelo para MVS (Um produto da Oracle Corp.) CA-IDMS Rel 14.0 (Um produto de Computer Associates Corp) CA-Datacom Rel 9.0 (Um produto de Computer Associates Corp) 2) Implementagao de GRS Estrela 3) Checkpoint JES2 no Dispositivo de Acoplamento 4) Cache do banco de dados RACF 5) Processamento multisistemas SmartBatch 6) Recurso Genéricos VTAM 7) Sess6es Persistentes VTAM MULTINONE 8) Compartilhamento e chaveamento automatico de fitas 9) Log do sistema SYSLOG (OPERLOG) 10) Log do sistema LOGREC 11) Log do sistema Resource Recovery Services 12) Filas de mensagens compartilhadas WebSphere MQ 13) Filas de recall comuns HSM 14) Compartilhamento aprimorado de catalogo Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 22 de 49').
source_page('doc_ocs_088_2025',66,'roposta de Software e Se ANEXO DE ENCARGOS DE LICENCA POR CAPACIDADE UTILIZADA IBM Sistema z (INTC 6516- 10) 1. DEFINIGOES EWLC (Entry Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos Business Class (z10BC, z9BC, eServer zSeries z890 e z800). A modalidade EWLC permite aos clientes qualificados pagar sub-capacidade software IBM elegiveis com base na utilizagéo do LPAR ou LPARs onde esse produto é executado desde que estejam em um Sysplex Paralelo totalmente qualificado. WLC ou VWLC (Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos IBM System z rodando z/OS ou z/TPF no modo z/Arquitetura (64-bit). Sys- tem z10 EC, System z9 EC, eServer zSeries 990, e eServer zSeries 900 servidores podem ser precificados por subcapacidade, quando em um Sysplex Paralelo ou quando stand-alone. AWLC (Advanced Workload License Charges) — Modalidade de precificacao mensal utilizada para equipamentos IBM z13 (z13), IBM zEnterprise EC12 (zEC12), rodando z/OS ou z/TPF no modo z/Architecture (64-bit), quando stand alone, ou quando em um Sysplex Paralelo, ou em quando em z/TPF Loosely Coupled Complex. Os servidores IBM z13s (213s), IBM zEnterprise BC12 (zBC12) e IBM zEnterprise 114 (z114) podem ter AWLC quando em um z/OS ativamente acoplado Sysplex paralelo ou z / TPF Loosely Coupled Complex for composto inteiramente de sistemas z ou servidores mais recentes. AEWLC (Advanced Entry Workload License Charges) — Modalidade de precificagao mensal utilizada para equipamentos a IBM z13s (z13s), IBM zEnterprise BC12 (zBC12) e IBM zEnter- prise 114 (z114) rodando z/OS, z/TPF, ou z/VSE em z/Arquiteture (64-bit). Todos os produtos elegiveis para sub-capacidade serdo tarifados usando a métrica de precos do AEWLC, os res- tantes produtos elegiveis a ndo subcapacidade serdo tarifados utilizando a estrutura de pre- Gos Tiered EWLC (TWLC). O AEWLC é precificado quando as maquinas elegiveis estio em stand-alone, quando agregadas em Parallel Sysplex os pregos sido mensaurados pela métrica AWLC Capacidade de Utilizagdo de LPAR do Produto — A maior quantidade de MSUs utilizadas pelas partigdes ldgicas (“LPARs”) combinadas, nas quais um Programa da IBM sujeito aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC execute simultaneamente durante o Periodo de Relatério. A quantidade de MSUs é baseada em uma utilizagdo com média continua de quatro horas ("four-hour rolling average"). Capacidade de Utilizagdo do Produto — A maior quantidade de MSUs utilizadas simultanea- mente por todas as cépias de um Programa da IBM, que estejam executando na mesma Ma- quina Elegivel durante o Periodo de Relatdorio. A quantidade de MSUs é baseada em uma uti- lizagdo com média continua de quatro horas ("four-hour rolling average"). Familia de Sistema Operacional — Um sistema operacional da IBM e 0 middleware IBM que execute sob tal sistema operacional da IBM. Os sistemas operacionais aplicaveis da IBM sao 2/OS, z/TPF e z/VSE V4 ou superiores. LPAR Hospede - z/TPF ou z/OS, quando estiver executando sob z/VM. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 23 de 49').
source_page('doc_ocs_088_2025',67,'roposta de Software e Se Maquina Elegivel — Uma Maquina para a qual um Sistema Operacional Elegivel esta licenci- ado. As Maquinas Elegiveis estao especificadas acima, nas descrigdes das modalidades: VWLC/ WLC/ AWLC/ AEWLC/ EWLC MSUs - Milhdes de Unidades de Servicgo por hora; medida da capacidade da carga de trabalho de uma Maquina Elegivel. MSUs de Capacidade Total — A capacidade total de uma Maquina Elegivel. LPAR Nativo - z/TPF ou z/OS, quando n@o estiver executando sob z/VM. Periodo de Relatério — O periodo que comega no segundo dia de um més e termina no pri- meiro dia do més seguinte. Preco por Subcapacidade — Estabelecimento de encargos para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC com base em uma quantidade de MSUs inferior a quantidade total de MSUs de uma Maquina. Relatério de Subcapacidade — Um relatério gerado pelo SCRT para permitir que a IBM calcule o Prego por Subcapacidade dos Programas sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e /ou CMLC. O Cliente fica obrigado a enviar o relatério a IBM somente se o Prego por Subcapacidade estiver em vigor. SCRT — A versdo mais recente da Ferramenta de Relatérios de Subcapacidade da IBM (ou “IBM Sub Capacity Reporting Tool”) disponibilizada pela IBM. O SCRT analisa os dados dos Recursos de Gerenciamento do Sistema (“SMF” ou “System Management Facilities”), os dados do SCRT89 e outros dados, calculando a Capacidade de Utilizagdo de LPAR do Produto para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC. Sistema Operacional Elegivel — Um sistema operacional especificado na Segao "Demonstra- tivo AWLC", que execute na modalidade z/Architecture (64 bits) em uma Maquina Elegivel. 2. Encargos 1) Encargos por Fullcapacity: Quando o cliente opta por nao enviar os relatorios SCRT, ou quando nao se submete as regras de subcapacidade previamente acordadas, os encargos sdo um valor mensal fixo. 2) Encargos por Subcapacidade: a. Encargos mensais se baseiam na quantidade de MSUs que aparecem no Relatorio de Sub- Capacidade para o Programa na Maquina especificada durante o Periodo de Relatorio. Este valor corresponde a Capacidade de Utilizagdo da LPAR do Produto, ou, numa Maquina Elegivel nao particionada, precisa ser igual ao valor de MSUs a Capacidade Plena. Caso o Prego por Sub-Capacidade nao esteja em vigor, os encargos mensais se baseiam nas MSUs a Capacidade Plena; NOTA: Informacdo sobre o processo de faturamento da IBM, inclusive como determinar o Periodo de Relatorio aplicavel para os encargos de um determinado més, pode ser encontrada no web site "Canto de Sub-Capacidade", em http://www.ibm.com/zseries/swprice/subcap/; Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 24 de 49').
source_page('doc_ocs_088_2025',68,'roposta de Software e Se b. Novas licengas de Sistemas Operacionais sdo cobrados com base em MSUs a Capacidade Plena até que a IBM tenha processado o relatério de Sub-Capacidade inicial para aquele Sis- tema Operacional Elegivel naquela Maquina, disponibilizando a precificagdo por Sub-Capaci- dade. c. Os encargos iniciais mensais para novas licencgas de um sistema ndo-operacional sera base- ado nas MSUs do sistema operacional aplicavel. d. depois que a precificagao por Sub-Capacidade tiver comegado para um Sistema Operacional Elegivel em uma Maquina, se um Programa nao aparecer em um Relatdério de Sub-Capacidade subsequente ao encargo mensal inicial, ele sera cobrado com base no VWLC/ WLC/ AWLC/ AEWLC/ EWLC da quantidade minima de MSUs. e. se o Cliente decidir ter Precos de Sub-Capacidade para qualquer Programa IBM VWLC/ WLC/ AWLC/ AEWLC/ EWLC em uma Maquina Elegivel, entdéo ele deve ter Sub-Capacidade para todos os Programas VWLC/ WLC/ AWLC/ AEWLC/ EWLC IBM naquela Maquina Elegivel. f. Data em que o Cliente devera transmitir para a IBM os Relatorios de Sub-capacidade: Se- gundo dia do més, com tolerancia até 0 nono dia. g. O endereco de e-mail para transmissdo dos Relatdérios de Sub-Capacidade para a IBM é scrtrpt@us.ibm.com, maiores informagées verifique o seguinte Web site: http://www- 1.ibm.com/servers/eserver/zseries/swprice/scrt, h. Mensalmente todas as partigées que rodam z/OS devem ser reportadas. i. E necessdrio que o cliente guarde os registros SMF (70, 89), minimo de 95% para aceitacao. j. O cliente deve se comprometer a criar um processo para as rodadas mensais da SCRT, além de alocar de um ponto focal para gerenciar este processo. 3) Quando VWLC/ WLC/ AWLC/ AEWLC/ EWLC agregado se aplica a Programas IBM, os encar- gos agregados: a. esto disponiveis apenas para Programas IBM usados numa Maquina Elegivel num Sysplex Paralelo. b. baseiam-se na soma de MSUs nos Relatérios de Sub-Capacidade que o Cliente submete a IBM para cada copia de um Programa IBM instalada em Maquinas Elegiveis qualificadas num Sysplex Paralelo. Caso nao esteja em vigor o Preco por Sub-Capacidade encargos agregados se baseiam nas MSUs a Capacidade Plena. c. exigem que duas ou mais Maquinas Elegiveis estejam acopladas ativamente usando as liga- ¢des de acoplamento e o Dispositivo de Acoplamento adequados especificados na Tabela. d. Para as maquinas estarem ativamente acopladas, os seguintes critérios devem ser atendi- dos: i. Todas as maquinas do Sysplex Paralelo devem estar fisicamente conectadas por ligacdes de acoplamento a um Dispositivo de Acoplamento comum. Além disso, o tempo de sincronizagao deve ser fornecido ao utilizar quaisquer ligagdes de timer a um mesmo Sysplex Timer ou ao Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 25 de 49').
source_page('doc_ocs_088_2025',69,'‘oposta de Software e Servigos acoplar ligagdes que transportem informacdo de sincronismo do Protocolo de Tempo do Ser- vidor (STP) em uma Rede de Sincronismo STP Coordenada ("CTN"). Caso 0 Dispositivo de Aco- plamento esteja dividido em LPAR''s, todas as maquinas devem estar conectadas a mesma LPAR do Dispositivo de Acoplamento. ii. Todas as imagens de Sistemas Operacionais Elegiveis que compdem o ambiente Sysplex Paralelo devem ter pelo menos uma Fungao de Habilitacdo de Sistemas, conforme listada na Tabela, utilizada em comum e ativada para usar o Dispositivo de Acoplamento ao longo de todas as imagens no Sysplex Paralelo. iii. A configuragao e modos de operagao descritos neste Anexo devem ser o modo de operagao normal para este ambiente. iv. Um maquina s6 pode estar num Unico Sysplex Paralelo para efeito de faturamento. As ima- gens de Sistemas Operacionais Elegiveis que participam de uma ou mais Funcées de Habilita- Gado de Sistemas precisam ser responsaveis por pelo menos 50 por cento da carga total do Sistema Operacional Elegivel em cada Maquina Elegivel. No caso de existirem duas LPARs, cada uma representando 50 por cento da carga total do Sistema Operacional Elegivel, conectadas a dois Sysplex Paralelos, o Cliente podera selecionar em que Sysplex Paralelo a Maquina Operacional Elegivel sera incluida para efeito de fatura- mento v. Anualmente, se a IBM solicitar, o Cliente devera fornecer a IBM um Pacote de Verificacao IBM Sysplex Completo (disponivel em: http://www-03.ibm.com/servers/eserver/zse- ries/swprice/sysplex/sysplex_valid.html) em qualquer ano, enquanto o Cliente estiver sob a precificagdo WLC. e. Informacées adicionais relativamente aos aspetos técnicos da agregacao Sysplex Paraleloe informagées detalhadas sobre as ferramentas, processos e procedimentos podem ser encon- tradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zse- ries/swprice/sysplex/ 3. Responsabilidades Da IBM AIBM: A) especificara, na Tabela a) as Maquinas Elegiveis e seus MSUs a Capacidade Plena, b) os Dispositivos de Acoplamento aplicaveis, c) Sistemas Operacionais Elegiveis, d) Fungdes de Ha- bilitagdo de Sistema, e e) a data e o processo para o Cliente transmitir a IBM os Relatorios de Sub-Capacidade; B) fornecerd a Ferramenta de Relatdorio de Sub-Capacidade; C) ajustaraé o VWLC/ WLC/ AWLC/ AEWLC/ EWLC em resposta as alteragdes que o Cliente in- dicar nos Relatérios de Sub-Capacidade que ele submeter; e D) registrara Maquinas Elegiveis quando o Cliente submeter os Relatérios de Sub-Capacidade iniciais. 4. Responsabilidades Do Cliente Sob Precos Por Relatério De Sub-Capacidade Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 26 de 49').
source_page('doc_ocs_088_2025',70,'‘oposta de Software e Servigos O Cliente concorda em: A) instalar e habilitar prontamente o cdédigo para Programas IBM ou a Codificag&o Interna sob Licenga IBM Sistema z ("LIC") do IBM zSeries necessdrio para estabelecimento de Precos por Sub-Capacidade; B) coletar e reter por um periodo ndo menor que seis meses os registros de dados SMF refe- rentes a todas as LPARs, por Maquina, que sejam necessarios para a Ferramenta de Relatdrios de Sub-Capacidade para cada Periodo de Relatério; C) rodar a versdo mais atualizada da Ferramenta de Relatério de Sub-Capacidade contra os dados SMF coletados a fim de produzir um Relatério de Sub-Capacidade. Atualizar o Relatério de Sub-Capacidade com as MSUs de Capacidade de Utilizagao da LPAR do Produto referentes a qualquer Programa IBM para o qual os dados SMF necessarios nado possam ser coletados. Caso tenha havido circunstancias especiais durante o Periodo de Relatério, o Cliente pode ainda fornecer valores alternativos conforme definido no Guia de Utilizagéo do SCRT, para cada Programa IBM, com uma explicagdo para a discrepancia. D) enviar para a IBM dentro do periodo especificado na Tabela de Encargos de Licenca para Capacidade Utilizada: a. o Relatério de Sub-Capacidade inicial baseado nos dados referentes ao Perjodo de Relatério inicial completo, referente a cada Maquina Elegivel que o Cliente queira que a IBM registre na modalidade de Preco por Sub-Capacidade; e b. os Relatorios de Sub-Capacidade subseqtientes que sdo baseados nos dados para cada Pe- riodo de Relatério completo para cada Maquina Elegivel registrada. Relatorios de Sub-Capa- cidade ndo podem ser usados para efetuar pedidos ou descontinuar licengas, movimentar licengas entre Maquinas, reportar ampliagdes de modelos de Maquinas, ou para habilitar ou desabilitar dispositivos de Programas IBM. Ambas as partes concordam que Relatorios de Sub- Capacidade que reflitam uma alteragdo a Capacidade de Utilizagdo da LPAR do Produto serdo considerados como sendo pedidos colocados pelo Cliente sem exigir mais nenhuma a¢do por parte do Cliente, e o Cliente autoriza a IBM a efetuar qualquer aumento ou diminuigao resul- tante no faturamento. Relatérios de Sub-Capacidade nao submetidos dentro do periodo es- tabelecido na tabela de Encargos de Licenga para Capacidade Utilizada: irdo resultar em Pro- gramas a serem faturados com base nas MSUs a Capacidade Plena; E) configurar sua Maquina para enviar semanalmente a IBM as TransmissGes de Dados de Disponibilidade do Sistema ("TSAD") usando o Dispositivo de Suporte Remoto ("RSF", Remote Support Facility). Isto permite que a IBM verifique que as MSUs da Capacidade de Utilizagao da LPAR do Produto que constam dos Relatérios de Sub-Capacidade que o Cliente transmite a IBM sejam consistentes com a efetiva configuragdo de maquina do Cliente. Uma forma al- ternativa de o Cliente coletar e transmitir estes dados é fornecida na publicagdo "Planeja- mento z/OS para Sub-Capacidade". Se o Cliente deixar de submeter os TSAD, isto podera re- sultar no faturamento dos Programas a base de MSUs a Capacidade Plena; F) designar uma pessoa da organizagao do Cliente com autoridade para discutir e resolver prontamente quaisquer perguntas relativas a Relatorios de Sub-Capacidade ou a inconsistén- cias entre o contetdo do Relatério de Sub-Capacidade, ou a autorizacao atual da licenga e os dados de configuragado reportados através do RSF; e Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 27 de 49').
source_page('doc_ocs_088_2025',71,'‘oposta de Software e Servigos G) notificar a IBM caso o Cliente decida migrar de Prego por Sub-Capacidade para WLC com base em MSUs a Capacidade Plena. 5. Verificagao De Conformidade Para os propésitos desta secdo, os "Termos do Programa CRA" significam os termos aplicaveis aos Programas CRA no Contrato de Cliente IBM e aos documentos de transacdes e anexos (inclusive este anexo). Apés devida notificagao, a IBM pode verificar se o Cliente esta em conformidade com os Ter- mos do Programa CRA em todos os sites e em todos os ambientes, nos quais o Cliente usa ou instala Programas CRA (para teste, uso produtivo ou de outra forma). Essa verificagdo sera feita durante o horario comercial normal do Cliente e de uma maneira que minimize interrup- gdes no andamento dos negocios do Cliente. A|BM pode usar um auditor independente para fazer a verificagdo, desde que a IBM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessario para verificar o uso e a instalagdo dos Programas CRA do Cliente e o cumprimento dos Termos do ProgramaCRA, o Cliente concorda em: 1) criar, man- ter e fornecer para a IBM e seus auditores registros escritos e outros, saidas das ferramentas do sistema e outras informagées eletrénicas ou impressas do sistema, inclusive informagédes referentes as configuracées do sistema no qual os Programas CRA operam; e 2) permitir que a IBM e seus auditores estejam presentes e observem o Cliente acessar as maquinas para fornecer tais registros, saidas e outras informagées do sistema. A IBM notificara 0 Cliente por escrito se qualquer verificagdo indicar que o Cliente nao esta em conformidade com os Termos do Programa CRA. O Cliente concorda em pagar pronta- mente quaisquer despesas adicionais e outros encargos. O Cliente se obriga a pagar com base no uso e implementacdo que fizer dos Programas CRA ou pela nado conformidade com os Ter- mos do Programa CRA a qualquer tempo durante o periodo que os Programas CRA estiverem licenciados para o Cliente. Os direitos e obrigacgdes nesta seg¢do permanecem em vigor durante o periodo em que os Programas CRA estiverem licenciados para o Cliente e por dois anos apés esse periodo. Esta segdo aplica-se a todos os Programas CRA licenciados dentro da Empresa do Cliente, inclusive quaisquer licengas em Anexos e Documentos de Transagées separados, nao obstante quais- quer provisdes de auditoria em contrario que possam estar contidas nesses documentos. Ambas as Partes concordam que a integra do acordo entre elas com relagao a esta transacao consiste deste Anexo, dos Documentos de Transacdo aplicaveis e do Contrato IBM (ou qual- quer contrato equivalente em vigor entre elas) e que tais documentos substituem qualquer prévia comunicagao verbal ou escrita entre as Partes. Uma vez assinado, qualquer reproducao deste Anexo feita por meios confidveis (por exemplo, fotocdpia ou facsimile) é considerada um original, desde que permitido pela Legislacgdo Local. AMBIENTE SYSPLEX PARALELO (INTC-5206-58) Ambiente Sysplex Paralelo: Para ser elegivel a encargos de licenga Sysplex Paralelo, o Cliente precisa ter duas ou mais maquinas do Grupo A ativamente acopladas, usando os dispositivos e ligagdes de acoplamento aplicaveis do Grupo B e operando os programas do Grupo C. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 28 de 49').
source_page('doc_ocs_088_2025',72,'roposta de Software e Se Anualmente, se a IBM solicitar, o Cliente devera fornecer a IBM um Pacote de Verificacgao IBM Sysplex Completo (disponivel em __ http://www-03.ibm.com/servers/eserver/zse- ries/swprice/sysplex/sysplex_valid.html) em qualquer ano, enquanto o Cliente estiver sob a precificagao PSLC. Encargos de Licenga Sysplex Paralelo seraéo baseados na soma das unidades de servi¢o (mos- tradas como milhdes de unidades de servigo por hora (MSU) de todas as maquinas de um ambiente Sysplex Paralelo em que um programa é usado. Para estarem ativamente acopladas, os seguintes critérios precisam ser atendidos: 1 - Todas as maquinas do Sysplex Paralelo precisam estar fisicamente conectadas através de conexées de acoplamento a um mesmo Dispositivo de Acoplamento do Grupo B desta Tabela. Além disso, 0 tempo de sincronizagao deve ser fornecido ao utilizar quaisquer ligagdes de timer a um mesmo Sysplex Timer ou ao acoplar ligagdes que transportem informagao de sin- cronismo do Protocolo de Tempo do Servidor (STP) em uma Rede de Sincronismo STP Coor- denada ("CTN"). OBS: Se um Dispositivo de Acoplamento for dividido em multiplas Partig6es Logicas (LPARs), todas as maquinas precisam estar conectadas a mesma LPAR do Dispositivo de Acoplamento. 2 - Todas as imagens z/OS, zOS.e, OS/390 e MVS/ESA V5 que compédem o ambiente Sysplex Paralelo precisam ter pelo menos uma fungao de capacitacdo de sistemas ativada em comum para usar o Dispositivo de Acoplamento ao longo de todas as imagens do sysplex. As fungdes de capacitac¢do de sistemas elegiveis estdo listadas abaixo: . Compartilhamento de Dados em nivel de aplicagao, incluindo: ° IMS/TM: com IMS DB ou DB2 ° CICS: com IMS DB ou DB2 ou VSAM RLS ° Compartilhamento de dados entre TSO e DB2 ° Um Banco de Dados elegivel de Fornecedor Independente de Software do Grupo C desta tabela. . GRS em Implementacdo Estrela . JES2 Checkpoint no Dispositivo de Acoplamento . Cache da base de dados do RACF . Processamento multi-sistema SmartBatch . Recursos Genéricos do VTAM . Sessdes Persistentes MULTINODE VTAM . Compartilhamento e chaveamento automatico de fitas Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 29 de 49').
source_page('doc_ocs_088_2025',73,'. Logger SYSLOG do Sistema (OPERLOG) . Logger LOGREC do Sistema . Logger "Resource Recovery Services" do Sistema . Filas de mensagens compartilhadas WebSphere MQ. . Filas de recall comuns HSM . Compartilhamento aprimorado de catalogo 3 - A configuragado e os modos de operacao descritos nesta tabela precisam ser o modo normal de operacao para este ambiente. As imagens z/OS, z/OS.e, OS/390 e MVS que participam das fungdes Sysplex listadas acima precisam representar pelo menos 50% da carga total z/OS, z/OS.e, OS/390 e MVS em cada maquina. Uma maquina s6 pode estar num Sysplex Paralelo, para efeitos de precos. Se a maquina for particionada, e as partigdes estiverem em diferentes Sysplex Paralelos elegiveis, o Cliente po- dera selecionar em qual Sysplex Paralelo a maquina estard incluida para efeitos de fatura- mento. Aumentos em qualquer encargo PSLC de Programa do Sistema z que sejam devidos a mudan- cas de classificagdéo MSU de alguma maquina para a qual o programa estava licenciado entra- rao em vigor por um periodo minimo de um més. O Cliente tem a opcao de selecionar o Workload License Charges ("WLC") ou o Parallel Sysplex License Charges ("PSLC"), se estiver disponivel, mas nao os dois, para todos os programas IBM em uma maquina que tenha z/OS ou z/OS.e licenciado para ela. Entretanto: 1 - os programas IBM com WLC podem nao estar licenciados para a mesma maquina que os programas IBM com PSLC; 2 - uma vez que vocé selecionou 0 WLC, vocé nao pode voltar para o PSLC sem a aprovagao prévia da IBM, que sera concedida a critério exclusivo da IBM; e 3 - os Programas WLC e os Programas PSLC podem nao ser agregados juntos para efeito de definicao de precos. Informagées adicionais relativamente aos aspetos técnicos da agregacdo Sysplex Paralelo e informagées detalhadas sobre as ferramentas, processos e procedimentos podem ser encon- tradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zse- ries/swprice/sysplex/ GrupoA Para informacées de produtos IBM, Amdahl e HDS, consulte http://www.ibm.com/zseries/li- brary/swpriceinfo/ (Veja Maquinas com PSLC=Sim ou PSLC=Agg na coluna PSLC). Nota: A fim de uma Maquina IBM 2066, 2086 ou 2096 seja elegivel, o Cliente precisa assinar também o Anexo de Encargos Licen¢a de Software para EWLC, TWLC, zELC e z/OS.e, INTC-6587). Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 30 de 49').
source_page('doc_ocs_088_2025',74,'roposta de Software e Se Grupo B Dispositivos de Acoplamento elegiveis podem ser um dos seguintes: 1. Dispositivos de Acoplamento isolados em maquinas IBM ou de outro fabricante, conforme listados na coluna de Maquinas da secdo de Dispositivos de Acoplamento Isolados em http://www.ibm.com/zseries/library/swpriceinfo/ Maquinas Amdahl, Comparex, Fujitsu, HDS, Hitachi e Olivetti precisam ter os dispositivos de acoplamento externos instalados e operacionais. 2. Processadores (maquinas) em que LPARs possam ser configurados para atuar como Dispo- sitivos de Acoplamento conforme listado na segdo apropriada do fabricante em http://www.ibm.com/zseries/library/swpriceinfo/ Maquinas que se qualificam sao designadas pelas letras "CF" na coluna de Dispositivo de Aco- plamento. As seguintes condig6es especificas se aplicam a estes processadores (maquinas): Para IBM: Uma maquina com um Dispositivo de Acoplamento Interno (ICF), ou Um 9672, 2064, 2066, 2084, 2086, 2096, 2094, 2097, 2098, 2817, 2818, 2827, 2828, 2964, 2965, ou equipamentos mais atualizados com um ou mais complexos eletrénicos centrais (CECs) ou partigdes logicas rodando o cédigo de controle do Dispositivo de Acoplamento, ou Um 9021 com o nivel de engenharia 228270 ou posterior instalado, e uma parti¢ao logica rodando o cédigo de controle do Dispositivo de Acoplamento. Grupo C2 Os seguintes programas, no nivel de release especificado ou superior, sao requeridos. Descrigao Cédigo de Programa UM DENTRE 2/OS.e (z/OS.e propriamente dito nao é elegivel a PSLC) 5655-G52 OU Z/OS V2 5650-ZOS ou Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 31 de 49').
source_page('doc_ocs_088_2025',75,'Proposta de Software e Servicgos 2/OS V1 OU Os/390 OU Os/390 V2 OU MVS/ESA Versdo 5 Release 2.2, e com fungdo plena ou qualquer das alternativas 1a5,e ACF/VTAM Versao 4 Release 3 para MVS/ESA OU MVS/ESA Versao 5 Release 1, e ACF/VTAM Verso 4 Release 2 para MVS/ESA Um Gerenciador de Banco de Dados Paralelo - um dos seguintes: IMS/ESA Vers&o 14 com o dispositivo IMS DB IBM Database 2 para MVS/ESA Verso 11 ADAPLEX+ (3) ORACLE? Parallel Server para MVS (4) CA-IDMS Rel 14.0 (5) 5694-A01 5645-001 5647-A01 JES2 5655-068, ou JES3 5 069 5695-117 JES2 5655-068, ou JES3 5 069 5695-117 5635-A05 5615-DB2 Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 32 de 49').
source_page('doc_ocs_088_2025',76,'‘oposta de Software e Servigos CA-Datacom Rel 9.0 (5) Um Gerenciador de TransacGes Paralelo - um dos seguintes: CICS/ESA Versdo-5 5655-Y04 IMS/ESA Versao 14 com dispositivo IMS/TM 5635-A05 Tivoli Netview for z/OS Versdo 6 5697-NV6 WebSphere MQ for z/OS Versdo 8 5655-W97 Enterprise Cobol for z/OS Versao 5 5655-W32 Enterprise PL/I Versdo 4 5655-W67 (2) Qualquer alteracao a esta lista de programas precisa ser acordz por escrito pela IBM. (3) Um produto da Software AG. (4) Um produto da Oracle Corp. (5) Um produto da Computer Associates Corp. Tributos Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tri- butos incidentes na data base, os quais sdo de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o CLIENTE que, caso ocorra alteragado quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto & forma de recolhimento, e/ou quanto a tributa¢do dos itens que integram o custo dos Servi- ¢os/Produtos, e/ou quanto a qualquer outro aspecto legal relativo aos tributos incidentes na data base, assim como caso ocorra a criagdo e incidéncia de novo tributo sobre a operacdo, os precos contratados serao alterados de forma a refletir a diminuicéo ou aumento efetiva- mente ocorrido. Da mesma forma, caso ocorra alteracgdo do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de prestacdo dos Servicos, e/ou a alteragdo da forma de comercializacdo dos Produtos e/ou Servicos, e/ou, ainda, a alterac4o da classificagdo tributaria dos Servicos, os precos contratados serdo alterados de forma a refletir o aumento ou a diminui¢do efetiva da aliquota de tributos cabiveis. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 33 de 49').
source_page('doc_ocs_088_2025',77,'‘oposta de Software e Servigos Nos contratos que tenham como objeto exclusivamente a prestagao de Servicos, nao devera ser deduzido do valor a pagar junto a IBM qualquer retengdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03. Prazos . Prazo de Validade da Proposta: 30 dia(s) a partir da data de emissdo. . Prazo para pagamento sem incidéncia de encargos moratérios: 35 (trinta e cinco) dia(s) apds a data de emissdo da NFF ou Fatura, inclusive. Instalagdo Ainstalagao e adaptacdo dos Programas ao ambiente operacional do Cliente, salvo se previsto em contrario neste documento. Se solicitado, a IBM possa prestar tais servicos mediante a cobranga de encargos em separado aprovados pelo Cliente e desde que dentro dos limites legais para aumento do valor contratual. Garantia Em relagdo aos Programas, a IBM garante que na data de entrega eles estardo de acordo com suas especificagdes. Apos aceitacdo desta Proposta, o Cliente emitira um Instrumento Contratual apropriado com os Termos e Condigées para formalizar a contratac¢ao. Obrigagées da IBM: 1. A IBM obriga-se a manter durante toda a execu¢ao do contrato, a compatibilidade com as suas obrigagdes assumidas e todas as condicées de habilitacdo e qualificagdo comprovadas quando da assinatura do contrato. 2. A IBM sera responsavel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos do art. 70 da lei de licitagées. Ficam excluidos os danos indiretos, como por exemplo, perda de lucros ou de receita. 3. A IBM obriga-se a aceitar o aumento ou diminuigao do valor total do contrato corrigido anualmente até o limite de 25% (vinte e cinco por cento). Disposi¢gdes Gerais 1. Nos termos da lei aplicavel, o contrato do Cliente refletira as condigées desta Proposta, incluindo-a como parte integrante, e incluira as clausulas sobre a completa qualificagdo das partes, a forma de contratagao (referéncia ao processo administrativa de licitagdo, dispensa ou inexigibilidade), aceitagao dos servigos (compativel com o objeto), crédito pelo qual cor- rerad a despesa (dotagdo orgamentaria e emissdo de nota de empenho), direitos e responsa- bilidades das partes, casos de resciséo que poderdo apenas citar o artigo prdprio da lei de licitagdes, a legislagao aplicavel e o foro. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 34 de 49').
source_page('doc_ocs_088_2025',78,'Proposta de Software e Servigos 2. AIBM estara faturando o licenciamento da cessdo de uso de Programas a partir do estabe- lecimento prestador desses Servicos, a Filial Hortolandia - Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 - Hortolandia - SP, CNPJ: 33.372.251/0062-78. 3. O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicaveis sdo aplicados a dados pessoais contidos no Contetido, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protecao de dados identificadas em http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicavel ao Servico pode ser encontrado em http://www.ibm.com/mysu- pport/s/article/support-privacy A IBM Brasil Ltda. Prezados Senhores, Estamos de acordo com a Proposta de Produtos IBM numero 571559 -1 e solicitamos a emis- so dos instrumentos contratuais especificos. RIO DE JANEIRO, de de 2025. Aceito por CLIENTE: Banco Nacional de Desenvolvimento Econémico e Social - BNDES Assinatura Nome Cargo Proposta Comercial n° OO6Ka00O0ONTYleIAH Confidencial BNDES / IBM Pagina 35 de 49').
source_page('doc_ocs_088_2025',79,'Proposta de Software e Servicgos Anexo 2 — Suplemento De Programas OTC IPLA e Subscrigdo e Su- porte (S&S) zSeries para Sub-Capacidade 1. Relagdo de Programas Maquina Designada Tipo/Modelo 2059-B17 02005GO Encargos Continuos - Subscri¢4o e Suporte (S&S) Data Solicitada para ] Data de Re- Entrega (*) feréncia (**) u s (R$) s (R$) Prog./ Disp. sob Licenga/ Part Number Descrigao IBM Z Workload 5698851 Scheduler S&S 1 NC NC 09/02/2025 01/01/2025 IBM Z Workload _S010CSM Scheduler S&S - - 22.898,83 - - 1BM Z Workload —AAAA0013 Scheduler S&S 8 7 . 7 7 Total SWO 22.898,83 TOTAIS (R$) 22.898,83 - - (*) AIBM envidara esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e manterd o Cliente atualizado com relagdo a previsdo de entrega (**) Os Precos serao calculados tendo como referéncia esta data. Data de Referéncia corres- ponde a Data Base do Prego. 2. Licengas de Uso (Cessdo de Uso de SW) Estes produtos sdo licenciados de acordo com os Termos e Condi¢ées do International Pro- gram License Agreement - IPLA - juntamente com os suplementos para contratacdo de S&S e respectivos adendos, nos quais esto inclusos os servigos técnicos em garantia, de acordo com a quantidade de processadores onde estes produtos estardo sendo usados. Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 36 de 49').
source_page('doc_ocs_088_2025',80,'‘oposta de Software e Servigos 3. Licenga de Subscrigado e Suporte (Uso de Novas VersGes e Novos Releases) Os termos do referido licenciamento serao regidos de acordo com a clausula 10 deste suple- mento. 4, Revisdo de Encargos 4.1 Encargos Continuos Os encargos estabelecidos neste Suplemento serdo revistos a cada dia primeiro do Més de Revisdo de Encargos, previsto neste Suplemento (Data de Revisdo). A primeira revisdo efe- tuar-se-4 quando os encargos tiverem completado, no minimo, 12 (doze) meses de vigéncia, contados a partir da Data de Referéncia, conforme especificada neste Suplemento. As revi- sdes subseqiientes serao efetuadas a cada periodo sucessivo de 12 (doze) meses contados da Data de Revis&o anterior. A revisdo efetuar-se-a da seguinte forma: No més de revisdo os encargos devidos serdo rejustados confome disposto abaixo: O valor dos encargos devidos sera ajustado anualmente através do IPCA (ou o que vier a substitui-lo eventualmente) considerando o acumulado dos 12 (doze) ultimos meses anteriores ao més da revisdo de precos. . O valor base para aplicagado do reajuste pelo IPCA sera o ultimo faturamento emitido no més anterior ao més da revisdo. Caso, em uma Data de Revisdo, exista impedimento legal para a Revisdo de Encargos, a revisdo dos mesmos somente se efetuara no dia primeiro do més subseqiiente ao término de tal im- pedimento. Os valores revistos passardo a viger a partir dessa data, inclusive. Contudo, as Datas de Revisdo subseqtientes, inicialmente contratadas serao mantidas. 4.2 Encargos Unicos Os encargos Unicos e iniciais, j4 faturados, e por periodo definido, cujo periodo ja se tenha iniciado, ndo estardo sujeitos a esta revisdo de encargos. 5. Prazo 5.1 Encargos Continuos O prazo de vigéncia deste Suplemento tera inicio na data de sua assinatura e tera como tér- mino o dia anterior a primeira Data de Revisdo dos encargos, definida no Item - Revisdo de Encargos, acima. Dai em diante, este Suplemento sera automaticamente renovado por periodos consecutivos de 12 (doze) meses, a menos que rescindido por qualquer das Partes nos termos do Contrato em referéncia ou deste Suplemento, ficando estabelecido que a cada data de inicio de novo periodo contratual os encargos serdo revistos conforme previsto no Item - Revisdo de Encar- gos. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 37 de 49').
source_page('doc_ocs_088_2025',81,'‘oposta de Software e Servigos Para os programas ainda nao entregues pela IBM, as disposic¢ées estabelecidas neste instru- mento, no que tange as obrigagées do Cliente, sd serao validas e eficazes a partir do recebi- mento, pelo mesmo, dos referidos programas. 5.2 Encargos Unicos Os encargos Unicos, iniciais e por periodo definido serdo devidos apds a remessa do Programa pela IBM. 6. Faturamento e Pagamento O pagamento dos encargos Unicos e dos Encargos de Continuos sera devido contra apresen- tacdo da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que so havera incidéncia de encargos moratorios caso o referido pagamento nao seja efetivado dentro do prazo previsto no item 8.ENCARGOS MO- RATORIOS. 6.1 Encargos Continuos O primeiro faturamento se dara no 12 (primeiro) dia do més seguinte ao da instalacao do Programa. A IBM faturara mensalmente os Encargos Continuos subsequentes Independente da data de desligamento do Programa, os Encargos Continuos serao devidos até 0 Ultimo dia do més em que esta ocorrendo o referido desligamento. 6.2 Encargos Unicos O pagamento dos encargos relativos aos programas que é feito de uma Unica vez é chamado de Encargos Unicos. A IBM faturara os encargos Unicos apos a remessa do Programa. 7. Pagamento Qualquer pagamento efetuado pelo Cliente sem que sejam identificadas as faturas que estao sendo pagas, sera aplicado pela IBM nas faturas vencidas e ndo pagas, bem como com seus respectivos encargos moratdrios, e sempre da mais antiga para a mais nova. O pagamento de quaisquer outros encargos deverd ser feito conforme especificado na NFF ou Fatura respectiva. Todos os pagamentos sero feitos no escritério da IBM, nos bancos autorizados ou a pessoa ou firma a quem a IBM conferir procuragdo especifica. 8. Encargos Moratorios O n&o pagamento de quaisquer valores devidos pelo Cliente nas datas acima mencionadas das NFF e Faturas Comerciais implicara a incidéncia dos seguintes encargos moratérios, até a data do efetivo pagamento: . Correc¢do Monetaria com base na evolucgdo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata di e Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 38 de 49').
source_page('doc_ocs_088_2025',82,'‘oposta de Software e Servigos 8.1 Encargos Continuos Para Encargos Continuos os encargos moratérios passarao a incidir a partir do primeiro dia do més seguinte em que o servico foi prestado ou 30 (trinta) dias apds a data de emissdo da NFF ou Fatura, inclusive, o que ocorrer por ultimo. 8.2 Encargos Unicos Para Encargos Unicos, os encargos moratorios passarao a incidir 30 (trinta) dias apds a data de emissdo da NFF ou Fatura, inclusive. 9. Tributos Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tri- butos incidentes na data base, os quais sao de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM eo CLIENTE que, caso ocorra alteragado quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto a forma de recolhimento, e/ou quanto a tributacgado dos itens que integram o custo dos Servi- ¢os/Produtos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decis&o judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operagao, os precos contratados serdo alterados de forma a refletir a diminuigdo ou aumento efetivamente ocorrido. Da mesma forma, caso ocorra alteracdo do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de prestacdo dos Servicos, e/ou a alteragdo da forma de comercializacdo dos Produtos e/ou Servicos, e/ou, ainda, a alteraco da classificagdo tributaria dos Servicos, os precos contratados serdo alterados de forma a refletir o aumento ou a diminuicgdo efetiva da aliquota de tributos cabiveis. Nos contratos que tenham como objeto a prestacdo de Servigos, ndo devera ser deduzido do valor a pagar junto a IBM, qualquer retengdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03. 10. Subscri¢gdo e Suporte (S&S) 10.1 Aquisi¢ao de Subscrigao e Suporte (INTC-6011-02) A Aquisi¢ao de S&S, incluindo os servigos de suporte técnico em garantia (S&S) pelo Cliente, inclui: 1. subscri¢do, como atualizagdes de Programa, aprimoramentos, servico preventivo ou novas versdes/releases; 2. assisténcia técnica, via telefone e, se disponivel, por acesso eletrénico, para consultas en- volvendo perguntas relacionadas a defeitos de cddigo; e 3. resposta a regulamentag¢ao, como informacao sobre mudangas exigidas por orgdos gover- namentais. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 39 de 49').
source_page('doc_ocs_088_2025',83,'‘oposta de Software e Servigos SWM 6 fornecido apenas para aqueles Programas Elegiveis instalados dentro da Empresa do Cliente. 10.1.1 Subscrigéo e Suporte Para Programas operando na plataforma zSeries (S/390) ou equivalente: Programas Elegiveis: Programas sob Licencga para os quais estd disponivel o S&S sdo listados em www- 1.ibm.com/servers/eserver/zseries/library/swpriceinfo/. Clique em Exhibits: Subscription and Support. Periodo de Subscri¢ao e Suporte: Um ano. Quando o Cliente efetuar 0 pedido de S&S junto com um Programa, o Periodo de S&S inicial comeca na data em que a IBM disponibiliza o Programa para o Cliente. Se o Cliente rescindir o S&S, a IBM nao efetuara qualquer crédito relativo a parte nao utilizada de um Perjodo de S&S. A rescisdo deve ser notificada com no minimo 30(trinta) dias de antecedéncia. S&S: Para a parte inalterada de um Programa, e na medida em que os problemas possam ser recriados no Ambiente Especificado de Operacdo, estado inclusas: 1. Corregdes de cédigo: cédigo para corrigir desvios substanciais das Especificagdes entdo apli- caveis do Programa que tenham sido relatados; 2. Corregdes: corregdes de cddigo, restrigdes ou resolucdo existentes para problemas relata- dos; 3. Atualizagées de Programa: distribuicdo periddica de conjuntos de corregées de cddigo, cor- recdes, aprimoramentos funcionais (inclusive modificagdes para cumprir exigéncias governa- mentais) e novas versGes e releases do Programa e da documentacao. 4. Assisténcia Técnica: assisténcia remota por telefone, correio, fac-simile (fax) ou e-mail para abordar suspeitas de defeitos de Programa. O centro de suporte da IBM oferece assisténcia técnica no pais do Cliente. Detalhes, incluindo hordrios de operagao, sdo especificados no Manual de Referéncia de Suporte de Software, em www.techsupport.services.ibm.com/gui- des/handbook.html Encargo de Retomada: Igual ao valor total de todos os Encargos de S&S que o Cliente teria pago durante o intervalo da interrup¢ao (i) se o Cliente nao tivesse recusado S&S no momento em que adquiriu a licencga de um Programa para o qual o Cliente agora deseja contratar S&S; ou (ii) se o Cliente quiser retomar S&S que ele tenha rescindido anteriormente. Um Periodo de S&S neste caso tem inicio na data em que a IBM aceitar o pedido do Cliente. 10.2 Condigées de Transferéncia de Subscrigao e Suporte O Cliente pode transferir S&S apenas para um local dentro de sua Empresa e localizado no Brasil. Uma "Empresa" neste Instrumento é qualquer entidade legal (tal como uma corpora- Gao) e as subsididrias de que possui mais de 50 por cento. 10.3 Responsabilidades do Cliente O Cliente concorda que quando ele adquire S&S para um Programa: Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 40 de 49').
source_page('doc_ocs_088_2025',84,'. Ele ira adquirir S&S no mesmo nivel de autorizacdo de uso que tem o Programa para o qual ele esta adquirindo S&S, bem como para todas as cépias do Programa usadas naquele mesmo local. Isto inclui Programas que o Cliente ja tenha adquirido, e os que ele possa adqui- rir depois; . O Cliente concorda que ele é responsavel pelos resultados obtidos ao usar S&S; . O Cliente é responsavel por proteger adequadamente seu sistema e todos os dados nele contidos sempre que a IBM efetuar acesso remoto autorizado pelo Cliente para ajuda-lo a isolar a causa de um problema de software; . Ele deve conceder a IBM acesso suficiente, livre e seguro as suas instalagdes para que a IBM possa cumprir suas obrigagées; . Ter equipamento ou programas especificados instalados em sua localidade, se S&S for fornecido através de uma ligacdo de telecomunicacées; . N&o ceder ou transferir de qualquer outra forma este Instrumento ou seus direitos de acordo com este Instrumento, nem delegar suas obrigagdes sem a prévia autoriza¢do por escrito da IBM. Qualquer tentativa de fazé-lo sera nula. 10.4 Principios Gerais do Relacionamento entre as Partes Ambas as partes concordam que de acordo com este Instrumento: . Nenhuma das partes concede a outra o direito de utilizar suas marcas registradas, nomes comerciais ou outras formas de designacdo (ou de qualquer uma de suas Empresas) em qualquer promogao ou publicagado sem o prévio consentimento por escrito da outra Parte. . Toda informagcao trocada é nao-confidencial. Se qualquer das partes precisar trocar informagées confidenciais, isto sera feito sob um Instrumento assinado de confidencialidade; . Cada uma das partes é livre para celebrar Instrumentos similares com terceiros; . Cada uma das partes pode comunicar-se com a outra por meios eletrénicos, e esta comunica¢ao sera aceita como um documento por escrito e assinado na medida do que a legislagdo aplicavel permitir. Um cédigo de identificagdo (denominado "ID do usuario") con- tido em um documento eletrénico é suficiente para certificar a identidade do remetente ea autenticidade do documento. . AIBM podera fornecer algumas partes do S&S através de uma conexdo de telecomu- nicagdes; . Cada uma das partes dara a outra oportunidade razoavel de sanar o problema antes de declarar que ela deixou de cumprir suas obrigagdes; O Cliente concorda que este Instru- mento nao cria qualquer direito ou causa de acdo judicial para qualquer terceiro, nem a IBM sera responsavel por qualquer demanda de terceiros contra o Cliente exceto conforme auto- rizado pela se¢do abaixo de Limitagdo de Responsabilidade nos casos de lesdes corporais (in- clusive morte) ou dano a propriedade real ou propriedade pessoal tangivel pelo qual a IBM seja legalmente responsavel; Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 41 de 49').
source_page('doc_ocs_088_2025',85,'roposta de Software e Se . Os prazos prescricionais observardo o disposto nos Artigos 205 e 206 do Cédigo Civil Brasileiro, Lei no. 10.406 de 10 de janeiro de 2002. . Nenhuma das partes é responsavel por falhas no cumprimento de quaisquer obriga- g6es devido a causas fora do seu controle; . Se qualquer provisdo deste Instrumento for considerada invalida ou inimputavel, as demais provisdes permanecerdo em pleno vigor e efeito; e . O Cliente concorda em permitir que a International Business Machines Corporation e suas subsidiarias armazenem e usem a informagao de contato do Cliente, inclusive nomes, numeros de telefones e enderecos comerciais de e-mail, em qualquer lugar onde operem. Estas informagdes serdo processadas e usadas em conexdo com as relagdes comerciais entre a IBM eo Cliente, e poderdo ser fornecidas a empresas contratadas atuando em beneficio da IBM, Parceiros Comerciais IBM que promovam, comercializem e déem suporte a determina- dos produtos e servicos da IBM e cessionarios da International Business Machines Corporation e de suas subsididrias, para usos compativeis com o relacionamento de negécios entre as par- tes. 10.5 Garantia de Subscrigado e Suporte A IBM garante que S&S sera fornecido usando cuidado e capacitacdo, e de acordo com sua descrigdo atualizada. As garantias serdo anuladas no caso de mal uso, acidente, modificagao, ambiente fisico ou operacional inadequado, operagao em ambiente diferente do ambiente especificado de ope- ragdo ou falha causada por um produto pelo qual a IBM nao seja responsavel. ESTAS GARANTIAS SAO AS GARANTIAS EXCLUSIVAS DO CLIENTE E SUBSTITUEM TODAS AS DE- MAIS GARANTIAS OU CONDICOES, EXPRESSAS OU IMPLICITAS, INCLUINDO, MAS NAO SE LI- MITANDO, AS GARANTIAS IMPLICITAS OU CONDICOES DE COMERCIALIZACAO E ADEQUACAO AUM FIM ESPECIFICO. A IBM nao garante fornecimento ininterrupto ou livre de erros de S&S. 10.6 Limitagao de Responsabilidade para Subscri¢ao e Suporte (S&S) Podem advir circunstancias em que, por falha ou outro ato de responsabilidade da IBM, 0 Cliente tenha direito a recuperar danos diretos da IBM. Em cada um desses casos, indepen- dentemente do fundamento que qualifica o CLIENTE a reclamar danos diretos da IBM (inclu- indo inadimplemento contratual, negligéncia, declaragao falsa ou outra reivindicacgao contra- tual ou de responsabilidade civil extracontratual), a responsabilidade da IBM se limita: 1. a danos diretos por lesdo corporal (inclusive morte) e danos a imdveis e bens pessoais tan- giveis;e 2. o valor referente a qualquer outro dano direto real, até o maior valor entre USS 100.000,00 (ou equivalente em moeda nacional corrente) ou os encargos relativos a "S&S" que constitui 0 objeto da reivindicagao. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 42 de 49').
source_page('doc_ocs_088_2025',86,'roposta de Software e Se Este limite se aplica também a qualquer Parceiro Comercial, subcontratado ou desenvolvedor de Programa da IBM. E 0 maximo pelo qual a IBM e seus Parceiros Comerciais, subcontratados e desenvolvedores de Programa sao coletivamente responsaveis. Itens pelos quais a IBM nao se responsabiliza Sob nenhuma circunstancia a IBM, seus Parceiros Comerciais, subcontratados ou desenvolve- dores de Programas serdo responsaveis por qualquer das seguinte situagdes: 1. reivindicagdes de danos diretos feitas por terceiros contra o Cliente (exceto aquelas espe- cificadas no primeiro item listado acima); 2. perda de, ou danos a, registros ou dados do Cliente; ou 3. perdas ou danos especiais, incidentais ou indiretos, ou por quaisquer danos de conseqiién- cia econémica (inclusive lucros cessantes ou economias nao realizadas), mesmo que a IBM seja informada da possibilidade deles ocorrerem. 11. Precos de Sub-Capacidade para Programas Aditivos de Precos de Sub-Capacidade para Programas do Sistema z IBM (INTC-6929-06) 11.1 Termos Incorporados Definigées: EWLC (Entry Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos Business Class (z10BC, z9BC, eServer zSeries z890 e z800). A modalidade EWLC permite aos clientes qualificados pagar sub-capacidade software IBM elegiveis com base na utilizaggo do LPAR ou LPARs onde esse produto é executado desde que estejam em um Sysplex Paralelo totalmente qualificado. WLC ou VWLC (Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos IBM System z rodando z/OS ou z/TPF no modo z/Arquitetura (64-bit). System 210 EC, System z9 EC, eServer zSeries 990, e eServer zSeries 900 servidores podem ser preci- ficados por subcapacidade, quando em um Sysplex Paralelo ou quando stand-alone. AWLC (Advanced Workload License Charges) — Modalidade de precificagao mensal utilizada para equipamentos IBM 213 (z13), IBM zEnterprise EC12 (zEC12), rodando z/OS ou z/TPF no modo z/Architecture (64-bit), quando stand alone, ou quando em um Sysplex Paralelo, ou em quando em 2z/TPF Loosely Coupled Complex. Os servidores IBM z13s (z13s), IBM zEnterprise BC12 (zBC12) e IBM zEnterprise 114 (2114) podem ter AWLC quando em umz / OS ativamente acoplado Sysplex paralelo ou z / TPF Loosely Coupled Complex for composto inteiramente de sistemas z ou servidores mais recentes. AEWLC (Advanced Entry Workload License Charges) — Modalidade de precificagao mensal uti- lizada para equipamentos a IBM 213s (213s), IBM zEnterprise BC12 (zBC12) e IBM zEnterprise 114 (z114) rodando z/OS, z/TPF, ou z/VSE em z/Arquiteture (64-bit). Todos os produtos elegi- veis para sub-capacidade serdo tarifados usando a métrica de precos do AEWLLC, os restantes produtos elegiveis a ndo subcapacidade serdo tarifados utilizando a estrutura de precos Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 43 de 49').
source_page('doc_ocs_088_2025',87,'roposta de Software e Se Tiered EWLC (TWLC). O AEWLC é precificado quando as maquinas elegiveis estao em stand- alone, quando agregadas em Parallel Sysplex os pregos séo mensaurados pela métrica AWLC Capacidade de Utilizagéo de LPAR do Produto — A maior quantidade de MSUs utilizadas pelas partigdes ldgicas (“LPARs”) combinadas, nas quais um Programa da IBM sujeito aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC execute simultaneamente durante o Periodo de Relatério. A quantidade de MSUs é baseada em uma utilizagdéo com média continua de quatro horas ("four-hour rolling average"). Capacidade de Utilizagéo do Produto — A maior quantidade de MSUs utilizadas simultanea- mente por todas as cépias de um Programa da IBM, que estejam executando na mesma Ma- quina Elegivel durante o Periodo de Relatério. A quantidade de MSUs é baseada em uma uti- lizagéo com média continua de quatro horas ("four-hour rolling average"). Familia de Sistema Operacional — Um sistema operacional da IBM e o middleware IBM que execute sob tal sistema operacional da IBM. Os sistemas operacionais aplicaveis da IBM sao 2/OS, z/TPF e z/VSE V4 ou superiores. LPAR Hospede - z/TPF ou z/OS, quando estiver executando sob z/VM. Maquina Elegivel — Uma Maquina para a qual um Sistema Operacional Elegivel esta licenciado. As Maquinas Elegiveis estao especificadas acima, nas descrigdes das modalidades: VWLC/ WLC/ AWLC/ AEWLC/ EWLC MSUs — Milhdes de Unidades de Servico por hora; medida da capacidade da carga de trabalho de uma Maquina Elegivel. MSUs de Capacidade Total — A capacidade total de uma Maquina Elegivel. LPAR Nativo - z/TPF ou z/OS, quando nao estiver executando sob z/VM. Periodo de Relatério — O periodo que comeca no segundo dia de um més e termina no pri- meiro dia do més seguinte. Preco por Subcapacidade — Estabelecimento de encargos para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC com base em uma quantidade de MSUs inferior 4 quantidade total de MSUs de uma Maquina. Relatorio de Subcapacidade — Um relatério gerado pelo SCRT para permitir que a IBM calcule o Preco por Subcapacidade dos Programas sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e /ou CMLC. O Cliente fica obrigado a enviar o relatério 4 IBM somente se 0 Preco por Subcapacidade estiver em vigor. SCRT —A versdo mais recente da Ferramenta de Relatérios de Subcapacidade da IBM (ou “IBM Sub Capacity Reporting Tool”) disponibilizada pela IBM. O SCRT analisa os dados dos Recursos de Gerenciamento do Sistema (“SMF” ou “System Management Facilities”), os dados do SCRT89 e outros dados, calculando a Capacidade de Utilizagdo de LPAR do Produto para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC. Sistema Operacional Elegivel — Um sistema operacional especificado na Se¢ao "Demonstrativo AWLC", que execute na modalidade z/Architecture (64 bits) em uma Maquina Elegivel. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 44 de 49').
source_page('doc_ocs_088_2025',88,'‘oposta de Software e Servigos 11.2. Definigdes Adicionais 1. Ambiente Maquina isolada ou Sysplex Paralelo 2. Termos baseados em Execucdo: Termos de licenca baseados em Execucao se aplicam a Programas Elegiveis cujo valor se ba- seie na capacidade do Ambiente de execugdo (do momento de execucdo). A capacidade de um Programa Elegivel com termos baseados em Execucao precisa ser igual a capacidade dos LPARs em que ele esta sendo executado. 3. Termos baseados em Referéncia: (a) Termos de licenga baseados em Referéncia se aplicam a Programas Elegiveis que adicio- nam valor a Programas de encargo de licenga mensal (MLC) especificos. A capacidade de um Programa Elegivel com termos baseados em Referéncia precisa ser igual a capacidade do Pro- grama MLC aplicavel. Este Programa MLC é denominado "Programa Pai/ Referéncia." (b) Programas Elegiveis com termos baseados em Referéncia adicionam valor ao Programa Pai/ Refer€ncia em todo o Ambiente, independente de onde os Programas sdo executados dentro do Ambiente. (c) Quando um Programa Elegivel com termos baseados em Referéncia é usado em um Sysplex Paralelo qualificado a capacidade do Programa Elegivel precisa ser igual 4 capacidade dos Pro- gramas Pais/ Referéncias ao longo do Sysplex Paralelo. (d) Quando existirem multiplas vers6es do Programa Pai/ Referéncia licenciados no Ambiente, os encargos IPLA serdo baseados no total de MSUs faturaveis dos Programas Pai/ Referéncia, mas limitados pela capacidade MSU z/OS do Programa Pai/ Referéncia. 4. Termos baseados em z/OS: Termos de licenga baseados em z/OS se aplicam a Programas Elegiveis que oferecem valor a maquina especifica em que o Programa é usado. A capacidade de um Programa Elegivel com Termos baseados em z/OS precisa ser igual 4 capacidade do z/OS naquela maquina. 11.3. Qualificagées 1. O Cliente precisa concordar em manter a IBM informada a respeito do tipo, modelo e nu- mero de série de cada maquina em que cada Programa Elegivel esteja executando. O escopo da monitoragao do Cliente se estende a todas as maquinas de sua Empresa, independente dos Programas Elegiveis terem encargos de Sub-Capacidade ou de Capacidade Plena. Se o Cliente ndo quiser ou nado puder cumprir suas responsabilidades de monitoragdo, a IBM po- dera rescindir este contrato mediante notificagao prévia por escrito de 30 dias. Neste caso se aplicariam termos de Capacidade Plena. 2. Se o Cliente tiver Programas Elegiveis com termos baseados em Execugdo ou com termos baseados em 2/OS, ele precisa ter selecionado Pregos de Sub-Capacidade, conforme Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 45 de 49').
source_page('doc_ocs_088_2025',89,'‘oposta de Software e Servigos apropriado, na maquina em que o Programa Elegivel estiver sendo usado, caso contrario, MSUs de capacidade plena sao aplicaveis. 3. Se o Cliente tiver Programas Elegiveis com termos baseados em Referéncia, ele precisa ter selecionado Precos de Sub-Capacidade para sua respectiva modalidade de precificagao, con- forme apropriado, para os Programas Pai/ Refer€ncia. MSUs de Capacidade Plena se aplicarao a qualquer maquina em que o Programa Pai/ Referéncia nado esteja em modalidade de Sub- Capacidade. 4. z/OS ou z/OS.e precisam rodar em modalidade de z/Architecture (64-bits). 5. OS/390 e MVS nao podem ser licenciados para uma maquina com Pregos de Sub-Capaci- dade. 6. Para qualificagdes de maquinas especificas, consulte http://ibm.com/zseries/library/swpri- ceinfo/ 7. Relatorios mensais de Sub-Capacidade, gerados pela Ferramenta de Relatério de Sub-Ca- pacidade ("SCRT") precisam ser submetidos para manter a elegibilidade a precos de Sub-Ca- pacidade. (NOTA: No caso do Cliente nado poder submeter seu Relatério SCRT até o nono dia de calendario do més, ele precisa enviar um e-mail para scrtrpt@us.ibm.com até o nono dia do calendario, para solicitar uma extensdo. 8. No caso de uma situagdo fora do normal, o Cliente tera oportunidade de reescrever os valores MSU no Relatorio SCRT antes de envia-lo. O Cliente precisa fornecer uma explicacdo para cada correcao feita. 9. Termos de Sub-Capacidade nao podem ser transferidos para terceiros. 11.4. Revendedores Quando o Cliente efetua um pedido de Programas Elegiveis sob este aditivo através de um revendedor, a IBM nao é responsavel por 1) as agdes do revendedor, 2) qualquer obrigagao adicional que o revendedor possa ter em relacao ao Cliente, ou 3) qualquer produto ou servi¢o que o revendedor possa fornecer ao Cliente sob os contratos do revendedor. Quando o Cli- ente obtém Programas Elegiveis ou Subscri¢ao e Suporte ("S&S") de seu revendedor, é 0 re- vendedor quem estabelece os termos de encargos e de pagamento. A IBM, no entanto, esta- belece os termos de encargos e de pagamento para aumentos dos encargos que resultem da submissdo de Relatorios SCRT por parte do Cliente. 11.5. Encargos 1. Encargos Unicos sao baseados no numero de MSUs reportadas no Relatorio SCRT durante um Periodo de Relatdrio. Este valor corresponde a Capacidade de Utilizagdo do Produto em um LPAR de Programas Elegiveis com termos baseados em Execucao ou com termos baseados em 2/OS ou do Programa Pai/ Referéncia, conforme aplicavel. Se Prego por Sub-Capacidade nao estiver em vigor, encargos Unicos se baseiam nas MSUs de Capacidade Plena ou na Capa- cidade Plena do Modelo Légico, conforme apropriado. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 46 de 49').
source_page('doc_ocs_088_2025',90,'roposta de Software e Se NOTA: Informacdo sobre o processo de faturamento da IBM, inclusive como determinar o Periodo de Relatério aplicavel para os encargos de um determinado més, pode ser encontrada no site web "Canto de Sub-Capacidade", em http://www.ibm.com/zseries/swprice/subcap/ . 2. Para LPARs com z/OS nativo, o numero de MSUs associadas a um LPAR é equivalente ao maior valor de utilizagdo média observado em periodos méveis de 4 horas de um Periodo de Relatério. O Cliente pode gerenciar a utilizagdo de z/OS nativo no LPAR especificando explici- tamente a capacidade definida das partigdes légicas (LPARs) na Console de Gerenciamento do Hardware ("HMC"). Entretanto, isto nao é necessdrio para obter beneficios de Prego de Sub- Capacidade. 3. Se o Cliente decidir especificar a capacidade do(s) LPAR(s), a Ferramenta de Relatdrio de Sub-Capacidade usara o menor valor dentre a capacidade especificada e a utilizagéo média em intervalos méveis de 4 horas, para determinar a Capacidade de Utilizagdo do Produto em um LPAR para cada Programa. 4. Para LPARs com z/OS ou z/OS.e ndo-nativos (isto é, z/OS rodando debaixo de VM), a quan- tidade de MSUs associada a um LPAR é equivalente a capacidade maxima potencial de MSUs daquele LPAR. 5. A fungao limitadora do Sistema Operacional Elegivel é usada para assegurar que a carga de trabalho nao exceda a capacidade definida para o LPAR que o Cliente especificou em uma média deslizante de quatro horas. Para conseguir isto, a fun¢do limitadora pode automatica- mente reduzir e limitar os recursos de computador utilizados por cargas de trabalho rodando naquele LPAR. Ao definir a capacidade de um LPAR o Cliente autoriza a fungao limitadora a limitar os recursos do computador conforme definido. 6. Se Preco por Sub-Capacidade nao estiver em vigor, os encargos agregados sao baseados nas MSUs de Capacidade Plena ou na Capacidade Plena do Modelo Logico, conforme apropri- ado. Quando qualquer das condigdes acima nao se verificar, o Programa Elegivel nao se qualifica mais. O Cliente concorda que uma alteragao dessas sera considerada como um pedido colo- cado pelo Cliente sem necessidade de agao adicional da parte dele, e o Cliente autoriza a IBM a efetuar qualquer acréscimo resultante de faturamento, inclusive S&S se aplicavel. AIBM nao concedera créditos ou reembolso de encargos ja devidos ou pagos no caso da Ca- pacidade de Utilizagao do Produto em um LPAR referente a um Programa Elegivel cair abaixo do nivel autorizado entao corrente. 11.6. Responsabilidades da IBM 1. AIBM disponibilizaré o seguinte no Web site SCRT (http://ibm.com/zseries/swprice/scrt/): (a) a Ferramenta de Relatérios de Sub-Capacidade, que nao é cobrada. (NOTA: Notificagao por escrito de atualizacdes sera enviada por e-mail) (b) o processo para transmissdo de Relatérios SCRT e Notificagdo de Mudangas para a IBM. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 47 de 49').
source_page('doc_ocs_088_2025',91,'‘oposta de Software e Servigos 2. AIBM calcularad os MSUs aplicaveis para os Programas Elegiveis com termos Baseados em Referéncia ou termos baseados em z/OS usando os MSUs dos Programas Pai/ Referéncia ou z/OS, conforme aplicavel, a partir dos Relatorios SCRT. 11.7. Alteragées dos Termos A fim de manter a flexibilidade do relacionamento comercial entre as partes, a IBM pode al- terar os termos deste Aditivo notificando o Cliente por escrito com trés meses de antecedén- cia. No entanto, estas mudangas nao sao retroativas. Elas se aplicam, a partir da data de vi- géncia que a IBM especificar na notificagdo, apenas a novos pedidos e renovacées. Afora isto, para que uma alteracdo seja valida ela precisa estar assinada por ambas as partes. Termos adicionais ou distintos incluidos em qualquer comunicac¢ao escrita do Cliente (tal como um pedido) sao nulos. 11.8. Verificagao de Conformidade Para os propésitos desta secdo, os "Termos do Programa IPLA" significam o IPLA e os Aditivos aplicaveis (incluindo este Aditivo), além de documentos de transacées. Apés devida notificagao, a IBM pode verificar se o Cliente esta em conformidade com os Ter- mos do Programa IPLA em todos os sites e em todos os ambientes, nos quais o Cliente usa ou instala Programas IPLA (para teste, uso produtivo ou de outra forma). Essa verificacdo sera feita durante o horario comercial normal do Cliente e de uma maneira que minimize interrup- gdes no andamento dos negocios do Cliente. ABM pode usar um auditor independente para fazer a verificagdo, desde que a IBM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessario para verificar o uso e a instalagdo dos Programas IPLA do Cliente e o cumprimento dos Termos do Programa IPLA, o Cliente concorda em: 1) criar, man- ter e fornecer para a IBM e seus auditores registros escritos e outros, saidas das ferramentas do sistema e outras informagées eletrénicas ou impressas do sistema, inclusive informagées referentes as configuracdes do sistema no qual os Programas IPLA operam; e 2) permitir que a IBM e seus auditores estejam presentes e observem o Cliente acessar as maquinas para fornecer tais registros, saidas e outras informacées do sistema. A IBM notificara o Cliente por escrito se qualquer verificagdo indicar que o Cliente nao esta em conformidade com os Termos do Programa IPLA. O Cliente concorda em pagar pronta- mente quaisquer despesas adicionais e outros encargos. O Cliente se obriga a pagar com base no uso e implementagao que fizer dos Programas IPLA ou pela nado conformidade com os Ter- mos do Programa IPLA a qualquer tempo durante o periodo que os Programas IPLA estiverem licenciados para o Cliente. Os direitos e obrigacdes nesta secdo permanecem em vigor durante o periodo em que os Programas IPLA estiverem licenciados para o Cliente e por dois anos apos esse periodo. Esta secao aplica-se a todos os Programas ICA licenciados dentro da Empresa do Cliente, inclusive quaisquer licencas em Anexos e Documentos de Transacdes separados, nao obstante quais- quer provisées de auditoria em contrdrio que possam estar contidas nesses documentos. 12. Disposigées Finais Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 48 de 49').
source_page('doc_ocs_088_2025',92,'‘oposta de Software e Servigos O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicaveis s&o aplicados a dados pessoais contidos no Contetdo, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protecdo de dados identificadas em http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicavel pode ser encontrado em www.ibm.com/mysupport/s/article/su- pport-privacy Todas as relagdes referentes ao objeto deste Instrumento, serdo regidas Unica e exclusiva- mente pelos seus termos e condi¢ées. Todo e qualquer Pedido ou Ordem de Compra ("Or- dem"), ou documento equivalente, emitido pelo Cliente, devera mencionar, explicitamente, o numero deste Instrumento, sem o que a Ordem nao sera aceita pela IBM. Em caso de con- flito, os termos e condigdes deste Instrumento prevalecerdo sobre a Ordem. Quaisquer con- digdes eventualmente existentes na referida Ordem que aqui nado tenham respaldo serao con- sideradas sem efeito e nulas de pleno direito, nado gerando quaisquer obrigacdes entre as Par- tes. Quaisquer sugestées de alteragdo dos termos e condicées deste Instrumento deverdo ser apresentados pelo Cliente através de contraproposta formal a IBM, antes da assinatura deste documento. A contraproposta deverd ser negociada pelas Partes para produzir qualquer efeito. Todas as Ordens enviadas pelo Cliente a IBM antes da apreciacdo da contraproposta serdo regidas pelos termos e condigdes apresentados neste Instrumento. As Partes declaram que o Contrato em referéncia, e este Suplemento correspondem a mani- festacdo final, completa e exclusiva do acordo celebrado entre as Partes, substituindo as pro- postas ou contratos anteriores, verbais ou escritos, bem como todas as demais comunicagées anteriores entre as Partes, com relacdo ao objeto deste Instrumento. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 49 de 49').
source_page('doc_ocs_088_2025',93,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Níveis mínimos de serviços contratual por culpa da serviços de suporte e orientação estabelecidos e previsão de Contratada. técnica e aplicação de ajustes de pagamento e penalidades. penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 93').
source_page('doc_ocs_088_2025',94,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Variação da inflação. Aumento do custo do produto 01. Planejamento orçamentário. e/ou do serviço. Aumento de preços pelo Aumento do custo do produto 01. Pesquisa de Contratos no fornecedor exclusivo. e/ou do serviço. processo de contratação. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. 94').
source_page('doc_ocs_088_2025',95,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação necessário, ou ainda de com valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. 95').
source_page('doc_ocs_088_2025',96,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede em Rodovia SP -101- trecho Campinas – Monte mor, Km 9 – Hortolândia – SP, CEP 13185-900, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78 e filial em Avenida Pasteur, 138/146 – Rio de Janeiro – RJ, CEP 22.296- 900, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0001-56, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 088/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou 96').
source_page('doc_ocs_088_2025',97,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 não deveriam ser de conhecimento de terceiros, bem como grafadas como confidenciais, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 088/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 088/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 088/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, 97').
source_page('doc_ocs_088_2025',98,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 088/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar tempestivamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter 98').
source_page('doc_ocs_088_2025',99,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após 5 (cinco) anos da cessação do vínculo do Contrato OCS nº 088/2025 entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 088/2025. DE ACORDO, RESPONSÁVEL 99').
source_page('doc_ocs_088_2025',100,'Lista de Assinaturas Sistema SMD / Trâmite: 165751').
source_page_extraction_method('doc_ocs_088_2025',27,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',28,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',29,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',30,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',31,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',32,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',33,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',34,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',35,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',36,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',37,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',38,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',39,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',40,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',41,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',42,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',43,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',44,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',45,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',46,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',47,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',48,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',49,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',50,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',51,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',52,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',53,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',54,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',55,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',56,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',57,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',58,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',59,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',60,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',61,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',62,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',63,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',64,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',65,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',66,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',67,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',68,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',69,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',70,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',71,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',72,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',73,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',74,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',75,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',76,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',77,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',78,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',79,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',80,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',81,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',82,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',83,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',84,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',85,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',86,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',87,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',88,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',89,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',90,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',91,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_088_2025',92,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_088_2025','legal_service_agreement').
instance_of('c088_2025_provider','agent').
instance_of('c088_2025_customer','agent').
contract('contrato_ocs_088_2025').
plays_role('c088_2025_provider','hired_service_provider_role','contrato_ocs_088_2025').
plays_role('c088_2025_customer','service_customer_role','contrato_ocs_088_2025').
contract_metadata('contrato_ocs_088_2025','numero_ocs','088/2025').
contract_metadata_source('contrato_ocs_088_2025','numero_ocs','doc_ocs_088_2025',1).
contract_metadata('contrato_ocs_088_2025','numero_sap','4400006353').
contract_metadata_source('contrato_ocs_088_2025','numero_sap','doc_ocs_088_2025',1).
contract_metadata('contrato_ocs_088_2025','contratado','IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
contract_metadata_source('contrato_ocs_088_2025','contratado','doc_ocs_088_2025',1).
contract_metadata('contrato_ocs_088_2025','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_088_2025','contratante','doc_ocs_088_2025',1).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00001','Preambulo','CONTRATO SAP Nº 4400006353').
clause_of('c088_2025_main_00001','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',1,'Preambulo','CONTRATO SAP Nº 4400006353').
contract_source_location('doc_ocs_088_2025',1,pages([1])).
contract_provenance('c088_2025_main_00001','doc_ocs_088_2025',paragraphs([1])).
contract_provenance_page('c088_2025_main_00001','doc_ocs_088_2025',pages([1])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA, NA FORMA ABAIXO:').
clause_of('c088_2025_main_00002','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA, NA FORMA ABAIXO:').
contract_source_location('doc_ocs_088_2025',2,pages([1])).
contract_provenance('c088_2025_main_00002','doc_ocs_088_2025',paragraphs([2])).
contract_provenance_page('c088_2025_main_00002','doc_ocs_088_2025',pages([1])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede em Rodovia SP -101- trecho Campinas – Monte Mor, Km 9 – Hortolândia – SP, CEP 13185-900, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78 e filial em Avenida Pasteur, 138/146 – Rio de Janeiro – RJ, CEP 22.296- 900, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0001-56, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitação nº 014/2025 - BNDES, autorizado em 07/03/2025, por intermédio da IP ATI/DESET nº 004/2025, de 28/02/2025, conforme previsão orçamentária sob as rubricas n° 3101700010, 3101700020 e 3101700021, centro de custos nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c088_2025_main_00003','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede em Rodovia SP -101- trecho Campinas – Monte Mor, Km 9 – Hortolândia – SP, CEP 13185-900, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78 e filial em Avenida Pasteur, 138/146 – Rio de Janeiro – RJ, CEP 22.296- 900, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0001-56, doravante denominada simplesmente CONTRATADA, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento de Inexigibilidade de Licitação nº 014/2025 - BNDES, autorizado em 07/03/2025, por intermédio da IP ATI/DESET nº 004/2025, de 28/02/2025, conforme previsão orçamentária sob as rubricas n° 3101700010, 3101700020 e 3101700021, centro de custos nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_088_2025',3,pages([1])).
contract_provenance('c088_2025_main_00003','doc_ocs_088_2025',paragraphs([3])).
contract_provenance_page('c088_2025_main_00003','doc_ocs_088_2025',pages([1])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de manutenção de hardware para os Mainframes principal e de contingência, bem como a cessão de uso de licença do software z/OS e seus componentes, cessão de uso de licença do software COBOL, cessão de uso de licença do software DITTO, suporte técnico do software IBM Workload Scheduler Server, além do serviço de telessuporte aos softwares contratados, conforme especificações constantes do Projeto Básico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
clause_of('c088_2025_main_00004','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de manutenção de hardware para os Mainframes principal e de contingência, bem como a cessão de uso de licença do software z/OS e seus componentes, cessão de uso de licença do software COBOL, cessão de uso de licença do software DITTO, suporte técnico do software IBM Workload Scheduler Server, além do serviço de telessuporte aos softwares contratados, conforme especificações constantes do Projeto Básico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_088_2025',4,pages([2])).
contract_provenance('c088_2025_main_00004','doc_ocs_088_2025',paragraphs([4])).
contract_provenance_page('c088_2025_main_00004','doc_ocs_088_2025',pages([2])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de até 12 meses, a contar de 16/03/2025 ou da data de sua assinatura, o que ocorrer por último, observando-se os seguintes prazos de execução: a) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de manutenção do hardware referente ao mainframe principal; b) Até 3 (três) meses, a partir da vigência do Contrato, para o serviço de manutenção de hardware referente ao mainframe de contingência; c) Até 12 (doze) meses, a partir da vigência do Contrato, para a cessão de uso de licença dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU; d) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de suporte técnico para o software IBM Workload Scheduler (IWS); e e) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de telessuporte para os softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e seus componentes.').
clause_of('c088_2025_main_00005','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de até 12 meses, a contar de 16/03/2025 ou da data de sua assinatura, o que ocorrer por último, observando-se os seguintes prazos de execução: a) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de manutenção do hardware referente ao mainframe principal; b) Até 3 (três) meses, a partir da vigência do Contrato, para o serviço de manutenção de hardware referente ao mainframe de contingência; c) Até 12 (doze) meses, a partir da vigência do Contrato, para a cessão de uso de licença dos softwares z/OS, COBOL, DITTO e seus componentes para capacidade de 145 MSU; d) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de suporte técnico para o software IBM Workload Scheduler (IWS); e e) Até 12 (doze) meses, a partir da vigência do Contrato, para o serviço de telessuporte para os softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e seus componentes.').
contract_source_location('doc_ocs_088_2025',5,pages([2])).
contract_provenance('c088_2025_main_00005','doc_ocs_088_2025',paragraphs([5])).
contract_provenance_page('c088_2025_main_00005','doc_ocs_088_2025',pages([2])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00006','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Projeto Básico (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c088_2025_main_00006','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',6,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Projeto Básico (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_088_2025',6,pages([2])).
contract_provenance('c088_2025_main_00006','doc_ocs_088_2025',paragraphs([6])).
contract_provenance_page('c088_2025_main_00006','doc_ocs_088_2025',pages([2])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00007','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Projeto Básico) deste Contrato.').
clause_of('c088_2025_main_00007','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',7,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Projeto Básico) deste Contrato.').
contract_source_location('doc_ocs_088_2025',7,pages([3])).
contract_provenance('c088_2025_main_00007','doc_ocs_088_2025',paragraphs([7])).
contract_provenance_page('c088_2025_main_00007','doc_ocs_088_2025',pages([3])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Projeto Básico) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c088_2025_main_00008','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Projeto Básico) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_088_2025',8,pages([3])).
contract_provenance('c088_2025_main_00008','doc_ocs_088_2025',paragraphs([8])).
contract_provenance_page('c088_2025_main_00008','doc_ocs_088_2025',pages([3])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00009','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com o apoio dos membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Projeto Básico) deste Contrato.').
clause_of('c088_2025_main_00009','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',9,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do contrato, com o apoio dos membros da Equipe Técnica, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Projeto Básico) deste Contrato.').
contract_source_location('doc_ocs_088_2025',9,pages([3])).
contract_provenance('c088_2025_main_00009','doc_ocs_088_2025',paragraphs([9])).
contract_provenance_page('c088_2025_main_00009','doc_ocs_088_2025',pages([3])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00010','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 7.462.684,53 (sete milhões, quatrocentos e sessenta e dois mil, seiscentos e oitenta e quatro reais e cinquenta e três centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c088_2025_main_00010','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',10,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 7.462.684,53 (sete milhões, quatrocentos e sessenta e dois mil, seiscentos e oitenta e quatro reais e cinquenta e três centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_088_2025',10,pages([3])).
contract_provenance('c088_2025_main_00010','doc_ocs_088_2025',paragraphs([10])).
contract_provenance_page('c088_2025_main_00010','doc_ocs_088_2025',pages([3])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00011','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c088_2025_main_00011','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',11,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_088_2025',11,pages([3])).
contract_provenance('c088_2025_main_00011','doc_ocs_088_2025',paragraphs([11])).
contract_provenance_page('c088_2025_main_00011','doc_ocs_088_2025',pages([3])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00012','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c088_2025_main_00012','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',12,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_088_2025',12,pages([3])).
contract_provenance('c088_2025_main_00012','doc_ocs_088_2025',paragraphs([12])).
contract_provenance_page('c088_2025_main_00012','doc_ocs_088_2025',pages([3])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00013','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c088_2025_main_00013','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',13,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_088_2025',13,pages([3])).
contract_provenance('c088_2025_main_00013','doc_ocs_088_2025',paragraphs([13])).
contract_provenance_page('c088_2025_main_00013','doc_ocs_088_2025',pages([3])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00014','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c088_2025_main_00014','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',14,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_088_2025',14,pages([4])).
contract_provenance('c088_2025_main_00014','doc_ocs_088_2025',paragraphs([14])).
contract_provenance_page('c088_2025_main_00014','doc_ocs_088_2025',pages([4])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00015','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Projeto Básico) deste Instrumento.').
clause_of('c088_2025_main_00015','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',15,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Projeto Básico) deste Instrumento.').
contract_source_location('doc_ocs_088_2025',15,pages([4])).
contract_provenance('c088_2025_main_00015','doc_ocs_088_2025',paragraphs([15])).
contract_provenance_page('c088_2025_main_00015','doc_ocs_088_2025',pages([4])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00016','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c088_2025_main_00016','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',16,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_088_2025',16,pages([4])).
contract_provenance('c088_2025_main_00016','doc_ocs_088_2025',paragraphs([16])).
contract_provenance_page('c088_2025_main_00016','doc_ocs_088_2025',pages([4])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00017','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c088_2025_main_00017','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',17,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_088_2025',17,pages([4])).
contract_provenance('c088_2025_main_00017','doc_ocs_088_2025',paragraphs([17])).
contract_provenance_page('c088_2025_main_00017','doc_ocs_088_2025',pages([4])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00018','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c088_2025_main_00018','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',18,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_088_2025',18,pages([4])).
contract_provenance('c088_2025_main_00018','doc_ocs_088_2025',paragraphs([18])).
contract_provenance_page('c088_2025_main_00018','doc_ocs_088_2025',pages([4])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c088_2025_main_00019','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',19,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_088_2025',19,pages([5])).
contract_provenance('c088_2025_main_00019','doc_ocs_088_2025',paragraphs([19])).
contract_provenance_page('c088_2025_main_00019','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c088_2025_main_00020','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_088_2025',20,pages([5])).
contract_provenance('c088_2025_main_00020','doc_ocs_088_2025',paragraphs([20])).
contract_provenance_page('c088_2025_main_00020','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c088_2025_main_00021','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',21,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_088_2025',21,pages([5])).
contract_provenance('c088_2025_main_00021','doc_ocs_088_2025',paragraphs([21])).
contract_provenance_page('c088_2025_main_00021','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c088_2025_main_00022','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',22,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_088_2025',22,pages([5])).
contract_provenance('c088_2025_main_00022','doc_ocs_088_2025',paragraphs([22])).
contract_provenance_page('c088_2025_main_00022','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c088_2025_main_00023','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',23,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_088_2025',23,pages([5])).
contract_provenance('c088_2025_main_00023','doc_ocs_088_2025',paragraphs([23])).
contract_provenance_page('c088_2025_main_00023','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c088_2025_main_00024','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',24,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_088_2025',24,pages([5])).
contract_provenance('c088_2025_main_00024','doc_ocs_088_2025',paragraphs([24])).
contract_provenance_page('c088_2025_main_00024','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c088_2025_main_00025','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',25,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_088_2025',25,pages([5])).
contract_provenance('c088_2025_main_00025','doc_ocs_088_2025',paragraphs([25])).
contract_provenance_page('c088_2025_main_00025','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c088_2025_main_00026','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',26,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_088_2025',26,pages([5])).
contract_provenance('c088_2025_main_00026','doc_ocs_088_2025',paragraphs([26])).
contract_provenance_page('c088_2025_main_00026','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c088_2025_main_00027','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',27,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_088_2025',27,pages([5])).
contract_provenance('c088_2025_main_00027','doc_ocs_088_2025',paragraphs([27])).
contract_provenance_page('c088_2025_main_00027','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c088_2025_main_00028','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',28,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_088_2025',28,pages([5])).
contract_provenance('c088_2025_main_00028','doc_ocs_088_2025',paragraphs([28])).
contract_provenance_page('c088_2025_main_00028','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c088_2025_main_00029','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',29,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_088_2025',29,pages([5])).
contract_provenance('c088_2025_main_00029','doc_ocs_088_2025',paragraphs([29])).
contract_provenance_page('c088_2025_main_00029','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c088_2025_main_00030','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',30,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_088_2025',30,pages([5])).
contract_provenance('c088_2025_main_00030','doc_ocs_088_2025',paragraphs([30])).
contract_provenance_page('c088_2025_main_00030','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c088_2025_main_00031','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',31,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_088_2025',31,pages([5])).
contract_provenance('c088_2025_main_00031','doc_ocs_088_2025',paragraphs([31])).
contract_provenance_page('c088_2025_main_00031','doc_ocs_088_2025',pages([5])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c088_2025_main_00032','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',32,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_088_2025',32,pages([6])).
contract_provenance('c088_2025_main_00032','doc_ocs_088_2025',paragraphs([32])).
contract_provenance_page('c088_2025_main_00032','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c088_2025_main_00033','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',33,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_088_2025',33,pages([6])).
contract_provenance('c088_2025_main_00033','doc_ocs_088_2025',paragraphs([33])).
contract_provenance_page('c088_2025_main_00033','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c088_2025_main_00034','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',34,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_088_2025',34,pages([6])).
contract_provenance('c088_2025_main_00034','doc_ocs_088_2025',paragraphs([34])).
contract_provenance_page('c088_2025_main_00034','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c088_2025_main_00035','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',35,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_088_2025',35,pages([6])).
contract_provenance('c088_2025_main_00035','doc_ocs_088_2025',paragraphs([35])).
contract_provenance_page('c088_2025_main_00035','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c088_2025_main_00036','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_088_2025',36,pages([6])).
contract_provenance('c088_2025_main_00036','doc_ocs_088_2025',paragraphs([36])).
contract_provenance_page('c088_2025_main_00036','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c088_2025_main_00037','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',37,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_088_2025',37,pages([6])).
contract_provenance('c088_2025_main_00037','doc_ocs_088_2025',paragraphs([37])).
contract_provenance_page('c088_2025_main_00037','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c088_2025_main_00038','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',38,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_088_2025',38,pages([6])).
contract_provenance('c088_2025_main_00038','doc_ocs_088_2025',paragraphs([38])).
contract_provenance_page('c088_2025_main_00038','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c088_2025_main_00039','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',39,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_088_2025',39,pages([6])).
contract_provenance('c088_2025_main_00039','doc_ocs_088_2025',paragraphs([39])).
contract_provenance_page('c088_2025_main_00039','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c088_2025_main_00040','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_088_2025',40,pages([6])).
contract_provenance('c088_2025_main_00040','doc_ocs_088_2025',paragraphs([40])).
contract_provenance_page('c088_2025_main_00040','doc_ocs_088_2025',pages([6])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c088_2025_main_00041','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',41,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_088_2025',41,pages([7])).
contract_provenance('c088_2025_main_00041','doc_ocs_088_2025',paragraphs([41])).
contract_provenance_page('c088_2025_main_00041','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c088_2025_main_00042','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',42,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_088_2025',42,pages([7])).
contract_provenance('c088_2025_main_00042','doc_ocs_088_2025',paragraphs([42])).
contract_provenance_page('c088_2025_main_00042','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c088_2025_main_00043','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',43,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_088_2025',43,pages([7])).
contract_provenance('c088_2025_main_00043','doc_ocs_088_2025',paragraphs([43])).
contract_provenance_page('c088_2025_main_00043','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c088_2025_main_00044','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',44,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_088_2025',44,pages([7])).
contract_provenance('c088_2025_main_00044','doc_ocs_088_2025',paragraphs([44])).
contract_provenance_page('c088_2025_main_00044','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c088_2025_main_00045','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',45,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_088_2025',45,pages([7])).
contract_provenance('c088_2025_main_00045','doc_ocs_088_2025',paragraphs([45])).
contract_provenance_page('c088_2025_main_00045','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c088_2025_main_00046','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',46,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_088_2025',46,pages([7])).
contract_provenance('c088_2025_main_00046','doc_ocs_088_2025',paragraphs([46])).
contract_provenance_page('c088_2025_main_00046','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c088_2025_main_00047','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',47,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_088_2025',47,pages([7])).
contract_provenance('c088_2025_main_00047','doc_ocs_088_2025',paragraphs([47])).
contract_provenance_page('c088_2025_main_00047','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00048','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c088_2025_main_00048','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',48,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_088_2025',48,pages([7])).
contract_provenance('c088_2025_main_00048','doc_ocs_088_2025',paragraphs([48])).
contract_provenance_page('c088_2025_main_00048','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00049','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/03/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI (Índice de Custo de Tecnologia da Informação), sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c088_2025_main_00049','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',49,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/03/2025, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do ICTI (Índice de Custo de Tecnologia da Informação), sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_088_2025',49,pages([7])).
contract_provenance('c088_2025_main_00049','doc_ocs_088_2025',paragraphs([49])).
contract_provenance_page('c088_2025_main_00049','doc_ocs_088_2025',pages([7])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00050','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c088_2025_main_00050','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',50,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_088_2025',50,pages([8])).
contract_provenance('c088_2025_main_00050','doc_ocs_088_2025',paragraphs([50])).
contract_provenance_page('c088_2025_main_00050','doc_ocs_088_2025',pages([8])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c088_2025_main_00051','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_088_2025',51,pages([8])).
contract_provenance('c088_2025_main_00051','doc_ocs_088_2025',paragraphs([51])).
contract_provenance_page('c088_2025_main_00051','doc_ocs_088_2025',pages([8])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c088_2025_main_00052','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_088_2025',52,pages([8])).
contract_provenance('c088_2025_main_00052','doc_ocs_088_2025',paragraphs([52])).
contract_provenance_page('c088_2025_main_00052','doc_ocs_088_2025',pages([8])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c088_2025_main_00053','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_088_2025',53,pages([8])).
contract_provenance('c088_2025_main_00053','doc_ocs_088_2025',paragraphs([53])).
contract_provenance_page('c088_2025_main_00053','doc_ocs_088_2025',pages([8])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c088_2025_main_00054','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_088_2025',54,pages([8])).
contract_provenance('c088_2025_main_00054','doc_ocs_088_2025',paragraphs([54])).
contract_provenance_page('c088_2025_main_00054','doc_ocs_088_2025',pages([8])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c088_2025_main_00055','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_088_2025',55,pages([8])).
contract_provenance('c088_2025_main_00055','doc_ocs_088_2025',paragraphs([55])).
contract_provenance_page('c088_2025_main_00055','doc_ocs_088_2025',pages([8])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c088_2025_main_00056','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_088_2025',56,pages([8])).
contract_provenance('c088_2025_main_00056','doc_ocs_088_2025',paragraphs([56])).
contract_provenance_page('c088_2025_main_00056','doc_ocs_088_2025',pages([8])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c088_2025_main_00057','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_088_2025',57,pages([9])).
contract_provenance('c088_2025_main_00057','doc_ocs_088_2025',paragraphs([57])).
contract_provenance_page('c088_2025_main_00057','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c088_2025_main_00058','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_088_2025',58,pages([9])).
contract_provenance('c088_2025_main_00058','doc_ocs_088_2025',paragraphs([58])).
contract_provenance_page('c088_2025_main_00058','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c088_2025_main_00059','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_088_2025',59,pages([9])).
contract_provenance('c088_2025_main_00059','doc_ocs_088_2025',paragraphs([59])).
contract_provenance_page('c088_2025_main_00059','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00060','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c088_2025_main_00060','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',60,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_088_2025',60,pages([9])).
contract_provenance('c088_2025_main_00060','doc_ocs_088_2025',paragraphs([60])).
contract_provenance_page('c088_2025_main_00060','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00061','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c088_2025_main_00061','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',61,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_088_2025',61,pages([9])).
contract_provenance('c088_2025_main_00061','doc_ocs_088_2025',paragraphs([61])).
contract_provenance_page('c088_2025_main_00061','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00062','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c088_2025_main_00062','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',62,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_088_2025',62,pages([9])).
contract_provenance('c088_2025_main_00062','doc_ocs_088_2025',paragraphs([62])).
contract_provenance_page('c088_2025_main_00062','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00063','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 373.134,23 (trezentos e setenta e três mil, cento e trinta e quatro reais e vinte e três centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c088_2025_main_00063','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',63,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 373.134,23 (trezentos e setenta e três mil, cento e trinta e quatro reais e vinte e três centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_088_2025',63,pages([9])).
contract_provenance('c088_2025_main_00063','doc_ocs_088_2025',paragraphs([63])).
contract_provenance_page('c088_2025_main_00063','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00064','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c088_2025_main_00064','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',64,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_088_2025',64,pages([9])).
contract_provenance('c088_2025_main_00064','doc_ocs_088_2025',paragraphs([64])).
contract_provenance_page('c088_2025_main_00064','doc_ocs_088_2025',pages([9])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00065','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c088_2025_main_00065','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',65,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_088_2025',65,pages([10])).
contract_provenance('c088_2025_main_00065','doc_ocs_088_2025',paragraphs([65])).
contract_provenance_page('c088_2025_main_00065','doc_ocs_088_2025',pages([10])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00066','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c088_2025_main_00066','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',66,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_088_2025',66,pages([10])).
contract_provenance('c088_2025_main_00066','doc_ocs_088_2025',paragraphs([66])).
contract_provenance_page('c088_2025_main_00066','doc_ocs_088_2025',pages([10])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00067','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c088_2025_main_00067','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',67,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_088_2025',67,pages([10])).
contract_provenance('c088_2025_main_00067','doc_ocs_088_2025',paragraphs([67])).
contract_provenance_page('c088_2025_main_00067','doc_ocs_088_2025',pages([10])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00068','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c088_2025_main_00068','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',68,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_088_2025',68,pages([10])).
contract_provenance('c088_2025_main_00068','doc_ocs_088_2025',paragraphs([68])).
contract_provenance_page('c088_2025_main_00068','doc_ocs_088_2025',pages([10])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c088_2025_main_00069','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',69,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_088_2025',69,pages([11])).
contract_provenance('c088_2025_main_00069','doc_ocs_088_2025',paragraphs([69])).
contract_provenance_page('c088_2025_main_00069','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c088_2025_main_00070','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_088_2025',70,pages([11])).
contract_provenance('c088_2025_main_00070','doc_ocs_088_2025',paragraphs([70])).
contract_provenance_page('c088_2025_main_00070','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c088_2025_main_00071','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_088_2025',71,pages([11])).
contract_provenance('c088_2025_main_00071','doc_ocs_088_2025',paragraphs([71])).
contract_provenance_page('c088_2025_main_00071','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c088_2025_main_00072','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_088_2025',72,pages([11])).
contract_provenance('c088_2025_main_00072','doc_ocs_088_2025',paragraphs([72])).
contract_provenance_page('c088_2025_main_00072','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c088_2025_main_00073','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_088_2025',73,pages([11])).
contract_provenance('c088_2025_main_00073','doc_ocs_088_2025',paragraphs([73])).
contract_provenance_page('c088_2025_main_00073','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c088_2025_main_00074','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_088_2025',74,pages([11])).
contract_provenance('c088_2025_main_00074','doc_ocs_088_2025',paragraphs([74])).
contract_provenance_page('c088_2025_main_00074','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c088_2025_main_00075','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_088_2025',75,pages([11])).
contract_provenance('c088_2025_main_00075','doc_ocs_088_2025',paragraphs([75])).
contract_provenance_page('c088_2025_main_00075','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c088_2025_main_00076','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_088_2025',76,pages([11])).
contract_provenance('c088_2025_main_00076','doc_ocs_088_2025',paragraphs([76])).
contract_provenance_page('c088_2025_main_00076','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c088_2025_main_00077','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_088_2025',77,pages([11])).
contract_provenance('c088_2025_main_00077','doc_ocs_088_2025',paragraphs([77])).
contract_provenance_page('c088_2025_main_00077','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c088_2025_main_00078','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_088_2025',78,pages([11])).
contract_provenance('c088_2025_main_00078','doc_ocs_088_2025',paragraphs([78])).
contract_provenance_page('c088_2025_main_00078','doc_ocs_088_2025',pages([11])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c088_2025_main_00079','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_088_2025',79,pages([12])).
contract_provenance('c088_2025_main_00079','doc_ocs_088_2025',paragraphs([79])).
contract_provenance_page('c088_2025_main_00079','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00080','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c088_2025_main_00080','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',80,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_088_2025',80,pages([12])).
contract_provenance('c088_2025_main_00080','doc_ocs_088_2025',paragraphs([80])).
contract_provenance_page('c088_2025_main_00080','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00081','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c088_2025_main_00081','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',81,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_088_2025',81,pages([12])).
contract_provenance('c088_2025_main_00081','doc_ocs_088_2025',paragraphs([81])).
contract_provenance_page('c088_2025_main_00081','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00082','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c088_2025_main_00082','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',82,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_088_2025',82,pages([12])).
contract_provenance('c088_2025_main_00082','doc_ocs_088_2025',paragraphs([82])).
contract_provenance_page('c088_2025_main_00082','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00083','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c088_2025_main_00083','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',83,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_088_2025',83,pages([12])).
contract_provenance('c088_2025_main_00083','doc_ocs_088_2025',paragraphs([83])).
contract_provenance_page('c088_2025_main_00083','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c088_2025_main_00084','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',84,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_088_2025',84,pages([12])).
contract_provenance('c088_2025_main_00084','doc_ocs_088_2025',paragraphs([84])).
contract_provenance_page('c088_2025_main_00084','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c088_2025_main_00085','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_088_2025',85,pages([12])).
contract_provenance('c088_2025_main_00085','doc_ocs_088_2025',paragraphs([85])).
contract_provenance_page('c088_2025_main_00085','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c088_2025_main_00086','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_088_2025',86,pages([12])).
contract_provenance('c088_2025_main_00086','doc_ocs_088_2025',paragraphs([86])).
contract_provenance_page('c088_2025_main_00086','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c088_2025_main_00087','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_088_2025',87,pages([12])).
contract_provenance('c088_2025_main_00087','doc_ocs_088_2025',paragraphs([87])).
contract_provenance_page('c088_2025_main_00087','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c088_2025_main_00088','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_088_2025',88,pages([12])).
contract_provenance('c088_2025_main_00088','doc_ocs_088_2025',paragraphs([88])).
contract_provenance_page('c088_2025_main_00088','doc_ocs_088_2025',pages([12])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c088_2025_main_00089','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_088_2025',89,pages([13])).
contract_provenance('c088_2025_main_00089','doc_ocs_088_2025',paragraphs([89])).
contract_provenance_page('c088_2025_main_00089','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c088_2025_main_00090','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_088_2025',90,pages([13])).
contract_provenance('c088_2025_main_00090','doc_ocs_088_2025',paragraphs([90])).
contract_provenance_page('c088_2025_main_00090','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
clause_of('c088_2025_main_00091','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato;').
contract_source_location('doc_ocs_088_2025',91,pages([13])).
contract_provenance('c088_2025_main_00091','doc_ocs_088_2025',paragraphs([91])).
contract_provenance_page('c088_2025_main_00091','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a assinatura do contrato, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c088_2025_main_00092','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a assinatura do contrato, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_088_2025',92,pages([13])).
contract_provenance('c088_2025_main_00092','doc_ocs_088_2025',paragraphs([92])).
contract_provenance_page('c088_2025_main_00092','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Informar ao BNDES sobre a publicação de novas datas de descontinuação de serviços relacionados aos equipamentos e softwares componentes do objeto contratado e de suas atualizações pela fabricante, com no mínimo de seis meses de antecedência;').
clause_of('c088_2025_main_00093','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. Informar ao BNDES sobre a publicação de novas datas de descontinuação de serviços relacionados aos equipamentos e softwares componentes do objeto contratado e de suas atualizações pela fabricante, com no mínimo de seis meses de antecedência;').
contract_source_location('doc_ocs_088_2025',93,pages([13])).
contract_provenance('c088_2025_main_00093','doc_ocs_088_2025',paragraphs([93])).
contract_provenance_page('c088_2025_main_00093','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. No início da prestação dos serviços, a Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da Contratada que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
clause_of('c088_2025_main_00094','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. No início da prestação dos serviços, a Contratada deverá designar um profissional responsável pelo acompanhamento das solicitações abertas pelo BNDES. Caberá a este profissional supervisionar os técnicos da Contratada que forem responsáveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuará como o preposto perante o BNDES para assuntos relativos à execução dos serviços contratados. A comunicação do BNDES com esse profissional será realizada obrigatoriamente em português do Brasil.').
contract_source_location('doc_ocs_088_2025',94,pages([13])).
contract_provenance('c088_2025_main_00094','doc_ocs_088_2025',paragraphs([94])).
contract_provenance_page('c088_2025_main_00094','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00095','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c088_2025_main_00095','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',95,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_088_2025',95,pages([13])).
contract_provenance('c088_2025_main_00095','doc_ocs_088_2025',paragraphs([95])).
contract_provenance_page('c088_2025_main_00095','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00096','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c088_2025_main_00096','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',96,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_088_2025',96,pages([13])).
contract_provenance('c088_2025_main_00096','doc_ocs_088_2025',paragraphs([96])).
contract_provenance_page('c088_2025_main_00096','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00097','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em').
clause_of('c088_2025_main_00097','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',97,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em').
contract_source_location('doc_ocs_088_2025',97,pages([13])).
contract_provenance('c088_2025_main_00097','doc_ocs_088_2025',paragraphs([97])).
contract_provenance_page('c088_2025_main_00097','doc_ocs_088_2025',pages([13])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00098','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c088_2025_main_00098','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',98,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_088_2025',98,pages([14])).
contract_provenance('c088_2025_main_00098','doc_ocs_088_2025',paragraphs([98])).
contract_provenance_page('c088_2025_main_00098','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00099','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c088_2025_main_00099','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',99,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_088_2025',99,pages([14])).
contract_provenance('c088_2025_main_00099','doc_ocs_088_2025',paragraphs([99])).
contract_provenance_page('c088_2025_main_00099','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00100','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c088_2025_main_00100','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',100,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_088_2025',100,pages([14])).
contract_provenance('c088_2025_main_00100','doc_ocs_088_2025',paragraphs([100])).
contract_provenance_page('c088_2025_main_00100','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00101','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c088_2025_main_00101','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',101,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_088_2025',101,pages([14])).
contract_provenance('c088_2025_main_00101','doc_ocs_088_2025',paragraphs([101])).
contract_provenance_page('c088_2025_main_00101','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00102','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c088_2025_main_00102','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',102,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_088_2025',102,pages([14])).
contract_provenance('c088_2025_main_00102','doc_ocs_088_2025',paragraphs([102])).
contract_provenance_page('c088_2025_main_00102','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c088_2025_main_00103','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',103,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_088_2025',103,pages([14])).
contract_provenance('c088_2025_main_00103','doc_ocs_088_2025',paragraphs([103])).
contract_provenance_page('c088_2025_main_00103','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c088_2025_main_00104','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',104,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_088_2025',104,pages([14])).
contract_provenance('c088_2025_main_00104','doc_ocs_088_2025',paragraphs([104])).
contract_provenance_page('c088_2025_main_00104','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c088_2025_main_00105','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_088_2025',105,pages([14])).
contract_provenance('c088_2025_main_00105','doc_ocs_088_2025',paragraphs([105])).
contract_provenance_page('c088_2025_main_00105','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos').
clause_of('c088_2025_main_00106','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos').
contract_source_location('doc_ocs_088_2025',106,pages([14])).
contract_provenance('c088_2025_main_00106','doc_ocs_088_2025',paragraphs([106])).
contract_provenance_page('c088_2025_main_00106','doc_ocs_088_2025',pages([14])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c088_2025_main_00107','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_088_2025',107,pages([15])).
contract_provenance('c088_2025_main_00107','doc_ocs_088_2025',paragraphs([107])).
contract_provenance_page('c088_2025_main_00107','doc_ocs_088_2025',pages([15])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c088_2025_main_00108','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_088_2025',108,pages([15])).
contract_provenance('c088_2025_main_00108','doc_ocs_088_2025',paragraphs([108])).
contract_provenance_page('c088_2025_main_00108','doc_ocs_088_2025',pages([15])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c088_2025_main_00109','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_088_2025',109,pages([15])).
contract_provenance('c088_2025_main_00109','doc_ocs_088_2025',paragraphs([109])).
contract_provenance_page('c088_2025_main_00109','doc_ocs_088_2025',pages([15])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00110','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c088_2025_main_00110','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',110,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_088_2025',110,pages([15])).
contract_provenance('c088_2025_main_00110','doc_ocs_088_2025',paragraphs([110])).
contract_provenance_page('c088_2025_main_00110','doc_ocs_088_2025',pages([15])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00111','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c088_2025_main_00111','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',111,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_088_2025',111,pages([15])).
contract_provenance('c088_2025_main_00111','doc_ocs_088_2025',paragraphs([111])).
contract_provenance_page('c088_2025_main_00111','doc_ocs_088_2025',pages([15])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00112','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c088_2025_main_00112','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',112,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_088_2025',112,pages([15])).
contract_provenance('c088_2025_main_00112','doc_ocs_088_2025',paragraphs([112])).
contract_provenance_page('c088_2025_main_00112','doc_ocs_088_2025',pages([15])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00113','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c088_2025_main_00113','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',113,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_088_2025',113,pages([15])).
contract_provenance('c088_2025_main_00113','doc_ocs_088_2025',paragraphs([113])).
contract_provenance_page('c088_2025_main_00113','doc_ocs_088_2025',pages([15])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00114','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c088_2025_main_00114','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',114,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_088_2025',114,pages([16])).
contract_provenance('c088_2025_main_00114','doc_ocs_088_2025',paragraphs([114])).
contract_provenance_page('c088_2025_main_00114','doc_ocs_088_2025',pages([16])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00115','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c088_2025_main_00115','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',115,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_088_2025',115,pages([16])).
contract_provenance('c088_2025_main_00115','doc_ocs_088_2025',paragraphs([115])).
contract_provenance_page('c088_2025_main_00115','doc_ocs_088_2025',pages([16])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00116','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c088_2025_main_00116','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',116,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_088_2025',116,pages([16])).
contract_provenance('c088_2025_main_00116','doc_ocs_088_2025',paragraphs([116])).
contract_provenance_page('c088_2025_main_00116','doc_ocs_088_2025',pages([16])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00117','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros').
clause_of('c088_2025_main_00117','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',117,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros').
contract_source_location('doc_ocs_088_2025',117,pages([16])).
contract_provenance('c088_2025_main_00117','doc_ocs_088_2025',paragraphs([117])).
contract_provenance_page('c088_2025_main_00117','doc_ocs_088_2025',pages([16])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00118','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; V.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VI.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; VIII.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; IX.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; X.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XI.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as').
clause_of('c088_2025_main_00118','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',118,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; V.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VI.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação; VII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados; VIII.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; IX.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais; X.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas; XI.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais; XII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as').
contract_source_location('doc_ocs_088_2025',118,pages([17])).
contract_provenance('c088_2025_main_00118','doc_ocs_088_2025',paragraphs([118])).
contract_provenance_page('c088_2025_main_00118','doc_ocs_088_2025',pages([17])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00119','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIII.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c088_2025_main_00119','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',119,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada; XIII.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_088_2025',119,pages([18])).
contract_provenance('c088_2025_main_00119','doc_ocs_088_2025',paragraphs([119])).
contract_provenance_page('c088_2025_main_00119','doc_ocs_088_2025',pages([18])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00120','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro Na contratação proposta, em relação à proteção e acesso de dados pessoais, a Contratada não exercerá papel de Controlador, ou seja, de "pessoa natural ou jurídica, de direito público ou privado, a quem competem as decisões referentes ao tratamento de dados pessoais", mas exercerá apenas papel de Operador, ou seja, de "pessoa natural ou jurídica, de direito público ou privado, que realiza o tratamento de dados pessoais em nome do controlador, exercendo atividade de tratamento no âmbito de contrato ou instrumento congênere. O papel de Controlador no Contrato será exercido pelo BNDES.').
clause_of('c088_2025_main_00120','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',120,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro Na contratação proposta, em relação à proteção e acesso de dados pessoais, a Contratada não exercerá papel de Controlador, ou seja, de "pessoa natural ou jurídica, de direito público ou privado, a quem competem as decisões referentes ao tratamento de dados pessoais", mas exercerá apenas papel de Operador, ou seja, de "pessoa natural ou jurídica, de direito público ou privado, que realiza o tratamento de dados pessoais em nome do controlador, exercendo atividade de tratamento no âmbito de contrato ou instrumento congênere. O papel de Controlador no Contrato será exercido pelo BNDES.').
contract_source_location('doc_ocs_088_2025',120,pages([18])).
contract_provenance('c088_2025_main_00120','doc_ocs_088_2025',paragraphs([120])).
contract_provenance_page('c088_2025_main_00120','doc_ocs_088_2025',pages([18])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00121','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c088_2025_main_00121','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',121,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_088_2025',121,pages([18])).
contract_provenance('c088_2025_main_00121','doc_ocs_088_2025',paragraphs([121])).
contract_provenance_page('c088_2025_main_00121','doc_ocs_088_2025',pages([18])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00122','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c088_2025_main_00122','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',122,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_088_2025',122,pages([18])).
contract_provenance('c088_2025_main_00122','doc_ocs_088_2025',paragraphs([122])).
contract_provenance_page('c088_2025_main_00122','doc_ocs_088_2025',pages([18])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00123','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO,').
clause_of('c088_2025_main_00123','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',123,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO,').
contract_source_location('doc_ocs_088_2025',123,pages([18])).
contract_provenance('c088_2025_main_00123','doc_ocs_088_2025',paragraphs([123])).
contract_provenance_page('c088_2025_main_00123','doc_ocs_088_2025',pages([18])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00124','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c088_2025_main_00124','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',124,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_088_2025',124,pages([19])).
contract_provenance('c088_2025_main_00124','doc_ocs_088_2025',paragraphs([124])).
contract_provenance_page('c088_2025_main_00124','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00125','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c088_2025_main_00125','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',125,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_088_2025',125,pages([19])).
contract_provenance('c088_2025_main_00125','doc_ocs_088_2025',paragraphs([125])).
contract_provenance_page('c088_2025_main_00125','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c088_2025_main_00126','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',126,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_088_2025',126,pages([19])).
contract_provenance('c088_2025_main_00126','doc_ocs_088_2025',paragraphs([126])).
contract_provenance_page('c088_2025_main_00126','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00127','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c088_2025_main_00127','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',127,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_088_2025',127,pages([19])).
contract_provenance('c088_2025_main_00127','doc_ocs_088_2025',paragraphs([127])).
contract_provenance_page('c088_2025_main_00127','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00128','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c088_2025_main_00128','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',128,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_088_2025',128,pages([19])).
contract_provenance('c088_2025_main_00128','doc_ocs_088_2025',paragraphs([128])).
contract_provenance_page('c088_2025_main_00128','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00129','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de o Coordenador da (ATI/DESET/GPRO), a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c088_2025_main_00129','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',129,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de o Coordenador da (ATI/DESET/GPRO), a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_088_2025',129,pages([19])).
contract_provenance('c088_2025_main_00129','doc_ocs_088_2025',paragraphs([129])).
contract_provenance_page('c088_2025_main_00129','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00130','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt;').
clause_of('c088_2025_main_00130','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',130,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, Daniel da Cunha Schmidt;').
contract_source_location('doc_ocs_088_2025',130,pages([19])).
contract_provenance('c088_2025_main_00130','doc_ocs_088_2025',paragraphs([130])).
contract_provenance_page('c088_2025_main_00130','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00131','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c088_2025_main_00131','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',131,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_088_2025',131,pages([19])).
contract_provenance('c088_2025_main_00131','doc_ocs_088_2025',paragraphs([131])).
contract_provenance_page('c088_2025_main_00131','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00132','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c088_2025_main_00132','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',132,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_088_2025',132,pages([19])).
contract_provenance('c088_2025_main_00132','doc_ocs_088_2025',paragraphs([132])).
contract_provenance_page('c088_2025_main_00132','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00133','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c088_2025_main_00133','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',133,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_088_2025',133,pages([20])).
contract_provenance('c088_2025_main_00133','doc_ocs_088_2025',paragraphs([133])).
contract_provenance_page('c088_2025_main_00133','doc_ocs_088_2025',pages([20])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00134','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c088_2025_main_00134','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',134,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_088_2025',134,pages([20])).
contract_provenance('c088_2025_main_00134','doc_ocs_088_2025',paragraphs([134])).
contract_provenance_page('c088_2025_main_00134','doc_ocs_088_2025',pages([20])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00135','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato;').
clause_of('c088_2025_main_00135','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',135,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato;').
contract_source_location('doc_ocs_088_2025',135,pages([20])).
contract_provenance('c088_2025_main_00135','doc_ocs_088_2025',paragraphs([135])).
contract_provenance_page('c088_2025_main_00135','doc_ocs_088_2025',pages([20])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00136','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c088_2025_main_00136','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',136,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_088_2025',136,pages([20])).
contract_provenance('c088_2025_main_00136','doc_ocs_088_2025',paragraphs([136])).
contract_provenance_page('c088_2025_main_00136','doc_ocs_088_2025',pages([20])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00137','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','X. O BNDES deve enviar à CONTRATADA, no início de cada mês, o relatório de sub- capacidade do Mainframe em uso como principal.').
clause_of('c088_2025_main_00137','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',137,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','X. O BNDES deve enviar à CONTRATADA, no início de cada mês, o relatório de sub- capacidade do Mainframe em uso como principal.').
contract_source_location('doc_ocs_088_2025',137,pages([20])).
contract_provenance('c088_2025_main_00137','doc_ocs_088_2025',paragraphs([137])).
contract_provenance_page('c088_2025_main_00137','doc_ocs_088_2025',pages([20])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00138','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c088_2025_main_00138','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',138,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_088_2025',138,pages([20])).
contract_provenance('c088_2025_main_00138','doc_ocs_088_2025',paragraphs([138])).
contract_provenance_page('c088_2025_main_00138','doc_ocs_088_2025',pages([20])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00139','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c088_2025_main_00139','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',139,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_088_2025',139,pages([20])).
contract_provenance('c088_2025_main_00139','doc_ocs_088_2025',paragraphs([139])).
contract_provenance_page('c088_2025_main_00139','doc_ocs_088_2025',pages([20])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00140','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c088_2025_main_00140','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',140,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_088_2025',140,pages([21])).
contract_provenance('c088_2025_main_00140','doc_ocs_088_2025',paragraphs([140])).
contract_provenance_page('c088_2025_main_00140','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00141','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c088_2025_main_00141','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',141,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_088_2025',141,pages([21])).
contract_provenance('c088_2025_main_00141','doc_ocs_088_2025',paragraphs([141])).
contract_provenance_page('c088_2025_main_00141','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00142','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c088_2025_main_00142','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',142,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_088_2025',142,pages([21])).
contract_provenance('c088_2025_main_00142','doc_ocs_088_2025',paragraphs([142])).
contract_provenance_page('c088_2025_main_00142','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00143','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c088_2025_main_00143','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',143,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_088_2025',143,pages([21])).
contract_provenance('c088_2025_main_00143','doc_ocs_088_2025',paragraphs([143])).
contract_provenance_page('c088_2025_main_00143','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00144','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c088_2025_main_00144','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',144,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_088_2025',144,pages([21])).
contract_provenance('c088_2025_main_00144','doc_ocs_088_2025',paragraphs([144])).
contract_provenance_page('c088_2025_main_00144','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00145','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c088_2025_main_00145','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',145,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_088_2025',145,pages([21])).
contract_provenance('c088_2025_main_00145','doc_ocs_088_2025',paragraphs([145])).
contract_provenance_page('c088_2025_main_00145','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00146','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c088_2025_main_00146','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',146,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_088_2025',146,pages([21])).
contract_provenance('c088_2025_main_00146','doc_ocs_088_2025',paragraphs([146])).
contract_provenance_page('c088_2025_main_00146','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00147','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c088_2025_main_00147','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',147,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_088_2025',147,pages([21])).
contract_provenance('c088_2025_main_00147','doc_ocs_088_2025',paragraphs([147])).
contract_provenance_page('c088_2025_main_00147','doc_ocs_088_2025',pages([21])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00148','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c088_2025_main_00148','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',148,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_088_2025',148,pages([22])).
contract_provenance('c088_2025_main_00148','doc_ocs_088_2025',paragraphs([148])).
contract_provenance_page('c088_2025_main_00148','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00149','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Projeto Básico); e').
clause_of('c088_2025_main_00149','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',149,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Projeto Básico); e').
contract_source_location('doc_ocs_088_2025',149,pages([22])).
contract_provenance('c088_2025_main_00149','doc_ocs_088_2025',paragraphs([149])).
contract_provenance_page('c088_2025_main_00149','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00150','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c088_2025_main_00150','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',150,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_088_2025',150,pages([22])).
contract_provenance('c088_2025_main_00150','doc_ocs_088_2025',paragraphs([150])).
contract_provenance_page('c088_2025_main_00150','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00151','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c088_2025_main_00151','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',151,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_088_2025',151,pages([22])).
contract_provenance('c088_2025_main_00151','doc_ocs_088_2025',paragraphs([151])).
contract_provenance_page('c088_2025_main_00151','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00152','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c088_2025_main_00152','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',152,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_088_2025',152,pages([22])).
contract_provenance('c088_2025_main_00152','doc_ocs_088_2025',paragraphs([152])).
contract_provenance_page('c088_2025_main_00152','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00153','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c088_2025_main_00153','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',153,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_088_2025',153,pages([22])).
contract_provenance('c088_2025_main_00153','doc_ocs_088_2025',paragraphs([153])).
contract_provenance_page('c088_2025_main_00153','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00154','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada à 10% do valor global do contrato.').
clause_of('c088_2025_main_00154','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',154,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada à 10% do valor global do contrato.').
contract_source_location('doc_ocs_088_2025',154,pages([22])).
contract_provenance('c088_2025_main_00154','doc_ocs_088_2025',paragraphs([154])).
contract_provenance_page('c088_2025_main_00154','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00155','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c088_2025_main_00155','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',155,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_088_2025',155,pages([22])).
contract_provenance('c088_2025_main_00155','doc_ocs_088_2025',paragraphs([155])).
contract_provenance_page('c088_2025_main_00155','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00156','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c088_2025_main_00156','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',156,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_088_2025',156,pages([22])).
contract_provenance('c088_2025_main_00156','doc_ocs_088_2025',paragraphs([156])).
contract_provenance_page('c088_2025_main_00156','doc_ocs_088_2025',pages([22])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00157','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Projeto Básico).').
clause_of('c088_2025_main_00157','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',157,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Projeto Básico).').
contract_source_location('doc_ocs_088_2025',157,pages([23])).
contract_provenance('c088_2025_main_00157','doc_ocs_088_2025',paragraphs([157])).
contract_provenance_page('c088_2025_main_00157','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00158','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c088_2025_main_00158','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',158,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_088_2025',158,pages([23])).
contract_provenance('c088_2025_main_00158','doc_ocs_088_2025',paragraphs([158])).
contract_provenance_page('c088_2025_main_00158','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00159','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c088_2025_main_00159','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',159,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_088_2025',159,pages([23])).
contract_provenance('c088_2025_main_00159','doc_ocs_088_2025',paragraphs([159])).
contract_provenance_page('c088_2025_main_00159','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00160','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c088_2025_main_00160','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',160,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_088_2025',160,pages([23])).
contract_provenance('c088_2025_main_00160','doc_ocs_088_2025',paragraphs([160])).
contract_provenance_page('c088_2025_main_00160','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00161','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c088_2025_main_00161','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',161,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_088_2025',161,pages([23])).
contract_provenance('c088_2025_main_00161','doc_ocs_088_2025',paragraphs([161])).
contract_provenance_page('c088_2025_main_00161','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00162','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c088_2025_main_00162','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',162,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_088_2025',162,pages([23])).
contract_provenance('c088_2025_main_00162','doc_ocs_088_2025',paragraphs([162])).
contract_provenance_page('c088_2025_main_00162','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00163','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c088_2025_main_00163','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',163,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_088_2025',163,pages([23])).
contract_provenance('c088_2025_main_00163','doc_ocs_088_2025',paragraphs([163])).
contract_provenance_page('c088_2025_main_00163','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00164','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Projeto Básico (Anexo I deste Contrato).').
clause_of('c088_2025_main_00164','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',164,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Projeto Básico (Anexo I deste Contrato).').
contract_source_location('doc_ocs_088_2025',164,pages([23])).
contract_provenance('c088_2025_main_00164','doc_ocs_088_2025',paragraphs([164])).
contract_provenance_page('c088_2025_main_00164','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00165','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c088_2025_main_00165','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',165,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_088_2025',165,pages([23])).
contract_provenance('c088_2025_main_00165','doc_ocs_088_2025',paragraphs([165])).
contract_provenance_page('c088_2025_main_00165','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00166','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c088_2025_main_00166','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',166,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_088_2025',166,pages([23])).
contract_provenance('c088_2025_main_00166','doc_ocs_088_2025',paragraphs([166])).
contract_provenance_page('c088_2025_main_00166','doc_ocs_088_2025',pages([23])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00167','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c088_2025_main_00167','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',167,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_088_2025',167,pages([24])).
contract_provenance('c088_2025_main_00167','doc_ocs_088_2025',paragraphs([167])).
contract_provenance_page('c088_2025_main_00167','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00168','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c088_2025_main_00168','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',168,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_088_2025',168,pages([24])).
contract_provenance('c088_2025_main_00168','doc_ocs_088_2025',paragraphs([168])).
contract_provenance_page('c088_2025_main_00168','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00169','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c088_2025_main_00169','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',169,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_088_2025',169,pages([24])).
contract_provenance('c088_2025_main_00169','doc_ocs_088_2025',paragraphs([169])).
contract_provenance_page('c088_2025_main_00169','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00170','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c088_2025_main_00170','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',170,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_088_2025',170,pages([24])).
contract_provenance('c088_2025_main_00170','doc_ocs_088_2025',paragraphs([170])).
contract_provenance_page('c088_2025_main_00170','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00171','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c088_2025_main_00171','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',171,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_088_2025',171,pages([24])).
contract_provenance('c088_2025_main_00171','doc_ocs_088_2025',paragraphs([171])).
contract_provenance_page('c088_2025_main_00171','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00172','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c088_2025_main_00172','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',172,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_088_2025',172,pages([24])).
contract_provenance('c088_2025_main_00172','doc_ocs_088_2025',paragraphs([172])).
contract_provenance_page('c088_2025_main_00172','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00173','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c088_2025_main_00173','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',173,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_088_2025',173,pages([24])).
contract_provenance('c088_2025_main_00173','doc_ocs_088_2025',paragraphs([173])).
contract_provenance_page('c088_2025_main_00173','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00174','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c088_2025_main_00174','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',174,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_088_2025',174,pages([24])).
contract_provenance('c088_2025_main_00174','doc_ocs_088_2025',paragraphs([174])).
contract_provenance_page('c088_2025_main_00174','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00175','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c088_2025_main_00175','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',175,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_088_2025',175,pages([24])).
contract_provenance('c088_2025_main_00175','doc_ocs_088_2025',paragraphs([175])).
contract_provenance_page('c088_2025_main_00175','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00176','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c088_2025_main_00176','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',176,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_088_2025',176,pages([24])).
contract_provenance('c088_2025_main_00176','doc_ocs_088_2025',paragraphs([176])).
contract_provenance_page('c088_2025_main_00176','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00177','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c088_2025_main_00177','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',177,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_088_2025',177,pages([24])).
contract_provenance('c088_2025_main_00177','doc_ocs_088_2025',paragraphs([177])).
contract_provenance_page('c088_2025_main_00177','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00178','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c088_2025_main_00178','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',178,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_088_2025',178,pages([24])).
contract_provenance('c088_2025_main_00178','doc_ocs_088_2025',paragraphs([178])).
contract_provenance_page('c088_2025_main_00178','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00179','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c088_2025_main_00179','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',179,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_088_2025',179,pages([24])).
contract_provenance('c088_2025_main_00179','doc_ocs_088_2025',paragraphs([179])).
contract_provenance_page('c088_2025_main_00179','doc_ocs_088_2025',pages([24])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00180','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e XIII na hipótese de aquisição de uma nova solução com o fabricante IBM para substituir a solução atual.').
clause_of('c088_2025_main_00180','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',180,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e XIII na hipótese de aquisição de uma nova solução com o fabricante IBM para substituir a solução atual.').
contract_source_location('doc_ocs_088_2025',180,pages([25])).
contract_provenance('c088_2025_main_00180','doc_ocs_088_2025',paragraphs([180])).
contract_provenance_page('c088_2025_main_00180','doc_ocs_088_2025',pages([25])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00181','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c088_2025_main_00181','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',181,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_088_2025',181,pages([25])).
contract_provenance('c088_2025_main_00181','doc_ocs_088_2025',paragraphs([181])).
contract_provenance_page('c088_2025_main_00181','doc_ocs_088_2025',pages([25])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00182','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c088_2025_main_00182','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',182,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_088_2025',182,pages([25])).
contract_provenance('c088_2025_main_00182','doc_ocs_088_2025',paragraphs([182])).
contract_provenance_page('c088_2025_main_00182','doc_ocs_088_2025',pages([25])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00183','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c088_2025_main_00183','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',183,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_088_2025',183,pages([25])).
contract_provenance('c088_2025_main_00183','doc_ocs_088_2025',paragraphs([183])).
contract_provenance_page('c088_2025_main_00183','doc_ocs_088_2025',pages([25])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00184','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I – Projeto Básico Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
clause_of('c088_2025_main_00184','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',184,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I – Projeto Básico Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal').
contract_source_location('doc_ocs_088_2025',184,pages([25])).
contract_provenance('c088_2025_main_00184','doc_ocs_088_2025',paragraphs([184])).
contract_provenance_page('c088_2025_main_00184','doc_ocs_088_2025',pages([25])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00185','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c088_2025_main_00185','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',185,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_088_2025',185,pages([25])).
contract_provenance('c088_2025_main_00185','doc_ocs_088_2025',paragraphs([185])).
contract_provenance_page('c088_2025_main_00185','doc_ocs_088_2025',pages([25])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00186','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c088_2025_main_00186','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',186,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_088_2025',186,pages([25])).
contract_provenance('c088_2025_main_00186','doc_ocs_088_2025',paragraphs([186])).
contract_provenance_page('c088_2025_main_00186','doc_ocs_088_2025',pages([25])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00187','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c088_2025_main_00187','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',187,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_088_2025',187,pages([26])).
contract_provenance('c088_2025_main_00187','doc_ocs_088_2025',paragraphs([187])).
contract_provenance_page('c088_2025_main_00187','doc_ocs_088_2025',pages([26])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00188','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
clause_of('c088_2025_main_00188','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',188,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_088_2025',188,pages([26])).
contract_provenance('c088_2025_main_00188','doc_ocs_088_2025',paragraphs([188])).
contract_provenance_page('c088_2025_main_00188','doc_ocs_088_2025',pages([26])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00189','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c088_2025_main_00189','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',189,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_088_2025',189,pages([26])).
contract_provenance('c088_2025_main_00189','doc_ocs_088_2025',paragraphs([189])).
contract_provenance_page('c088_2025_main_00189','doc_ocs_088_2025',pages([26])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00190','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA').
clause_of('c088_2025_main_00190','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',190,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA').
contract_source_location('doc_ocs_088_2025',190,pages([26])).
contract_provenance('c088_2025_main_00190','doc_ocs_088_2025',paragraphs([190])).
contract_provenance_page('c088_2025_main_00190','doc_ocs_088_2025',pages([26])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00191','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c088_2025_main_00191','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',191,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_088_2025',191,pages([26])).
contract_provenance('c088_2025_main_00191','doc_ocs_088_2025',paragraphs([191])).
contract_provenance_page('c088_2025_main_00191','doc_ocs_088_2025',pages([26])).
contract_clause('contrato_ocs_088_2025','c088_2025_main_00192','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
clause_of('c088_2025_main_00192','contrato_ocs_088_2025').
contract_source_unit('doc_ocs_088_2025',192,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','__________________________________ __________________________________').
contract_source_location('doc_ocs_088_2025',192,pages([26])).
contract_provenance('c088_2025_main_00192','doc_ocs_088_2025',paragraphs([192])).
contract_provenance_page('c088_2025_main_00192','doc_ocs_088_2025',pages([26])).
contract_clause('contrato_ocs_088_2025','c088_2025_et_00001','Preambulo','@)BNDES').
clause_of('c088_2025_et_00001','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',1,'@)BNDES').
et_source_item('et_ocs_088_2025',1,'pagina_27').
et_source_location('et_ocs_088_2025',1,pages([27])).
et_specification('et_ocs_088_2025',1,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00001','et_ocs_088_2025',paragraphs([1])).
et_provenance_page('c088_2025_et_00001','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00001','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00002','Preambulo','2.1,').
clause_of('c088_2025_et_00002','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',2,'2.1,').
et_source_item('et_ocs_088_2025',2,'pagina_27').
et_source_location('et_ocs_088_2025',2,pages([27])).
et_specification('et_ocs_088_2025',2,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.1,').
et_provenance('c088_2025_et_00002','et_ocs_088_2025',paragraphs([2])).
et_provenance_page('c088_2025_et_00002','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00002','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00003','Preambulo','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00003','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',3,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',3,'pagina_27').
et_source_location('et_ocs_088_2025',3,pages([27])).
et_specification('et_ocs_088_2025',3,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00003','et_ocs_088_2025',paragraphs([3])).
et_provenance_page('c088_2025_et_00003','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00003','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00004','Preambulo','ANEXO I - PROJETO BASICO').
clause_of('c088_2025_et_00004','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',4,'ANEXO I - PROJETO BASICO').
et_source_item('et_ocs_088_2025',4,'pagina_27').
et_source_location('et_ocs_088_2025',4,pages([27])).
et_specification('et_ocs_088_2025',4,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','ANEXO I - PROJETO BASICO').
et_provenance('c088_2025_et_00004','et_ocs_088_2025',paragraphs([4])).
et_provenance_page('c088_2025_et_00004','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00004','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00005','Preambulo','OBJETO').
clause_of('c088_2025_et_00005','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',5,'OBJETO').
et_source_item('et_ocs_088_2025',5,'pagina_27').
et_source_location('et_ocs_088_2025',5,pages([27])).
et_specification('et_ocs_088_2025',5,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','OBJETO').
et_provenance('c088_2025_et_00005','et_ocs_088_2025',paragraphs([5])).
et_provenance_page('c088_2025_et_00005','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00005','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00006','Preambulo','Contratac¢ao do servigo de manutengao ao equipamento Mainframe principal').
clause_of('c088_2025_et_00006','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',6,'Contratac¢ao do servigo de manutengao ao equipamento Mainframe principal').
et_source_item('et_ocs_088_2025',6,'pagina_27').
et_source_location('et_ocs_088_2025',6,pages([27])).
et_specification('et_ocs_088_2025',6,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Contratac¢ao do servigo de manutengao ao equipamento Mainframe principal').
et_provenance('c088_2025_et_00006','et_ocs_088_2025',paragraphs([6])).
et_provenance_page('c088_2025_et_00006','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00006','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00007','Preambulo','por 12 meses.').
clause_of('c088_2025_et_00007','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',7,'por 12 meses.').
et_source_item('et_ocs_088_2025',7,'pagina_27').
et_source_location('et_ocs_088_2025',7,pages([27])).
et_specification('et_ocs_088_2025',7,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','por 12 meses.').
et_provenance('c088_2025_et_00007','et_ocs_088_2025',paragraphs([7])).
et_provenance_page('c088_2025_et_00007','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00007','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00008','Preambulo','Contratagéo do servico de manutencgdo ao equipamento Mainframe de').
clause_of('c088_2025_et_00008','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',8,'Contratagéo do servico de manutencgdo ao equipamento Mainframe de').
et_source_item('et_ocs_088_2025',8,'pagina_27').
et_source_location('et_ocs_088_2025',8,pages([27])).
et_specification('et_ocs_088_2025',8,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Contratagéo do servico de manutencgdo ao equipamento Mainframe de').
et_provenance('c088_2025_et_00008','et_ocs_088_2025',paragraphs([8])).
et_provenance_page('c088_2025_et_00008','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00008','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00009','Preambulo','contingéncia por 3 meses.').
clause_of('c088_2025_et_00009','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',9,'contingéncia por 3 meses.').
et_source_item('et_ocs_088_2025',9,'pagina_27').
et_source_location('et_ocs_088_2025',9,pages([27])).
et_specification('et_ocs_088_2025',9,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','contingéncia por 3 meses.').
et_provenance('c088_2025_et_00009','et_ocs_088_2025',paragraphs([9])).
et_provenance_page('c088_2025_et_00009','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00009','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00010','Preambulo','Contratacdo de cess&o de uso de licenga dos softwares z/OS, COBOL, DITTO e seus Componentes para capacidade de 145 MSU por 12 meses.').
clause_of('c088_2025_et_00010','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',10,'Contratacdo de cess&o de uso de licenga dos softwares z/OS, COBOL, DITTO e seus Componentes para capacidade de 145 MSU por 12 meses.').
et_source_item('et_ocs_088_2025',10,'pagina_27').
et_source_location('et_ocs_088_2025',10,pages([27])).
et_specification('et_ocs_088_2025',10,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Contratacdo de cess&o de uso de licenga dos softwares z/OS, COBOL, DITTO e seus Componentes para capacidade de 145 MSU por 12 meses.').
et_provenance('c088_2025_et_00010','et_ocs_088_2025',paragraphs([10])).
et_provenance_page('c088_2025_et_00010','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00010','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00011','Preambulo','Contratacdo do servico de suporte técnico para o software IBM Workload Scheduler (IWS) por 12 meses.').
clause_of('c088_2025_et_00011','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',11,'Contratacdo do servico de suporte técnico para o software IBM Workload Scheduler (IWS) por 12 meses.').
et_source_item('et_ocs_088_2025',11,'pagina_27').
et_source_location('et_ocs_088_2025',11,pages([27])).
et_specification('et_ocs_088_2025',11,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Contratacdo do servico de suporte técnico para o software IBM Workload Scheduler (IWS) por 12 meses.').
et_provenance('c088_2025_et_00011','et_ocs_088_2025',paragraphs([11])).
et_provenance_page('c088_2025_et_00011','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00011','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00012','Preambulo','Contratacdo do servico de telessuporte para os softwares z/OS, COBOL, DITTO,').
clause_of('c088_2025_et_00012','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',12,'Contratacdo do servico de telessuporte para os softwares z/OS, COBOL, DITTO,').
et_source_item('et_ocs_088_2025',12,'pagina_27').
et_source_location('et_ocs_088_2025',12,pages([27])).
et_specification('et_ocs_088_2025',12,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Contratacdo do servico de telessuporte para os softwares z/OS, COBOL, DITTO,').
et_provenance('c088_2025_et_00012','et_ocs_088_2025',paragraphs([12])).
et_provenance_page('c088_2025_et_00012','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00012','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00013','Preambulo','IBM Workload Scheduler (IWS) e seus componentes por 12 meses.').
clause_of('c088_2025_et_00013','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',13,'IBM Workload Scheduler (IWS) e seus componentes por 12 meses.').
et_source_item('et_ocs_088_2025',13,'pagina_27').
et_source_location('et_ocs_088_2025',13,pages([27])).
et_specification('et_ocs_088_2025',13,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','IBM Workload Scheduler (IWS) e seus componentes por 12 meses.').
et_provenance('c088_2025_et_00013','et_ocs_088_2025',paragraphs([13])).
et_provenance_page('c088_2025_et_00013','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00013','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00014','Preambulo','DESCRICAO DO OBJETO DESCRIGAO DOS EQUIPAMENTOS').
clause_of('c088_2025_et_00014','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',14,'DESCRICAO DO OBJETO DESCRIGAO DOS EQUIPAMENTOS').
et_source_item('et_ocs_088_2025',14,'pagina_27').
et_source_location('et_ocs_088_2025',14,pages([27])).
et_specification('et_ocs_088_2025',14,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','DESCRICAO DO OBJETO DESCRIGAO DOS EQUIPAMENTOS').
et_provenance('c088_2025_et_00014','et_ocs_088_2025',paragraphs([14])).
et_provenance_page('c088_2025_et_00014','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00014','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00015','Preambulo','A solucgdo de processamento de ambiente de grande porte é composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe Business Class, modelo z14-3907-ZR1.').
clause_of('c088_2025_et_00015','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',15,'A solucgdo de processamento de ambiente de grande porte é composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe Business Class, modelo z14-3907-ZR1.').
et_source_item('et_ocs_088_2025',15,'pagina_27').
et_source_location('et_ocs_088_2025',15,pages([27])).
et_specification('et_ocs_088_2025',15,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A solucgdo de processamento de ambiente de grande porte é composta por Mainframe principal e de contingéncia, ambos do tipo IBM Mainframe Business Class, modelo z14-3907-ZR1.').
et_provenance('c088_2025_et_00015','et_ocs_088_2025',paragraphs([15])).
et_provenance_page('c088_2025_et_00015','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00015','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00016','Preambulo','O Mainframe principal é do tipo IBM Mainframe Business Class, modelo z14- 3907-ZR1-NO3, com capacidade de processamento de 145 (cento e quarenta e').
clause_of('c088_2025_et_00016','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',16,'O Mainframe principal é do tipo IBM Mainframe Business Class, modelo z14- 3907-ZR1-NO3, com capacidade de processamento de 145 (cento e quarenta e').
et_source_item('et_ocs_088_2025',16,'pagina_27').
et_source_location('et_ocs_088_2025',16,pages([27])).
et_specification('et_ocs_088_2025',16,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O Mainframe principal é do tipo IBM Mainframe Business Class, modelo z14- 3907-ZR1-NO3, com capacidade de processamento de 145 (cento e quarenta e').
et_provenance('c088_2025_et_00016','et_ocs_088_2025',paragraphs([16])).
et_provenance_page('c088_2025_et_00016','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00016','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00017','Preambulo','cinco) MSU e 1.166 (um mil, cento e sessenta e seis) MIPS.').
clause_of('c088_2025_et_00017','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',17,'cinco) MSU e 1.166 (um mil, cento e sessenta e seis) MIPS.').
et_source_item('et_ocs_088_2025',17,'pagina_27').
et_source_location('et_ocs_088_2025',17,pages([27])).
et_specification('et_ocs_088_2025',17,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','cinco) MSU e 1.166 (um mil, cento e sessenta e seis) MIPS.').
et_provenance('c088_2025_et_00017','et_ocs_088_2025',paragraphs([17])).
et_provenance_page('c088_2025_et_00017','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00017','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00018','Preambulo','O Mainframe de contingéncia é do tipo IBM Business Class, modelo z14-3907- ZR1-A01, com a mesma capacidade do principal, licenciada como CBU (Capacity BackUp).').
clause_of('c088_2025_et_00018','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',18,'O Mainframe de contingéncia é do tipo IBM Business Class, modelo z14-3907- ZR1-A01, com a mesma capacidade do principal, licenciada como CBU (Capacity BackUp).').
et_source_item('et_ocs_088_2025',18,'pagina_27').
et_source_location('et_ocs_088_2025',18,pages([27])).
et_specification('et_ocs_088_2025',18,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O Mainframe de contingéncia é do tipo IBM Business Class, modelo z14-3907- ZR1-A01, com a mesma capacidade do principal, licenciada como CBU (Capacity BackUp).').
et_provenance('c088_2025_et_00018','et_ocs_088_2025',paragraphs([18])).
et_provenance_page('c088_2025_et_00018','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00018','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00019','Preambulo','Cada Mainframe possui as seguintes caracteristicas técnicas:').
clause_of('c088_2025_et_00019','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',19,'Cada Mainframe possui as seguintes caracteristicas técnicas:').
et_source_item('et_ocs_088_2025',19,'pagina_27').
et_source_location('et_ocs_088_2025',19,pages([27])).
et_specification('et_ocs_088_2025',19,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Cada Mainframe possui as seguintes caracteristicas técnicas:').
et_provenance('c088_2025_et_00019','et_ocs_088_2025',paragraphs([19])).
et_provenance_page('c088_2025_et_00019','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00019','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00020','ET 2.1.4.1','2.1.4.1. Possui 64 gigabytes de memoria principal ativa e disponivel para uso nas LPARs.').
clause_of('c088_2025_et_00020','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',20,'2.1.4.1. Possui 64 gigabytes de memoria principal ativa e disponivel para uso nas LPARs.').
et_source_item('et_ocs_088_2025',20,'2.1.4.1').
et_source_location('et_ocs_088_2025',20,pages([27])).
et_specification('et_ocs_088_2025',20,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.1.4.1. Possui 64 gigabytes de memoria principal ativa e disponivel para uso nas LPARs.').
et_provenance('c088_2025_et_00020','et_ocs_088_2025',paragraphs([20])).
et_provenance_page('c088_2025_et_00020','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00020','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00021','ET 2.1.4.2','2.1.4.2. Possui os processadores listados na tabela a seguir, todos independentes um dos outros:').
clause_of('c088_2025_et_00021','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',21,'2.1.4.2. Possui os processadores listados na tabela a seguir, todos independentes um dos outros:').
et_source_item('et_ocs_088_2025',21,'2.1.4.2').
et_source_location('et_ocs_088_2025',21,pages([27])).
et_specification('et_ocs_088_2025',21,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.1.4.2. Possui os processadores listados na tabela a seguir, todos independentes um dos outros:').
et_provenance('c088_2025_et_00021','et_ocs_088_2025',paragraphs([21])).
et_provenance_page('c088_2025_et_00021','et_ocs_088_2025',pages([27])).
et_clause_scope('c088_2025_et_00021','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00022','ET 2.1.4.2','A] BND ES Classificagdo: Documento Ostensivo (Lei n? 13.303/2016) a: Unidade Gestora: AJI/JULIC/GLIC3').
clause_of('c088_2025_et_00022','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',22,'A] BND ES Classificagdo: Documento Ostensivo (Lei n? 13.303/2016) a: Unidade Gestora: AJI/JULIC/GLIC3').
et_source_item('et_ocs_088_2025',22,'pagina_28').
et_source_location('et_ocs_088_2025',22,pages([28])).
et_specification('et_ocs_088_2025',22,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A] BND ES Classificagdo: Documento Ostensivo (Lei n? 13.303/2016) a: Unidade Gestora: AJI/JULIC/GLIC3').
et_provenance('c088_2025_et_00022','et_ocs_088_2025',paragraphs([22])).
et_provenance_page('c088_2025_et_00022','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00022','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00023','ET 2.1.4.2','Quantidade | Tipo').
clause_of('c088_2025_et_00023','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',23,'Quantidade | Tipo').
et_source_item('et_ocs_088_2025',23,'pagina_28').
et_source_location('et_ocs_088_2025',23,pages([28])).
et_specification('et_ocs_088_2025',23,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Quantidade | Tipo').
et_provenance('c088_2025_et_00023','et_ocs_088_2025',paragraphs([23])).
et_provenance_page('c088_2025_et_00023','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00023','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00024','ET 2.1.4.2','3 cP Para uso geral, totalizando, no minimo de 145 MSU e').
clause_of('c088_2025_et_00024','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',24,'3 cP Para uso geral, totalizando, no minimo de 145 MSU e').
et_source_item('et_ocs_088_2025',24,'pagina_28').
et_source_location('et_ocs_088_2025',24,pages([28])).
et_specification('et_ocs_088_2025',24,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','3 cP Para uso geral, totalizando, no minimo de 145 MSU e').
et_provenance('c088_2025_et_00024','et_ocs_088_2025',paragraphs([24])).
et_provenance_page('c088_2025_et_00024','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00024','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00025','ET 1.166','1.166 MIPS.').
clause_of('c088_2025_et_00025','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',25,'1.166 MIPS.').
et_source_item('et_ocs_088_2025',25,'1.166').
et_source_location('et_ocs_088_2025',25,pages([28])).
et_specification('et_ocs_088_2025',25,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','1.166 MIPS.').
et_provenance('c088_2025_et_00025','et_ocs_088_2025',paragraphs([25])).
et_provenance_page('c088_2025_et_00025','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00025','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00026','ET 1.166','1 ziIP Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping).').
clause_of('c088_2025_et_00026','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',26,'1 ziIP Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping).').
et_source_item('et_ocs_088_2025',26,'pagina_28').
et_source_location('et_ocs_088_2025',26,pages([28])).
et_specification('et_ocs_088_2025',26,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','1 ziIP Para processamento de cargas especiais, sem nenhum tipo de controle de capacidade aplicado (ex: capping).').
et_provenance('c088_2025_et_00026','et_ocs_088_2025',paragraphs([26])).
et_provenance_page('c088_2025_et_00026','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00026','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00027','ET 1.166','2 SAP (System Assist Processor)').
clause_of('c088_2025_et_00027','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',27,'2 SAP (System Assist Processor)').
et_source_item('et_ocs_088_2025',27,'pagina_28').
et_source_location('et_ocs_088_2025',27,pages([28])).
et_specification('et_ocs_088_2025',27,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2 SAP (System Assist Processor)').
et_provenance('c088_2025_et_00027','et_ocs_088_2025',paragraphs([27])).
et_provenance_page('c088_2025_et_00027','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00027','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00028','ET 2.1.5','2.1.5. Os Mainframes possuem as conexées listadas nas tabelas a seguir:').
clause_of('c088_2025_et_00028','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',28,'2.1.5. Os Mainframes possuem as conexées listadas nas tabelas a seguir:').
et_source_item('et_ocs_088_2025',28,'2.1.5').
et_source_location('et_ocs_088_2025',28,pages([28])).
et_specification('et_ocs_088_2025',28,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.1.5. Os Mainframes possuem as conexées listadas nas tabelas a seguir:').
et_provenance('c088_2025_et_00028','et_ocs_088_2025',paragraphs([28])).
et_provenance_page('c088_2025_et_00028','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00028','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00029','ET 2.1.5.1','2.1.5.1. Mainframe principal:').
clause_of('c088_2025_et_00029','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',29,'2.1.5.1. Mainframe principal:').
et_source_item('et_ocs_088_2025',29,'2.1.5.1').
et_source_location('et_ocs_088_2025',29,pages([28])).
et_specification('et_ocs_088_2025',29,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.1.5.1. Mainframe principal:').
et_provenance('c088_2025_et_00029','et_ocs_088_2025',paragraphs([29])).
et_provenance_page('c088_2025_et_00029','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00029','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00030','ET 2.1.5.1','Quantidade').
clause_of('c088_2025_et_00030','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',30,'Quantidade').
et_source_item('et_ocs_088_2025',30,'pagina_28').
et_source_location('et_ocs_088_2025',30,pages([28])).
et_specification('et_ocs_088_2025',30,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Quantidade').
et_provenance('c088_2025_et_00030','et_ocs_088_2025',paragraphs([30])).
et_provenance_page('c088_2025_et_00030','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00030','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00031','ET 2.1.5.1','Tipo').
clause_of('c088_2025_et_00031','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',31,'Tipo').
et_source_item('et_ocs_088_2025',31,'pagina_28').
et_source_location('et_ocs_088_2025',31,pages([28])).
et_specification('et_ocs_088_2025',31,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Tipo').
et_provenance('c088_2025_et_00031','et_ocs_088_2025',paragraphs([31])).
et_provenance_page('c088_2025_et_00031','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00031','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00032','ET 2.1.5.1','OSA-Express6S 10 GbE Ethernet').
clause_of('c088_2025_et_00032','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',32,'OSA-Express6S 10 GbE Ethernet').
et_source_item('et_ocs_088_2025',32,'pagina_28').
et_source_location('et_ocs_088_2025',32,pages([28])).
et_specification('et_ocs_088_2025',32,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','OSA-Express6S 10 GbE Ethernet').
et_provenance('c088_2025_et_00032','et_ocs_088_2025',paragraphs([32])).
et_provenance_page('c088_2025_et_00032','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00032','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00033','ET 2.1.5.1','Para acesso a rede do BNDES.').
clause_of('c088_2025_et_00033','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',33,'Para acesso a rede do BNDES.').
et_source_item('et_ocs_088_2025',33,'pagina_28').
et_source_location('et_ocs_088_2025',33,pages([28])).
et_specification('et_ocs_088_2025',33,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Para acesso a rede do BNDES.').
et_provenance('c088_2025_et_00033','et_ocs_088_2025',paragraphs([33])).
et_provenance_page('c088_2025_et_00033','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00033','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00034','ET 2.1.5.1','OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe.').
clause_of('c088_2025_et_00034','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',34,'OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe.').
et_source_item('et_ocs_088_2025',34,'pagina_28').
et_source_location('et_ocs_088_2025',34,pages([28])).
et_specification('et_ocs_088_2025',34,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe.').
et_provenance('c088_2025_et_00034','et_ocs_088_2025',paragraphs([34])).
et_provenance_page('c088_2025_et_00034','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00034','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00035','ET 2.1.5.1','OSA-Express6S 1000BASE-T').
clause_of('c088_2025_et_00035','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',35,'OSA-Express6S 1000BASE-T').
et_source_item('et_ocs_088_2025',35,'pagina_28').
et_source_location('et_ocs_088_2025',35,pages([28])).
et_specification('et_ocs_088_2025',35,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','OSA-Express6S 1000BASE-T').
et_provenance('c088_2025_et_00035','et_ocs_088_2025',paragraphs([35])).
et_provenance_page('c088_2025_et_00035','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00035','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00036','ET 2.1.5.1','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
clause_of('c088_2025_et_00036','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',36,'Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_source_item('et_ocs_088_2025',36,'pagina_28').
et_source_location('et_ocs_088_2025',36,pages([28])).
et_specification('et_ocs_088_2025',36,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_provenance('c088_2025_et_00036','et_ocs_088_2025',paragraphs([36])).
et_provenance_page('c088_2025_et_00036','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00036','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00037','ET 2.1.5.1','FICON Express16 10KM LX').
clause_of('c088_2025_et_00037','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',37,'FICON Express16 10KM LX').
et_source_item('et_ocs_088_2025',37,'pagina_28').
et_source_location('et_ocs_088_2025',37,pages([28])).
et_specification('et_ocs_088_2025',37,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','FICON Express16 10KM LX').
et_provenance('c088_2025_et_00037','et_ocs_088_2025',paragraphs([37])).
et_provenance_page('c088_2025_et_00037','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00037','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00038','ET 2.1.5.1','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfaces de 4 Gbps e 8 Gbps.').
clause_of('c088_2025_et_00038','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',38,'Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfaces de 4 Gbps e 8 Gbps.').
et_source_item('et_ocs_088_2025',38,'pagina_28').
et_source_location('et_ocs_088_2025',38,pages([28])).
et_specification('et_ocs_088_2025',38,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no BNDES, que utilizam interfaces de 4 Gbps e 8 Gbps.').
et_provenance('c088_2025_et_00038','et_ocs_088_2025',paragraphs([38])).
et_provenance_page('c088_2025_et_00038','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00038','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00039','ET 2.1.5.1','FICON Express16 SX').
clause_of('c088_2025_et_00039','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',39,'FICON Express16 SX').
et_source_item('et_ocs_088_2025',39,'pagina_28').
et_source_location('et_ocs_088_2025',39,pages([28])).
et_specification('et_ocs_088_2025',39,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','FICON Express16 SX').
et_provenance('c088_2025_et_00039','et_ocs_088_2025',paragraphs([39])).
et_provenance_page('c088_2025_et_00039','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00039','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00040','ET 2.1.5.1','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps').
clause_of('c088_2025_et_00040','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',40,'Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps').
et_source_item('et_ocs_088_2025',40,'pagina_28').
et_source_location('et_ocs_088_2025',40,pages([28])).
et_specification('et_ocs_088_2025',40,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps').
et_provenance('c088_2025_et_00040','et_ocs_088_2025',paragraphs([40])).
et_provenance_page('c088_2025_et_00040','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00040','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00041','ET 2.1.5.1','Mainframe de').
clause_of('c088_2025_et_00041','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',41,'Mainframe de').
et_source_item('et_ocs_088_2025',41,'pagina_28').
et_source_location('et_ocs_088_2025',41,pages([28])).
et_specification('et_ocs_088_2025',41,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Mainframe de').
et_provenance('c088_2025_et_00041','et_ocs_088_2025',paragraphs([41])).
et_provenance_page('c088_2025_et_00041','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00041','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00042','ET 2.1.5.1','contingéncia:').
clause_of('c088_2025_et_00042','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',42,'contingéncia:').
et_source_item('et_ocs_088_2025',42,'pagina_28').
et_source_location('et_ocs_088_2025',42,pages([28])).
et_specification('et_ocs_088_2025',42,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','contingéncia:').
et_provenance('c088_2025_et_00042','et_ocs_088_2025',paragraphs([42])).
et_provenance_page('c088_2025_et_00042','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00042','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00043','ET 2.1.5.1','Quantidade').
clause_of('c088_2025_et_00043','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',43,'Quantidade').
et_source_item('et_ocs_088_2025',43,'pagina_28').
et_source_location('et_ocs_088_2025',43,pages([28])).
et_specification('et_ocs_088_2025',43,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Quantidade').
et_provenance('c088_2025_et_00043','et_ocs_088_2025',paragraphs([43])).
et_provenance_page('c088_2025_et_00043','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00043','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00044','ET 2.1.5.1','Tipo').
clause_of('c088_2025_et_00044','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',44,'Tipo').
et_source_item('et_ocs_088_2025',44,'pagina_28').
et_source_location('et_ocs_088_2025',44,pages([28])).
et_specification('et_ocs_088_2025',44,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Tipo').
et_provenance('c088_2025_et_00044','et_ocs_088_2025',paragraphs([44])).
et_provenance_page('c088_2025_et_00044','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00044','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00045','ET 2.1.5.1','OSA-Express6S 10 GbE Ethernet').
clause_of('c088_2025_et_00045','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',45,'OSA-Express6S 10 GbE Ethernet').
et_source_item('et_ocs_088_2025',45,'pagina_28').
et_source_location('et_ocs_088_2025',45,pages([28])).
et_specification('et_ocs_088_2025',45,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','OSA-Express6S 10 GbE Ethernet').
et_provenance('c088_2025_et_00045','et_ocs_088_2025',paragraphs([45])).
et_provenance_page('c088_2025_et_00045','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00045','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00046','ET 2.1.5.1','Para acesso a rede do BNDES.').
clause_of('c088_2025_et_00046','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',46,'Para acesso a rede do BNDES.').
et_source_item('et_ocs_088_2025',46,'pagina_28').
et_source_location('et_ocs_088_2025',46,pages([28])).
et_specification('et_ocs_088_2025',46,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Para acesso a rede do BNDES.').
et_provenance('c088_2025_et_00046','et_ocs_088_2025',paragraphs([46])).
et_provenance_page('c088_2025_et_00046','et_ocs_088_2025',pages([28])).
et_clause_scope('c088_2025_et_00046','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00047','ET 2.1.5.1','@)BNDES').
clause_of('c088_2025_et_00047','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',47,'@)BNDES').
et_source_item('et_ocs_088_2025',47,'pagina_29').
et_source_location('et_ocs_088_2025',47,pages([29])).
et_specification('et_ocs_088_2025',47,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00047','et_ocs_088_2025',paragraphs([47])).
et_provenance_page('c088_2025_et_00047','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00047','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00048','ET 2.1.5.1','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00048','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',48,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',48,'pagina_29').
et_source_location('et_ocs_088_2025',48,pages([29])).
et_specification('et_ocs_088_2025',48,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00048','et_ocs_088_2025',paragraphs([48])).
et_provenance_page('c088_2025_et_00048','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00048','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00049','ET 2.1.5.1','Quantidade | Tipo').
clause_of('c088_2025_et_00049','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',49,'Quantidade | Tipo').
et_source_item('et_ocs_088_2025',49,'pagina_29').
et_source_location('et_ocs_088_2025',49,pages([29])).
et_specification('et_ocs_088_2025',49,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Quantidade | Tipo').
et_provenance('c088_2025_et_00049','et_ocs_088_2025',paragraphs([49])).
et_provenance_page('c088_2025_et_00049','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00049','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00050','ET 2.1.5.1','2 OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe.').
clause_of('c088_2025_et_00050','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',50,'2 OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe.').
et_source_item('et_ocs_088_2025',50,'pagina_29').
et_source_location('et_ocs_088_2025',50,pages([29])).
et_specification('et_ocs_088_2025',50,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2 OSA-Express6S 1000BASE-T (2 placas) Configurada como ICC (/ntegrated Console Controller), para rede de consoles e terminais Mainframe.').
et_provenance('c088_2025_et_00050','et_ocs_088_2025',paragraphs([50])).
et_provenance_page('c088_2025_et_00050','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00050','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00051','ET 2.1.5.1','6 OSA-Express6S 1000BASE-T').
clause_of('c088_2025_et_00051','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',51,'6 OSA-Express6S 1000BASE-T').
et_source_item('et_ocs_088_2025',51,'pagina_29').
et_source_location('et_ocs_088_2025',51,pages([29])).
et_specification('et_ocs_088_2025',51,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','6 OSA-Express6S 1000BASE-T').
et_provenance('c088_2025_et_00051','et_ocs_088_2025',paragraphs([51])).
et_provenance_page('c088_2025_et_00051','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00051','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00052','ET 2.1.5.1','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
clause_of('c088_2025_et_00052','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',52,'Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_source_item('et_ocs_088_2025',52,'pagina_29').
et_source_location('et_ocs_088_2025',52,pages([29])).
et_specification('et_ocs_088_2025',52,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Dispostas em placas independentes de 2 portas cada, para acesso a rede').
et_provenance('c088_2025_et_00052','et_ocs_088_2025',paragraphs([52])).
et_provenance_page('c088_2025_et_00052','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00052','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00053','ET 2.1.5.1','10 FICON Express16 10KM LX').
clause_of('c088_2025_et_00053','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',53,'10 FICON Express16 10KM LX').
et_source_item('et_ocs_088_2025',53,'pagina_29').
et_source_location('et_ocs_088_2025',53,pages([29])).
et_specification('et_ocs_088_2025',53,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','10 FICON Express16 10KM LX').
et_provenance('c088_2025_et_00053','et_ocs_088_2025',paragraphs([53])).
et_provenance_page('c088_2025_et_00053','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00053','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00054','ET 2.1.5.1','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 8 Gbps.').
clause_of('c088_2025_et_00054','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',54,'Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 8 Gbps.').
et_source_item('et_ocs_088_2025',54,'pagina_29').
et_source_location('et_ocs_088_2025',54,pages([29])).
et_specification('et_ocs_088_2025',54,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Long Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 8 Gbps.').
et_provenance('c088_2025_et_00054','et_ocs_088_2025',paragraphs([54])).
et_provenance_page('c088_2025_et_00054','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00054','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00055','ET 2.1.5.1','8 FICON Express16 SX').
clause_of('c088_2025_et_00055','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',55,'8 FICON Express16 SX').
et_source_item('et_ocs_088_2025',55,'pagina_29').
et_source_location('et_ocs_088_2025',55,pages([29])).
et_specification('et_ocs_088_2025',55,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','8 FICON Express16 SX').
et_provenance('c088_2025_et_00055','et_ocs_088_2025',paragraphs([55])).
et_provenance_page('c088_2025_et_00055','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00055','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00056','ET 2.1.5.1','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 4 e 8 Gbps.').
clause_of('c088_2025_et_00056','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',56,'Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 4 e 8 Gbps.').
et_source_item('et_ocs_088_2025',56,'pagina_29').
et_source_location('et_ocs_088_2025',56,pages([29])).
et_specification('et_ocs_088_2025',56,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Dispostas em placas com, no maximo, 4 portas cada, para conexao a periféricos. Estas portas FICON deverdo ser do tipo Short Wave, com taxa minima de transferéncia de 16 Gbps e compativeis com as interfaces dos periféricos de grande porte em uso no site de contingéncia, que utilizam interfaces de 4 e 8 Gbps.').
et_provenance('c088_2025_et_00056','et_ocs_088_2025',paragraphs([56])).
et_provenance_page('c088_2025_et_00056','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00056','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00057','ET 2.1.5.1','Cada Mainframe possui console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack,').
clause_of('c088_2025_et_00057','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',57,'Cada Mainframe possui console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack,').
et_source_item('et_ocs_088_2025',57,'pagina_29').
et_source_location('et_ocs_088_2025',57,pages([29])).
et_specification('et_ocs_088_2025',57,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Cada Mainframe possui console de gerenciamento de hardware (Hardware Management Console — HMC) independente, na forma de gabinete tipo rack,').
et_provenance('c088_2025_et_00057','et_ocs_088_2025',paragraphs([57])).
et_provenance_page('c088_2025_et_00057','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00057','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00058','ET 2.1.5.1','padrao 19 polegadas, instalados nos mesmos racks dos Mainframes. SERVICO DE MANUTENCAO DOS MAINFRAMES').
clause_of('c088_2025_et_00058','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',58,'padrao 19 polegadas, instalados nos mesmos racks dos Mainframes. SERVICO DE MANUTENCAO DOS MAINFRAMES').
et_source_item('et_ocs_088_2025',58,'pagina_29').
et_source_location('et_ocs_088_2025',58,pages([29])).
et_specification('et_ocs_088_2025',58,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','padrao 19 polegadas, instalados nos mesmos racks dos Mainframes. SERVICO DE MANUTENCAO DOS MAINFRAMES').
et_provenance('c088_2025_et_00058','et_ocs_088_2025',paragraphs([58])).
et_provenance_page('c088_2025_et_00058','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00058','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00059','ET 2.1.5.1','O servigo de manutencao consiste na realizac¢do de reparos e na substituigdo de qualquer peca, componente ou acessorio dos Mainframes que compdem a').
clause_of('c088_2025_et_00059','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',59,'O servigo de manutencao consiste na realizac¢do de reparos e na substituigdo de qualquer peca, componente ou acessorio dos Mainframes que compdem a').
et_source_item('et_ocs_088_2025',59,'pagina_29').
et_source_location('et_ocs_088_2025',59,pages([29])).
et_specification('et_ocs_088_2025',59,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O servigo de manutencao consiste na realizac¢do de reparos e na substituigdo de qualquer peca, componente ou acessorio dos Mainframes que compdem a').
et_provenance('c088_2025_et_00059','et_ocs_088_2025',paragraphs([59])).
et_provenance_page('c088_2025_et_00059','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00059','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00060','ET 2.1.5.1','solucdo, com o objetivo de garantir a perfeita operacdo da solucdo. O servicgo de manutengao também engloba:').
clause_of('c088_2025_et_00060','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',60,'solucdo, com o objetivo de garantir a perfeita operacdo da solucdo. O servicgo de manutengao também engloba:').
et_source_item('et_ocs_088_2025',60,'pagina_29').
et_source_location('et_ocs_088_2025',60,pages([29])).
et_specification('et_ocs_088_2025',60,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','solucdo, com o objetivo de garantir a perfeita operacdo da solucdo. O servicgo de manutengao também engloba:').
et_provenance('c088_2025_et_00060','et_ocs_088_2025',paragraphs([60])).
et_provenance_page('c088_2025_et_00060','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00060','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00061','ET 2.2.2.1','2.2.2.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pe¢as, componentes e acessérios, bem como define nivel de servico para inicio de atendimento e resolugdo dos problemas relatados nesses chamados.').
clause_of('c088_2025_et_00061','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',61,'2.2.2.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pe¢as, componentes e acessérios, bem como define nivel de servico para inicio de atendimento e resolugdo dos problemas relatados nesses chamados.').
et_source_item('et_ocs_088_2025',61,'2.2.2.1').
et_source_location('et_ocs_088_2025',61,pages([29])).
et_specification('et_ocs_088_2025',61,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.2.1. A abertura e acompanhamento de chamados técnicos referente ao Mainframe, suas pe¢as, componentes e acessérios, bem como define nivel de servico para inicio de atendimento e resolugdo dos problemas relatados nesses chamados.').
et_provenance('c088_2025_et_00061','et_ocs_088_2025',paragraphs([61])).
et_provenance_page('c088_2025_et_00061','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00061','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00062','ET 2.2.2.2','2.2.2.2. Os servicos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
clause_of('c088_2025_et_00062','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',62,'2.2.2.2. Os servicos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
et_source_item('et_ocs_088_2025',62,'2.2.2.2').
et_source_location('et_ocs_088_2025',62,pages([29])).
et_specification('et_ocs_088_2025',62,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.2.2. Os servicos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
et_provenance('c088_2025_et_00062','et_ocs_088_2025',paragraphs([62])).
et_provenance_page('c088_2025_et_00062','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00062','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00063','ET 2.2.2.2','o equipamento em plena operacao.').
clause_of('c088_2025_et_00063','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',63,'o equipamento em plena operacao.').
et_source_item('et_ocs_088_2025',63,'pagina_29').
et_source_location('et_ocs_088_2025',63,pages([29])).
et_specification('et_ocs_088_2025',63,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','o equipamento em plena operacao.').
et_provenance('c088_2025_et_00063','et_ocs_088_2025',paragraphs([63])).
et_provenance_page('c088_2025_et_00063','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_et_00063','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00064','ET 2.2.2.2','@)BNDES').
clause_of('c088_2025_et_00064','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',64,'@)BNDES').
et_source_item('et_ocs_088_2025',64,'pagina_30').
et_source_location('et_ocs_088_2025',64,pages([30])).
et_specification('et_ocs_088_2025',64,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00064','et_ocs_088_2025',paragraphs([64])).
et_provenance_page('c088_2025_et_00064','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00064','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00065','ET 2.2.2.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00065','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',65,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',65,'pagina_30').
et_source_location('et_ocs_088_2025',65,pages([30])).
et_specification('et_ocs_088_2025',65,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00065','et_ocs_088_2025',paragraphs([65])).
et_provenance_page('c088_2025_et_00065','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00065','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00066','ET 2.2.2.2','Durante o periodo de vigéncia do servico de manutencdo, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de origem ou de projeto, observando que:').
clause_of('c088_2025_et_00066','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',66,'Durante o periodo de vigéncia do servico de manutencdo, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de origem ou de projeto, observando que:').
et_source_item('et_ocs_088_2025',66,'pagina_30').
et_source_location('et_ocs_088_2025',66,pages([30])).
et_specification('et_ocs_088_2025',66,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Durante o periodo de vigéncia do servico de manutencdo, a CONTRATADA deve substituir qualquer pega, componente ou acessdrio que apresente defeitos, vicios de origem ou de projeto, observando que:').
et_provenance('c088_2025_et_00066','et_ocs_088_2025',paragraphs([66])).
et_provenance_page('c088_2025_et_00066','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00066','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00067','ET 2.2.3.1','2.2.3.1. As pecas, componentes e acessdrios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicdo, tais como transporte, tributos, seguros e quaisquer outras.').
clause_of('c088_2025_et_00067','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',67,'2.2.3.1. As pecas, componentes e acessdrios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicdo, tais como transporte, tributos, seguros e quaisquer outras.').
et_source_item('et_ocs_088_2025',67,'2.2.3.1').
et_source_location('et_ocs_088_2025',67,pages([30])).
et_specification('et_ocs_088_2025',67,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.3.1. As pecas, componentes e acessdrios a serem substituidos devem ser providenciados pela Contratada, que arcara com todas as despesas referentes inerentes a substituicdo, tais como transporte, tributos, seguros e quaisquer outras.').
et_provenance('c088_2025_et_00067','et_ocs_088_2025',paragraphs([67])).
et_provenance_page('c088_2025_et_00067','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00067','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00068','ET 2.2.3.2','2.2.3.2. Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo desempenho e caracteristicas daqueles originalmente fornecidos.').
clause_of('c088_2025_et_00068','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',68,'2.2.3.2. Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo desempenho e caracteristicas daqueles originalmente fornecidos.').
et_source_item('et_ocs_088_2025',68,'2.2.3.2').
et_source_location('et_ocs_088_2025',68,pages([30])).
et_specification('et_ocs_088_2025',68,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.3.2. Todas as pecas, componentes e acessdrios utilizados ou substituidos nos reparos devem ser originais e possuir, no minimo, 0 mesmo desempenho e caracteristicas daqueles originalmente fornecidos.').
et_provenance('c088_2025_et_00068','et_ocs_088_2025',paragraphs([68])).
et_provenance_page('c088_2025_et_00068','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00068','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00069','ET 2.2.3.3','2.2.3.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA devera efetuar a reposi¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores').
clause_of('c088_2025_et_00069','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',69,'2.2.3.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA devera efetuar a reposi¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores').
et_source_item('et_ocs_088_2025',69,'2.2.3.3').
et_source_location('et_ocs_088_2025',69,pages([30])).
et_specification('et_ocs_088_2025',69,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.3.3. No caso de descontinuidade do modelo de peca, componente ou acessorio a ser trocado, a CONTRATADA devera efetuar a reposi¢ao por outro de modelo compativel com os demais elementos do equipamento, e que possua especificagdes técnicas iguais ou superiores').
et_provenance('c088_2025_et_00069','et_ocs_088_2025',paragraphs([69])).
et_provenance_page('c088_2025_et_00069','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00069','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00070','ET 2.2.3.3','ao daqueles descontinuados.').
clause_of('c088_2025_et_00070','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',70,'ao daqueles descontinuados.').
et_source_item('et_ocs_088_2025',70,'pagina_30').
et_source_location('et_ocs_088_2025',70,pages([30])).
et_specification('et_ocs_088_2025',70,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','ao daqueles descontinuados.').
et_provenance('c088_2025_et_00070','et_ocs_088_2025',paragraphs([70])).
et_provenance_page('c088_2025_et_00070','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00070','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00071','ET 2.2.3.4','2.2.3.4. O tempo necessdrio ao recebimento das pecgas, componentes ou acessorios nado sera descontado do tempo para resolucdo do chamado,').
clause_of('c088_2025_et_00071','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',71,'2.2.3.4. O tempo necessdrio ao recebimento das pecgas, componentes ou acessorios nado sera descontado do tempo para resolucdo do chamado,').
et_source_item('et_ocs_088_2025',71,'2.2.3.4').
et_source_location('et_ocs_088_2025',71,pages([30])).
et_specification('et_ocs_088_2025',71,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.3.4. O tempo necessdrio ao recebimento das pecgas, componentes ou acessorios nado sera descontado do tempo para resolucdo do chamado,').
et_provenance('c088_2025_et_00071','et_ocs_088_2025',paragraphs([71])).
et_provenance_page('c088_2025_et_00071','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00071','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00072','ET 2.2.3.4','para efeito de avaliacdo dos niveis de servico. O servigo de manutengao deve:').
clause_of('c088_2025_et_00072','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',72,'para efeito de avaliacdo dos niveis de servico. O servigo de manutengao deve:').
et_source_item('et_ocs_088_2025',72,'pagina_30').
et_source_location('et_ocs_088_2025',72,pages([30])).
et_specification('et_ocs_088_2025',72,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','para efeito de avaliacdo dos niveis de servico. O servigo de manutengao deve:').
et_provenance('c088_2025_et_00072','et_ocs_088_2025',paragraphs([72])).
et_provenance_page('c088_2025_et_00072','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00072','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00073','ET 2.2.4.1','2.2.4.1. Ser prestado pelo fabricante dos Mainframes.').
clause_of('c088_2025_et_00073','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',73,'2.2.4.1. Ser prestado pelo fabricante dos Mainframes.').
et_source_item('et_ocs_088_2025',73,'2.2.4.1').
et_source_location('et_ocs_088_2025',73,pages([30])).
et_specification('et_ocs_088_2025',73,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.4.1. Ser prestado pelo fabricante dos Mainframes.').
et_provenance('c088_2025_et_00073','et_ocs_088_2025',paragraphs([73])).
et_provenance_page('c088_2025_et_00073','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00073','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00074','ET 2.2.4.2','2.2.4.2. Ser prestado por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades').
clause_of('c088_2025_et_00074','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',74,'2.2.4.2. Ser prestado por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades').
et_source_item('et_ocs_088_2025',74,'2.2.4.2').
et_source_location('et_ocs_088_2025',74,pages([30])).
et_specification('et_ocs_088_2025',74,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.4.2. Ser prestado por técnicos especializados da CONTRATADA e com as qualificagdes técnicas apropriadas para exercer as atividades').
et_provenance('c088_2025_et_00074','et_ocs_088_2025',paragraphs([74])).
et_provenance_page('c088_2025_et_00074','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00074','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00075','ET 2.2.4.2','demandadas;').
clause_of('c088_2025_et_00075','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',75,'demandadas;').
et_source_item('et_ocs_088_2025',75,'pagina_30').
et_source_location('et_ocs_088_2025',75,pages([30])).
et_specification('et_ocs_088_2025',75,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','demandadas;').
et_provenance('c088_2025_et_00075','et_ocs_088_2025',paragraphs([75])).
et_provenance_page('c088_2025_et_00075','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00075','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00076','ET 2.2.4.2','A CONTRATADA deve realizar manuteng¢do preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que os Mainframes fiquem_ indisponiveis ou tenham o seu desempenho').
clause_of('c088_2025_et_00076','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',76,'A CONTRATADA deve realizar manuteng¢do preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que os Mainframes fiquem_ indisponiveis ou tenham o seu desempenho').
et_source_item('et_ocs_088_2025',76,'pagina_30').
et_source_location('et_ocs_088_2025',76,pages([30])).
et_specification('et_ocs_088_2025',76,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve realizar manuteng¢do preventiva, ou seja, sempre que possivel, agendar com o BNDES e realizar a manutencdo antes que os Mainframes fiquem_ indisponiveis ou tenham o seu desempenho').
et_provenance('c088_2025_et_00076','et_ocs_088_2025',paragraphs([76])).
et_provenance_page('c088_2025_et_00076','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00076','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00077','ET 2.2.4.2','significativamente reduzido. A manutengao preventiva deve:').
clause_of('c088_2025_et_00077','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',77,'significativamente reduzido. A manutengao preventiva deve:').
et_source_item('et_ocs_088_2025',77,'pagina_30').
et_source_location('et_ocs_088_2025',77,pages([30])).
et_specification('et_ocs_088_2025',77,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','significativamente reduzido. A manutengao preventiva deve:').
et_provenance('c088_2025_et_00077','et_ocs_088_2025',paragraphs([77])).
et_provenance_page('c088_2025_et_00077','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00077','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00078','ET 2.2.6.1','2.2.6.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupcdo do funcionamento do Mainframe.').
clause_of('c088_2025_et_00078','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',78,'2.2.6.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupcdo do funcionamento do Mainframe.').
et_source_item('et_ocs_088_2025',78,'2.2.6.1').
et_source_location('et_ocs_088_2025',78,pages([30])).
et_specification('et_ocs_088_2025',78,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.6.1. Ser agendada com antecedéncia minima de 24 horas quando nao implicar na indisponibilidade ou interrupcdo do funcionamento do Mainframe.').
et_provenance('c088_2025_et_00078','et_ocs_088_2025',paragraphs([78])).
et_provenance_page('c088_2025_et_00078','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00078','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00079','ET 2.2.6.2','2.2.6.2. Ser agendada com antecedéncia minima de 72 horas quando implicar').
clause_of('c088_2025_et_00079','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',79,'2.2.6.2. Ser agendada com antecedéncia minima de 72 horas quando implicar').
et_source_item('et_ocs_088_2025',79,'2.2.6.2').
et_source_location('et_ocs_088_2025',79,pages([30])).
et_specification('et_ocs_088_2025',79,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.6.2. Ser agendada com antecedéncia minima de 72 horas quando implicar').
et_provenance('c088_2025_et_00079','et_ocs_088_2025',paragraphs([79])).
et_provenance_page('c088_2025_et_00079','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00079','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00080','ET 2.2.6.2','na indisponibilidade ou interrupcdo do funcionamento do Mainframe.').
clause_of('c088_2025_et_00080','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',80,'na indisponibilidade ou interrupcdo do funcionamento do Mainframe.').
et_source_item('et_ocs_088_2025',80,'pagina_30').
et_source_location('et_ocs_088_2025',80,pages([30])).
et_specification('et_ocs_088_2025',80,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','na indisponibilidade ou interrupcdo do funcionamento do Mainframe.').
et_provenance('c088_2025_et_00080','et_ocs_088_2025',paragraphs([80])).
et_provenance_page('c088_2025_et_00080','et_ocs_088_2025',pages([30])).
et_clause_scope('c088_2025_et_00080','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00081','ET 2.2.6.2','@)BNDES').
clause_of('c088_2025_et_00081','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',81,'@)BNDES').
et_source_item('et_ocs_088_2025',81,'pagina_31').
et_source_location('et_ocs_088_2025',81,pages([31])).
et_specification('et_ocs_088_2025',81,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00081','et_ocs_088_2025',paragraphs([81])).
et_provenance_page('c088_2025_et_00081','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00081','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00082','ET 2.2.6.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00082','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',82,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',82,'pagina_31').
et_source_location('et_ocs_088_2025',82,pages([31])).
et_specification('et_ocs_088_2025',82,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00082','et_ocs_088_2025',paragraphs([82])).
et_provenance_page('c088_2025_et_00082','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00082','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00083','ET 2.2.6.3','2.2.6.3. Ser realizada em dia e horario previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do').
clause_of('c088_2025_et_00083','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',83,'2.2.6.3. Ser realizada em dia e horario previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do').
et_source_item('et_ocs_088_2025',83,'2.2.6.3').
et_source_location('et_ocs_088_2025',83,pages([31])).
et_specification('et_ocs_088_2025',83,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.2.6.3. Ser realizada em dia e horario previamente acordado com o BNDES, inclusive nos finais de semana ou nos horarios de baixo uso do').
et_provenance('c088_2025_et_00083','et_ocs_088_2025',paragraphs([83])).
et_provenance_page('c088_2025_et_00083','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00083','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00084','ET 2.2.6.3','Mainframe.').
clause_of('c088_2025_et_00084','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',84,'Mainframe.').
et_source_item('et_ocs_088_2025',84,'pagina_31').
et_source_location('et_ocs_088_2025',84,pages([31])).
et_specification('et_ocs_088_2025',84,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Mainframe.').
et_provenance('c088_2025_et_00084','et_ocs_088_2025',paragraphs([84])).
et_provenance_page('c088_2025_et_00084','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00084','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00085','ET 2.2.6.3','O servico de manutengao deve incluir 0 acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solugao dos').
clause_of('c088_2025_et_00085','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',85,'O servico de manutengao deve incluir 0 acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solugao dos').
et_source_item('et_ocs_088_2025',85,'pagina_31').
et_source_location('et_ocs_088_2025',85,pages([31])).
et_specification('et_ocs_088_2025',85,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O servico de manutengao deve incluir 0 acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solugao dos').
et_provenance('c088_2025_et_00085','et_ocs_088_2025',paragraphs([85])).
et_provenance_page('c088_2025_et_00085','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00085','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00086','ET 2.2.6.3','problemas.').
clause_of('c088_2025_et_00086','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',86,'problemas.').
et_source_item('et_ocs_088_2025',86,'pagina_31').
et_source_location('et_ocs_088_2025',86,pages([31])).
et_specification('et_ocs_088_2025',86,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','problemas.').
et_provenance('c088_2025_et_00086','et_ocs_088_2025',paragraphs([86])).
et_provenance_page('c088_2025_et_00086','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00086','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00087','ET 2.2.6.3','As intervengées para manutencgao devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condigdes em caso de falhas, compreendendo: reparo e prevengdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificacées, limpeza interna, teste geral de operacdo, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e corre¢ao/atualizagado de microcddigos e firmwares.').
clause_of('c088_2025_et_00087','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',87,'As intervengées para manutencgao devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condigdes em caso de falhas, compreendendo: reparo e prevengdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificacées, limpeza interna, teste geral de operacdo, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e corre¢ao/atualizagado de microcddigos e firmwares.').
et_source_item('et_ocs_088_2025',87,'pagina_31').
et_source_location('et_ocs_088_2025',87,pages([31])).
et_specification('et_ocs_088_2025',87,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','As intervengées para manutencgao devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condigdes em caso de falhas, compreendendo: reparo e prevengdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificacées, limpeza interna, teste geral de operacdo, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e corre¢ao/atualizagado de microcddigos e firmwares.').
et_provenance('c088_2025_et_00087','et_ocs_088_2025',paragraphs([87])).
et_provenance_page('c088_2025_et_00087','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00087','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00088','ET 2.2.6.3','CESSAO DE USO DE LICENCA DOS SOFTWARES Z/OS, COBOL, DITTO E COMPONENTES').
clause_of('c088_2025_et_00088','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',88,'CESSAO DE USO DE LICENCA DOS SOFTWARES Z/OS, COBOL, DITTO E COMPONENTES').
et_source_item('et_ocs_088_2025',88,'pagina_31').
et_source_location('et_ocs_088_2025',88,pages([31])).
et_specification('et_ocs_088_2025',88,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','CESSAO DE USO DE LICENCA DOS SOFTWARES Z/OS, COBOL, DITTO E COMPONENTES').
et_provenance('c088_2025_et_00088','et_ocs_088_2025',paragraphs([88])).
et_provenance_page('c088_2025_et_00088','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00088','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00089','ET 2.2.6.3','O licenciamento tera como base a capacidade de processamento da solucdo, que é de 145 MSU.').
clause_of('c088_2025_et_00089','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',89,'O licenciamento tera como base a capacidade de processamento da solucdo, que é de 145 MSU.').
et_source_item('et_ocs_088_2025',89,'pagina_31').
et_source_location('et_ocs_088_2025',89,pages([31])).
et_specification('et_ocs_088_2025',89,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O licenciamento tera como base a capacidade de processamento da solucdo, que é de 145 MSU.').
et_provenance('c088_2025_et_00089','et_ocs_088_2025',paragraphs([89])).
et_provenance_page('c088_2025_et_00089','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00089','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00090','ET 2.2.6.3','Além do Mainframe principal, 0 licenciamento deve contemplar o Mainframe de contingéncia sem custos adicionais, visto que ele é licenciado em modo CBU, portando esta normalmente desligado.').
clause_of('c088_2025_et_00090','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',90,'Além do Mainframe principal, 0 licenciamento deve contemplar o Mainframe de contingéncia sem custos adicionais, visto que ele é licenciado em modo CBU, portando esta normalmente desligado.').
et_source_item('et_ocs_088_2025',90,'pagina_31').
et_source_location('et_ocs_088_2025',90,pages([31])).
et_specification('et_ocs_088_2025',90,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Além do Mainframe principal, 0 licenciamento deve contemplar o Mainframe de contingéncia sem custos adicionais, visto que ele é licenciado em modo CBU, portando esta normalmente desligado.').
et_provenance('c088_2025_et_00090','et_ocs_088_2025',paragraphs([90])).
et_provenance_page('c088_2025_et_00090','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00090','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00091','ET 2.3.2.1','2.3.2.1. O software do Mainframe de contingéncia deve estar licenciado para a execucao de testes, respeitando o limite de uso aplicado na modalidade CBU.').
clause_of('c088_2025_et_00091','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',91,'2.3.2.1. O software do Mainframe de contingéncia deve estar licenciado para a execucao de testes, respeitando o limite de uso aplicado na modalidade CBU.').
et_source_item('et_ocs_088_2025',91,'2.3.2.1').
et_source_location('et_ocs_088_2025',91,pages([31])).
et_specification('et_ocs_088_2025',91,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.3.2.1. O software do Mainframe de contingéncia deve estar licenciado para a execucao de testes, respeitando o limite de uso aplicado na modalidade CBU.').
et_provenance('c088_2025_et_00091','et_ocs_088_2025',paragraphs([91])).
et_provenance_page('c088_2025_et_00091','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00091','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00092','ET 2.3.2.2','2.3.2.2. O software do Mainframe de contingéncia deve estar licenciado caso ocorra falha do Mainframe principal que enseje a ativagdo do Mainframe de contingéncia, respeitando o limite de uso aplicado na modalidade CBU.').
clause_of('c088_2025_et_00092','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',92,'2.3.2.2. O software do Mainframe de contingéncia deve estar licenciado caso ocorra falha do Mainframe principal que enseje a ativagdo do Mainframe de contingéncia, respeitando o limite de uso aplicado na modalidade CBU.').
et_source_item('et_ocs_088_2025',92,'2.3.2.2').
et_source_location('et_ocs_088_2025',92,pages([31])).
et_specification('et_ocs_088_2025',92,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.3.2.2. O software do Mainframe de contingéncia deve estar licenciado caso ocorra falha do Mainframe principal que enseje a ativagdo do Mainframe de contingéncia, respeitando o limite de uso aplicado na modalidade CBU.').
et_provenance('c088_2025_et_00092','et_ocs_088_2025',paragraphs([92])).
et_provenance_page('c088_2025_et_00092','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00092','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00093','ET 2.3.2.2','A modalidade de cobranga usada na cessdo de uso de licenga dos softwares z/OS, COBOL e seus componentes é a Sub-Capacity AEVWLC (Advanced Entry Variable Workload License Charges). Nesta modalidade de cobranga, o valor a ser pago mensalmente é baseado na maior média de consumo de processamento de um periodo de quatro horas consecutivas aferida no més, limitada a capacidade').
clause_of('c088_2025_et_00093','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',93,'A modalidade de cobranga usada na cessdo de uso de licenga dos softwares z/OS, COBOL e seus componentes é a Sub-Capacity AEVWLC (Advanced Entry Variable Workload License Charges). Nesta modalidade de cobranga, o valor a ser pago mensalmente é baseado na maior média de consumo de processamento de um periodo de quatro horas consecutivas aferida no més, limitada a capacidade').
et_source_item('et_ocs_088_2025',93,'pagina_31').
et_source_location('et_ocs_088_2025',93,pages([31])).
et_specification('et_ocs_088_2025',93,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A modalidade de cobranga usada na cessdo de uso de licenga dos softwares z/OS, COBOL e seus componentes é a Sub-Capacity AEVWLC (Advanced Entry Variable Workload License Charges). Nesta modalidade de cobranga, o valor a ser pago mensalmente é baseado na maior média de consumo de processamento de um periodo de quatro horas consecutivas aferida no més, limitada a capacidade').
et_provenance('c088_2025_et_00093','et_ocs_088_2025',paragraphs([93])).
et_provenance_page('c088_2025_et_00093','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00093','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00094','ET 2.3.2.2','plena do Mainframe.').
clause_of('c088_2025_et_00094','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',94,'plena do Mainframe.').
et_source_item('et_ocs_088_2025',94,'pagina_31').
et_source_location('et_ocs_088_2025',94,pages([31])).
et_specification('et_ocs_088_2025',94,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','plena do Mainframe.').
et_provenance('c088_2025_et_00094','et_ocs_088_2025',paragraphs([94])).
et_provenance_page('c088_2025_et_00094','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_et_00094','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00095','ET 2.3.2.2','@)BNDES').
clause_of('c088_2025_et_00095','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',95,'@)BNDES').
et_source_item('et_ocs_088_2025',95,'pagina_32').
et_source_location('et_ocs_088_2025',95,pages([32])).
et_specification('et_ocs_088_2025',95,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00095','et_ocs_088_2025',paragraphs([95])).
et_provenance_page('c088_2025_et_00095','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00095','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00096','ET 2.3.2.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00096','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',96,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',96,'pagina_32').
et_source_location('et_ocs_088_2025',96,pages([32])).
et_specification('et_ocs_088_2025',96,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00096','et_ocs_088_2025',paragraphs([96])).
et_provenance_page('c088_2025_et_00096','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00096','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00097','ET 2.3.3.1','2.3.3.1. Caso o BNDES aplique procedimento para redugdo de capacidade, chamado capping, a nova capacidade passa a limitar o valor a ser pago referente aquele més, conforme apuragao do relatorio SCRT.').
clause_of('c088_2025_et_00097','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',97,'2.3.3.1. Caso o BNDES aplique procedimento para redugdo de capacidade, chamado capping, a nova capacidade passa a limitar o valor a ser pago referente aquele més, conforme apuragao do relatorio SCRT.').
et_source_item('et_ocs_088_2025',97,'2.3.3.1').
et_source_location('et_ocs_088_2025',97,pages([32])).
et_specification('et_ocs_088_2025',97,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.3.3.1. Caso o BNDES aplique procedimento para redugdo de capacidade, chamado capping, a nova capacidade passa a limitar o valor a ser pago referente aquele més, conforme apuragao do relatorio SCRT.').
et_provenance('c088_2025_et_00097','et_ocs_088_2025',paragraphs([97])).
et_provenance_page('c088_2025_et_00097','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00097','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00098','ET 2.3.3.1','A modalidade de cobranga usada na cessdo de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cobrado é fixo, independente do consumo efetivo do equipamento.').
clause_of('c088_2025_et_00098','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',98,'A modalidade de cobranga usada na cessdo de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cobrado é fixo, independente do consumo efetivo do equipamento.').
et_source_item('et_ocs_088_2025',98,'pagina_32').
et_source_location('et_ocs_088_2025',98,pages([32])).
et_specification('et_ocs_088_2025',98,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A modalidade de cobranga usada na cessdo de uso de licenga referente ao software DITTO, a modalidade de cobranga aplicada é a TWLC (Tiered Entry Workload License Charges). Nesta modalidade o valor mensal cobrado é fixo, independente do consumo efetivo do equipamento.').
et_provenance('c088_2025_et_00098','et_ocs_088_2025',paragraphs([98])).
et_provenance_page('c088_2025_et_00098','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00098','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00099','ET 2.3.3.1','As duas modalidades de cobranca, AEVWLC e TWLC, abarcam também 0 servico de manutencdo e suporte técnico (S&S), possibilitando ao BNDES efetuar chamados telefénicos e receber suporte técnico remoto, atualizagdes de').
clause_of('c088_2025_et_00099','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',99,'As duas modalidades de cobranca, AEVWLC e TWLC, abarcam também 0 servico de manutencdo e suporte técnico (S&S), possibilitando ao BNDES efetuar chamados telefénicos e receber suporte técnico remoto, atualizagdes de').
et_source_item('et_ocs_088_2025',99,'pagina_32').
et_source_location('et_ocs_088_2025',99,pages([32])).
et_specification('et_ocs_088_2025',99,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','As duas modalidades de cobranca, AEVWLC e TWLC, abarcam também 0 servico de manutencdo e suporte técnico (S&S), possibilitando ao BNDES efetuar chamados telefénicos e receber suporte técnico remoto, atualizagdes de').
et_provenance('c088_2025_et_00099','et_ocs_088_2025',paragraphs([99])).
et_provenance_page('c088_2025_et_00099','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00099','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00100','ET 2.3.3.1','subversdes e correces dos softwares licenciados. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES').
clause_of('c088_2025_et_00100','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',100,'subversdes e correces dos softwares licenciados. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES').
et_source_item('et_ocs_088_2025',100,'pagina_32').
et_source_location('et_ocs_088_2025',100,pages([32])).
et_specification('et_ocs_088_2025',100,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','subversdes e correces dos softwares licenciados. SERVICOS DE SUPORTE TECNICO AOS SOFTWARES').
et_provenance('c088_2025_et_00100','et_ocs_088_2025',paragraphs([100])).
et_provenance_page('c088_2025_et_00100','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00100','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00101','ET 2.3.3.1','O servico de suporte técnico (S&S) contempla os softwares da IBM: z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e demais componentes e permite que o BNDES:').
clause_of('c088_2025_et_00101','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',101,'O servico de suporte técnico (S&S) contempla os softwares da IBM: z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e demais componentes e permite que o BNDES:').
et_source_item('et_ocs_088_2025',101,'pagina_32').
et_source_location('et_ocs_088_2025',101,pages([32])).
et_specification('et_ocs_088_2025',101,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O servico de suporte técnico (S&S) contempla os softwares da IBM: z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e demais componentes e permite que o BNDES:').
et_provenance('c088_2025_et_00101','et_ocs_088_2025',paragraphs([101])).
et_provenance_page('c088_2025_et_00101','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00101','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00102','ET 2.4.1.1','2.4.1.1. Abra chamados para resolugao de problemas, pedido de informagées e esclarecimento de duvidas;').
clause_of('c088_2025_et_00102','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',102,'2.4.1.1. Abra chamados para resolugao de problemas, pedido de informagées e esclarecimento de duvidas;').
et_source_item('et_ocs_088_2025',102,'2.4.1.1').
et_source_location('et_ocs_088_2025',102,pages([32])).
et_specification('et_ocs_088_2025',102,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.1.1. Abra chamados para resolugao de problemas, pedido de informagées e esclarecimento de duvidas;').
et_provenance('c088_2025_et_00102','et_ocs_088_2025',paragraphs([102])).
et_provenance_page('c088_2025_et_00102','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00102','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00103','ET 2.4.1.2','2.4.1.2. Receba atualizagdes dos softwares, contendo dentre outros, as corregdes de bugs, corregdes de seguranga e novas funcionalidades').
clause_of('c088_2025_et_00103','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',103,'2.4.1.2. Receba atualizagdes dos softwares, contendo dentre outros, as corregdes de bugs, corregdes de seguranga e novas funcionalidades').
et_source_item('et_ocs_088_2025',103,'2.4.1.2').
et_source_location('et_ocs_088_2025',103,pages([32])).
et_specification('et_ocs_088_2025',103,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.1.2. Receba atualizagdes dos softwares, contendo dentre outros, as corregdes de bugs, corregdes de seguranga e novas funcionalidades').
et_provenance('c088_2025_et_00103','et_ocs_088_2025',paragraphs([103])).
et_provenance_page('c088_2025_et_00103','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00103','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00104','ET 2.4.1.2','disponiveis nos softwares;').
clause_of('c088_2025_et_00104','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',104,'disponiveis nos softwares;').
et_source_item('et_ocs_088_2025',104,'pagina_32').
et_source_location('et_ocs_088_2025',104,pages([32])).
et_specification('et_ocs_088_2025',104,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','disponiveis nos softwares;').
et_provenance('c088_2025_et_00104','et_ocs_088_2025',paragraphs([104])).
et_provenance_page('c088_2025_et_00104','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00104','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00105','ET 2.4.1.3','2.4.1.3. Acesse os cdédigos-fonte ou executaveis das ultimas versdes e').
clause_of('c088_2025_et_00105','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',105,'2.4.1.3. Acesse os cdédigos-fonte ou executaveis das ultimas versdes e').
et_source_item('et_ocs_088_2025',105,'2.4.1.3').
et_source_location('et_ocs_088_2025',105,pages([32])).
et_specification('et_ocs_088_2025',105,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.1.3. Acesse os cdédigos-fonte ou executaveis das ultimas versdes e').
et_provenance('c088_2025_et_00105','et_ocs_088_2025',paragraphs([105])).
et_provenance_page('c088_2025_et_00105','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00105','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00106','ET 2.4.1.3','subversGes dos softwares.').
clause_of('c088_2025_et_00106','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',106,'subversGes dos softwares.').
et_source_item('et_ocs_088_2025',106,'pagina_32').
et_source_location('et_ocs_088_2025',106,pages([32])).
et_specification('et_ocs_088_2025',106,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','subversGes dos softwares.').
et_provenance('c088_2025_et_00106','et_ocs_088_2025',paragraphs([106])).
et_provenance_page('c088_2025_et_00106','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00106','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00107','ET 2.4.1.3','O servico telessuporte deve permitir a abertura de chamados com, pelo menos, os seguintes objetivos:').
clause_of('c088_2025_et_00107','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',107,'O servico telessuporte deve permitir a abertura de chamados com, pelo menos, os seguintes objetivos:').
et_source_item('et_ocs_088_2025',107,'pagina_32').
et_source_location('et_ocs_088_2025',107,pages([32])).
et_specification('et_ocs_088_2025',107,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O servico telessuporte deve permitir a abertura de chamados com, pelo menos, os seguintes objetivos:').
et_provenance('c088_2025_et_00107','et_ocs_088_2025',paragraphs([107])).
et_provenance_page('c088_2025_et_00107','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00107','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00108','ET 2.4.2.1','2.4.2.1. Auxilio na investigacdo de causa raiz de problemas ocorridos (através,').
clause_of('c088_2025_et_00108','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',108,'2.4.2.1. Auxilio na investigacdo de causa raiz de problemas ocorridos (através,').
et_source_item('et_ocs_088_2025',108,'2.4.2.1').
et_source_location('et_ocs_088_2025',108,pages([32])).
et_specification('et_ocs_088_2025',108,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.2.1. Auxilio na investigacdo de causa raiz de problemas ocorridos (através,').
et_provenance('c088_2025_et_00108','et_ocs_088_2025',paragraphs([108])).
et_provenance_page('c088_2025_et_00108','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00108','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00109','ET 2.4.2.1','por exemplo, da interpretagdo de “traces” e “dumps”);').
clause_of('c088_2025_et_00109','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',109,'por exemplo, da interpretagdo de “traces” e “dumps”);').
et_source_item('et_ocs_088_2025',109,'pagina_32').
et_source_location('et_ocs_088_2025',109,pages([32])).
et_specification('et_ocs_088_2025',109,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','por exemplo, da interpretagdo de “traces” e “dumps”);').
et_provenance('c088_2025_et_00109','et_ocs_088_2025',paragraphs([109])).
et_provenance_page('c088_2025_et_00109','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00109','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00110','ET 2.4.2.2','2.4.2.2. Orientagdéo a respeito de instalacgdo, atualizagdo e configuracgao de').
clause_of('c088_2025_et_00110','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',110,'2.4.2.2. Orientagdéo a respeito de instalacgdo, atualizagdo e configuracgao de').
et_source_item('et_ocs_088_2025',110,'2.4.2.2').
et_source_location('et_ocs_088_2025',110,pages([32])).
et_specification('et_ocs_088_2025',110,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.2.2. Orientagdéo a respeito de instalacgdo, atualizagdo e configuracgao de').
et_provenance('c088_2025_et_00110','et_ocs_088_2025',paragraphs([110])).
et_provenance_page('c088_2025_et_00110','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00110','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00111','ET 2.4.2.2','software IBM no grande porte; e').
clause_of('c088_2025_et_00111','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',111,'software IBM no grande porte; e').
et_source_item('et_ocs_088_2025',111,'pagina_32').
et_source_location('et_ocs_088_2025',111,pages([32])).
et_specification('et_ocs_088_2025',111,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','software IBM no grande porte; e').
et_provenance('c088_2025_et_00111','et_ocs_088_2025',paragraphs([111])).
et_provenance_page('c088_2025_et_00111','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00111','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00112','ET 2.4.2.3','2.4.2.3. Orientagéo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado.').
clause_of('c088_2025_et_00112','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',112,'2.4.2.3. Orientagéo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado.').
et_source_item('et_ocs_088_2025',112,'2.4.2.3').
et_source_location('et_ocs_088_2025',112,pages([32])).
et_specification('et_ocs_088_2025',112,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.2.3. Orientagéo sobre uso e configuragdo de componentes fisicos (hardware) do ambiente de grande porte, quando este esta correlacionado a algum software IBM instalado.').
et_provenance('c088_2025_et_00112','et_ocs_088_2025',paragraphs([112])).
et_provenance_page('c088_2025_et_00112','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00112','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00113','ET 2.4.2.3','A prestacao dos servicos de suporte técnico (S&S) e telessuporte deve ser feita').
clause_of('c088_2025_et_00113','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',113,'A prestacao dos servicos de suporte técnico (S&S) e telessuporte deve ser feita').
et_source_item('et_ocs_088_2025',113,'pagina_32').
et_source_location('et_ocs_088_2025',113,pages([32])).
et_specification('et_ocs_088_2025',113,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A prestacao dos servicos de suporte técnico (S&S) e telessuporte deve ser feita').
et_provenance('c088_2025_et_00113','et_ocs_088_2025',paragraphs([113])).
et_provenance_page('c088_2025_et_00113','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00113','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00114','ET 2.4.2.3','por meio de contato telefénico ou em site disponibilizado pela IBM.').
clause_of('c088_2025_et_00114','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',114,'por meio de contato telefénico ou em site disponibilizado pela IBM.').
et_source_item('et_ocs_088_2025',114,'pagina_32').
et_source_location('et_ocs_088_2025',114,pages([32])).
et_specification('et_ocs_088_2025',114,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','por meio de contato telefénico ou em site disponibilizado pela IBM.').
et_provenance('c088_2025_et_00114','et_ocs_088_2025',paragraphs([114])).
et_provenance_page('c088_2025_et_00114','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_et_00114','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00115','ET 2.4.2.3','@)BNDES').
clause_of('c088_2025_et_00115','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',115,'@)BNDES').
et_source_item('et_ocs_088_2025',115,'pagina_33').
et_source_location('et_ocs_088_2025',115,pages([33])).
et_specification('et_ocs_088_2025',115,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00115','et_ocs_088_2025',paragraphs([115])).
et_provenance_page('c088_2025_et_00115','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00115','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00116','ET 2.4.2.3','2.4.4,').
clause_of('c088_2025_et_00116','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',116,'2.4.4,').
et_source_item('et_ocs_088_2025',116,'pagina_33').
et_source_location('et_ocs_088_2025',116,pages([33])).
et_specification('et_ocs_088_2025',116,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.4,').
et_provenance('c088_2025_et_00116','et_ocs_088_2025',paragraphs([116])).
et_provenance_page('c088_2025_et_00116','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00116','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00117','ET 2.4.2.3','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00117','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',117,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',117,'pagina_33').
et_source_location('et_ocs_088_2025',117,pages([33])).
et_specification('et_ocs_088_2025',117,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00117','et_ocs_088_2025',paragraphs([117])).
et_provenance_page('c088_2025_et_00117','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00117','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00118','ET 2.4.2.3','Os softwares IBM instalados no Mainframe do BNDES encontram-se atualmente').
clause_of('c088_2025_et_00118','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',118,'Os softwares IBM instalados no Mainframe do BNDES encontram-se atualmente').
et_source_item('et_ocs_088_2025',118,'pagina_33').
et_source_location('et_ocs_088_2025',118,pages([33])).
et_specification('et_ocs_088_2025',118,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os softwares IBM instalados no Mainframe do BNDES encontram-se atualmente').
et_provenance('c088_2025_et_00118','et_ocs_088_2025',paragraphs([118])).
et_provenance_page('c088_2025_et_00118','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00118','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00119','ET 2.4.2.3','nas seguintes versdes:').
clause_of('c088_2025_et_00119','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',119,'nas seguintes versdes:').
et_source_item('et_ocs_088_2025',119,'pagina_33').
et_source_location('et_ocs_088_2025',119,pages([33])).
et_specification('et_ocs_088_2025',119,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','nas seguintes versdes:').
et_provenance('c088_2025_et_00119','et_ocs_088_2025',paragraphs([119])).
et_provenance_page('c088_2025_et_00119','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00119','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00120','ET 2.4.2.3','Software Versao z/OS 2.5 COBOL 6.4 DITTO 1.3 IWS Server 10.1').
clause_of('c088_2025_et_00120','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',120,'Software Versao z/OS 2.5 COBOL 6.4 DITTO 1.3 IWS Server 10.1').
et_source_item('et_ocs_088_2025',120,'pagina_33').
et_source_location('et_ocs_088_2025',120,pages([33])).
et_specification('et_ocs_088_2025',120,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Software Versao z/OS 2.5 COBOL 6.4 DITTO 1.3 IWS Server 10.1').
et_provenance('c088_2025_et_00120','et_ocs_088_2025',paragraphs([120])).
et_provenance_page('c088_2025_et_00120','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00120','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00121','ET 2.4.4.1','2.4.4.1. Caso os softwares sejam atualizados para novas versées devidamente suportadas pela IBM, a IBM deve continuar prestando os servicos de suporte técnico (S&S) e telessuporte para as novas vers6es, sem custos').
clause_of('c088_2025_et_00121','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',121,'2.4.4.1. Caso os softwares sejam atualizados para novas versées devidamente suportadas pela IBM, a IBM deve continuar prestando os servicos de suporte técnico (S&S) e telessuporte para as novas vers6es, sem custos').
et_source_item('et_ocs_088_2025',121,'2.4.4.1').
et_source_location('et_ocs_088_2025',121,pages([33])).
et_specification('et_ocs_088_2025',121,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','2.4.4.1. Caso os softwares sejam atualizados para novas versées devidamente suportadas pela IBM, a IBM deve continuar prestando os servicos de suporte técnico (S&S) e telessuporte para as novas vers6es, sem custos').
et_provenance('c088_2025_et_00121','et_ocs_088_2025',paragraphs([121])).
et_provenance_page('c088_2025_et_00121','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00121','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00122','ET 2.4.4.1','adicionais ou qualquer prejuizo para o BNDES.').
clause_of('c088_2025_et_00122','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',122,'adicionais ou qualquer prejuizo para o BNDES.').
et_source_item('et_ocs_088_2025',122,'pagina_33').
et_source_location('et_ocs_088_2025',122,pages([33])).
et_specification('et_ocs_088_2025',122,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','adicionais ou qualquer prejuizo para o BNDES.').
et_provenance('c088_2025_et_00122','et_ocs_088_2025',paragraphs([122])).
et_provenance_page('c088_2025_et_00122','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00122','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00123','ET 2.4.4.1','VIGENCIA').
clause_of('c088_2025_et_00123','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',123,'VIGENCIA').
et_source_item('et_ocs_088_2025',123,'pagina_33').
et_source_location('et_ocs_088_2025',123,pages([33])).
et_specification('et_ocs_088_2025',123,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','VIGENCIA').
et_provenance('c088_2025_et_00123','et_ocs_088_2025',paragraphs([123])).
et_provenance_page('c088_2025_et_00123','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00123','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00124','ET 2.4.4.1','O prazo de vigéncia do contrato sera de 12 meses, a contar de 16/03/2025 ou da data da assinatura, o que ocorrer depois, observando-se os seguintes prazos de').
clause_of('c088_2025_et_00124','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',124,'O prazo de vigéncia do contrato sera de 12 meses, a contar de 16/03/2025 ou da data da assinatura, o que ocorrer depois, observando-se os seguintes prazos de').
et_source_item('et_ocs_088_2025',124,'pagina_33').
et_source_location('et_ocs_088_2025',124,pages([33])).
et_specification('et_ocs_088_2025',124,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O prazo de vigéncia do contrato sera de 12 meses, a contar de 16/03/2025 ou da data da assinatura, o que ocorrer depois, observando-se os seguintes prazos de').
et_provenance('c088_2025_et_00124','et_ocs_088_2025',paragraphs([124])).
et_provenance_page('c088_2025_et_00124','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00124','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00125','ET 2.4.4.1','execucdo:').
clause_of('c088_2025_et_00125','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',125,'execucdo:').
et_source_item('et_ocs_088_2025',125,'pagina_33').
et_source_location('et_ocs_088_2025',125,pages([33])).
et_specification('et_ocs_088_2025',125,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','execucdo:').
et_provenance('c088_2025_et_00125','et_ocs_088_2025',paragraphs([125])).
et_provenance_page('c088_2025_et_00125','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00125','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00126','ET 3.1.1','3.1.1. Até 12 meses para o servico de servico de manuten¢ao do equipamento').
clause_of('c088_2025_et_00126','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',126,'3.1.1. Até 12 meses para o servico de servico de manuten¢ao do equipamento').
et_source_item('et_ocs_088_2025',126,'3.1.1').
et_source_location('et_ocs_088_2025',126,pages([33])).
et_specification('et_ocs_088_2025',126,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','3.1.1. Até 12 meses para o servico de servico de manuten¢ao do equipamento').
et_provenance('c088_2025_et_00126','et_ocs_088_2025',paragraphs([126])).
et_provenance_page('c088_2025_et_00126','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00126','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00127','ET 3.1.1','Mainframe principal;').
clause_of('c088_2025_et_00127','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',127,'Mainframe principal;').
et_source_item('et_ocs_088_2025',127,'pagina_33').
et_source_location('et_ocs_088_2025',127,pages([33])).
et_specification('et_ocs_088_2025',127,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Mainframe principal;').
et_provenance('c088_2025_et_00127','et_ocs_088_2025',paragraphs([127])).
et_provenance_page('c088_2025_et_00127','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00127','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00128','ET 3.1.2','3.1.2. Até 3 meses para o servico de servi¢o de manutengdo do equipamento').
clause_of('c088_2025_et_00128','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',128,'3.1.2. Até 3 meses para o servico de servi¢o de manutengdo do equipamento').
et_source_item('et_ocs_088_2025',128,'3.1.2').
et_source_location('et_ocs_088_2025',128,pages([33])).
et_specification('et_ocs_088_2025',128,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','3.1.2. Até 3 meses para o servico de servi¢o de manutengdo do equipamento').
et_provenance('c088_2025_et_00128','et_ocs_088_2025',paragraphs([128])).
et_provenance_page('c088_2025_et_00128','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00128','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00129','ET 3.1.2','Mainframe de contingéncia;').
clause_of('c088_2025_et_00129','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',129,'Mainframe de contingéncia;').
et_source_item('et_ocs_088_2025',129,'pagina_33').
et_source_location('et_ocs_088_2025',129,pages([33])).
et_specification('et_ocs_088_2025',129,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Mainframe de contingéncia;').
et_provenance('c088_2025_et_00129','et_ocs_088_2025',paragraphs([129])).
et_provenance_page('c088_2025_et_00129','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00129','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00130','ET 3.1.3','3.1.3. Até 12 meses para a cessdo de uso de licenga, servico de suporte e').
clause_of('c088_2025_et_00130','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',130,'3.1.3. Até 12 meses para a cessdo de uso de licenga, servico de suporte e').
et_source_item('et_ocs_088_2025',130,'3.1.3').
et_source_location('et_ocs_088_2025',130,pages([33])).
et_specification('et_ocs_088_2025',130,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','3.1.3. Até 12 meses para a cessdo de uso de licenga, servico de suporte e').
et_provenance('c088_2025_et_00130','et_ocs_088_2025',paragraphs([130])).
et_provenance_page('c088_2025_et_00130','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00130','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00131','ET 3.1.3','telessuporte dos softwares da IBM.').
clause_of('c088_2025_et_00131','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',131,'telessuporte dos softwares da IBM.').
et_source_item('et_ocs_088_2025',131,'pagina_33').
et_source_location('et_ocs_088_2025',131,pages([33])).
et_specification('et_ocs_088_2025',131,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','telessuporte dos softwares da IBM.').
et_provenance('c088_2025_et_00131','et_ocs_088_2025',paragraphs([131])).
et_provenance_page('c088_2025_et_00131','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00131','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00132','ET 3.1.3','O CONTRATO podera ser rescindido pelo BNDES antecipadamente, antes do término dos prazos fixados, sem qualquer Gnus ou pagamento de indenizacado pelas partes, em data vinculada a data de entrada em vigor do servico de manutencdo dos equipamentos da nova solugdo Mainframe a ser adquirida pelo BNDES, mediante comunicagaéo formal 4 CONTRATADA, com pelo menos 30 (trinta) dias de antecedéncia.').
clause_of('c088_2025_et_00132','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',132,'O CONTRATO podera ser rescindido pelo BNDES antecipadamente, antes do término dos prazos fixados, sem qualquer Gnus ou pagamento de indenizacado pelas partes, em data vinculada a data de entrada em vigor do servico de manutencdo dos equipamentos da nova solugdo Mainframe a ser adquirida pelo BNDES, mediante comunicagaéo formal 4 CONTRATADA, com pelo menos 30 (trinta) dias de antecedéncia.').
et_source_item('et_ocs_088_2025',132,'pagina_33').
et_source_location('et_ocs_088_2025',132,pages([33])).
et_specification('et_ocs_088_2025',132,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O CONTRATO podera ser rescindido pelo BNDES antecipadamente, antes do término dos prazos fixados, sem qualquer Gnus ou pagamento de indenizacado pelas partes, em data vinculada a data de entrada em vigor do servico de manutencdo dos equipamentos da nova solugdo Mainframe a ser adquirida pelo BNDES, mediante comunicagaéo formal 4 CONTRATADA, com pelo menos 30 (trinta) dias de antecedéncia.').
et_provenance('c088_2025_et_00132','et_ocs_088_2025',paragraphs([132])).
et_provenance_page('c088_2025_et_00132','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00132','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00133','ET 3.1.3','LOCAL DA PRESTAGAO DE SERVICO').
clause_of('c088_2025_et_00133','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',133,'LOCAL DA PRESTAGAO DE SERVICO').
et_source_item('et_ocs_088_2025',133,'pagina_33').
et_source_location('et_ocs_088_2025',133,pages([33])).
et_specification('et_ocs_088_2025',133,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','LOCAL DA PRESTAGAO DE SERVICO').
et_provenance('c088_2025_et_00133','et_ocs_088_2025',paragraphs([133])).
et_provenance_page('c088_2025_et_00133','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00133','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00134','ET 3.1.3','Para o Mainframe principal, a prestagdo de servico deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ.').
clause_of('c088_2025_et_00134','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',134,'Para o Mainframe principal, a prestagdo de servico deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ.').
et_source_item('et_ocs_088_2025',134,'pagina_33').
et_source_location('et_ocs_088_2025',134,pages([33])).
et_specification('et_ocs_088_2025',134,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Para o Mainframe principal, a prestagdo de servico deve ser realizada em dias uteis, no periodo de 10 as 18h, no datacenter principal do BNDES, situado a Avenida Republica do Chile n° 100 — Centro — Rio de Janeiro — RJ.').
et_provenance('c088_2025_et_00134','et_ocs_088_2025',paragraphs([134])).
et_provenance_page('c088_2025_et_00134','et_ocs_088_2025',pages([33])).
et_clause_scope('c088_2025_et_00134','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00135','ET 3.1.3','@)BNDES').
clause_of('c088_2025_et_00135','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',135,'@)BNDES').
et_source_item('et_ocs_088_2025',135,'pagina_34').
et_source_location('et_ocs_088_2025',135,pages([34])).
et_specification('et_ocs_088_2025',135,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00135','et_ocs_088_2025',paragraphs([135])).
et_provenance_page('c088_2025_et_00135','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00135','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00136','ET 3.1.3','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00136','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',136,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',136,'pagina_34').
et_source_location('et_ocs_088_2025',136,pages([34])).
et_specification('et_ocs_088_2025',136,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00136','et_ocs_088_2025',paragraphs([136])).
et_provenance_page('c088_2025_et_00136','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00136','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00137','ET 3.1.3','Para o Mainframe de contingéncia, a prestacdo de servico deve ser realizada em dias Uteis, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito no item 4.1.').
clause_of('c088_2025_et_00137','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',137,'Para o Mainframe de contingéncia, a prestacdo de servico deve ser realizada em dias Uteis, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito no item 4.1.').
et_source_item('et_ocs_088_2025',137,'pagina_34').
et_source_location('et_ocs_088_2025',137,pages([34])).
et_specification('et_ocs_088_2025',137,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Para o Mainframe de contingéncia, a prestacdo de servico deve ser realizada em dias Uteis, no periodo de 10 as 18h, em datacenter a ser indicado pelo BNDES em um raio de 100km do datacenter principal, descrito no item 4.1.').
et_provenance('c088_2025_et_00137','et_ocs_088_2025',paragraphs([137])).
et_provenance_page('c088_2025_et_00137','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00137','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00138','ET 4.2.1','4.2.1. Atualmente, o datacenter alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
clause_of('c088_2025_et_00138','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',138,'4.2.1. Atualmente, o datacenter alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
et_source_item('et_ocs_088_2025',138,'4.2.1').
et_source_location('et_ocs_088_2025',138,pages([34])).
et_specification('et_ocs_088_2025',138,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','4.2.1. Atualmente, o datacenter alternativo do BNDES é na Tivit — Estr. dos Bandeirantes, 10.916 - Camorim, Rio de Janeiro - RJ, CEP 22783-111.').
et_provenance('c088_2025_et_00138','et_ocs_088_2025',paragraphs([138])).
et_provenance_page('c088_2025_et_00138','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00138','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00139','ET 4.2.1','Os servigos de manutengdo dos Mainframes, cessGo de uso de licenga de software e o suporte técnico para o software IBM Workload Scheduler (IWS) devem ser prestados nos enderecos descritos nos itens 4.1 e 4.2. O telessuporte dos softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) devem ser prestados remotamente.').
clause_of('c088_2025_et_00139','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',139,'Os servigos de manutengdo dos Mainframes, cessGo de uso de licenga de software e o suporte técnico para o software IBM Workload Scheduler (IWS) devem ser prestados nos enderecos descritos nos itens 4.1 e 4.2. O telessuporte dos softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) devem ser prestados remotamente.').
et_source_item('et_ocs_088_2025',139,'pagina_34').
et_source_location('et_ocs_088_2025',139,pages([34])).
et_specification('et_ocs_088_2025',139,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os servigos de manutengdo dos Mainframes, cessGo de uso de licenga de software e o suporte técnico para o software IBM Workload Scheduler (IWS) devem ser prestados nos enderecos descritos nos itens 4.1 e 4.2. O telessuporte dos softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) devem ser prestados remotamente.').
et_provenance('c088_2025_et_00139','et_ocs_088_2025',paragraphs([139])).
et_provenance_page('c088_2025_et_00139','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00139','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00140','ET 4.3.1','4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o local do datacenter principal ou alternativo para outro local, nado ultrapassando 100 km das dependéncias do BNDES (Av. Reptiblica do Chile, 100).').
clause_of('c088_2025_et_00140','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',140,'4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o local do datacenter principal ou alternativo para outro local, nado ultrapassando 100 km das dependéncias do BNDES (Av. Reptiblica do Chile, 100).').
et_source_item('et_ocs_088_2025',140,'4.3.1').
et_source_location('et_ocs_088_2025',140,pages([34])).
et_specification('et_ocs_088_2025',140,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','4.3.1. Caso considere vantajoso, o BNDES se reserva a alterar o local do datacenter principal ou alternativo para outro local, nado ultrapassando 100 km das dependéncias do BNDES (Av. Reptiblica do Chile, 100).').
et_provenance('c088_2025_et_00140','et_ocs_088_2025',paragraphs([140])).
et_provenance_page('c088_2025_et_00140','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00140','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00141','ET 4.3.2','4.3.2. Caso o BNDES altere o enderego dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para o BNDES e sem').
clause_of('c088_2025_et_00141','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',141,'4.3.2. Caso o BNDES altere o enderego dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para o BNDES e sem').
et_source_item('et_ocs_088_2025',141,'4.3.2').
et_source_location('et_ocs_088_2025',141,pages([34])).
et_specification('et_ocs_088_2025',141,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','4.3.2. Caso o BNDES altere o enderego dos datacenters, a CONTRATADA deve continuar oferecendo os servicos sem custo adicional para o BNDES e sem').
et_provenance('c088_2025_et_00141','et_ocs_088_2025',paragraphs([141])).
et_provenance_page('c088_2025_et_00141','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00141','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00142','ET 4.3.2','prejuizo dos niveis de servico.').
clause_of('c088_2025_et_00142','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',142,'prejuizo dos niveis de servico.').
et_source_item('et_ocs_088_2025',142,'pagina_34').
et_source_location('et_ocs_088_2025',142,pages([34])).
et_specification('et_ocs_088_2025',142,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','prejuizo dos niveis de servico.').
et_provenance('c088_2025_et_00142','et_ocs_088_2025',paragraphs([142])).
et_provenance_page('c088_2025_et_00142','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00142','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00143','ET 4.3.2','CONDICOES DE PAGAMENTO').
clause_of('c088_2025_et_00143','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',143,'CONDICOES DE PAGAMENTO').
et_source_item('et_ocs_088_2025',143,'pagina_34').
et_source_location('et_ocs_088_2025',143,pages([34])).
et_specification('et_ocs_088_2025',143,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','CONDICOES DE PAGAMENTO').
et_provenance('c088_2025_et_00143','et_ocs_088_2025',paragraphs([143])).
et_provenance_page('c088_2025_et_00143','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00143','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00144','ET 4.3.2','O pagamento referente ao servic¢o de manuten¢ao do Mainframe principal sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia.').
clause_of('c088_2025_et_00144','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',144,'O pagamento referente ao servic¢o de manuten¢ao do Mainframe principal sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia.').
et_source_item('et_ocs_088_2025',144,'pagina_34').
et_source_location('et_ocs_088_2025',144,pages([34])).
et_specification('et_ocs_088_2025',144,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O pagamento referente ao servic¢o de manuten¢ao do Mainframe principal sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia.').
et_provenance('c088_2025_et_00144','et_ocs_088_2025',paragraphs([144])).
et_provenance_page('c088_2025_et_00144','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00144','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00145','ET 4.3.2','O pagamento referente ao servico de manutengdo do Mainframe de contingéncia sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 3 parcelas mensais e sucessivas até o final').
clause_of('c088_2025_et_00145','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',145,'O pagamento referente ao servico de manutengdo do Mainframe de contingéncia sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 3 parcelas mensais e sucessivas até o final').
et_source_item('et_ocs_088_2025',145,'pagina_34').
et_source_location('et_ocs_088_2025',145,pages([34])).
et_specification('et_ocs_088_2025',145,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O pagamento referente ao servico de manutengdo do Mainframe de contingéncia sera realizado a partir do inicio de vigéncia do servico (detalhada no item 3.1) e sera efetuado em até 3 parcelas mensais e sucessivas até o final').
et_provenance('c088_2025_et_00145','et_ocs_088_2025',paragraphs([145])).
et_provenance_page('c088_2025_et_00145','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00145','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00146','ET 4.3.2','da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia.').
clause_of('c088_2025_et_00146','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',146,'da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia.').
et_source_item('et_ocs_088_2025',146,'pagina_34').
et_source_location('et_ocs_088_2025',146,pages([34])).
et_specification('et_ocs_088_2025',146,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','da vigéncia do contrato, sempre no més subsequente ao periodo de referéncia.').
et_provenance('c088_2025_et_00146','et_ocs_088_2025',paragraphs([146])).
et_provenance_page('c088_2025_et_00146','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00146','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00147','ET 4.3.2','O pagamento referente aos servic¢os de cessdo de uso de licenca de software e suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més').
clause_of('c088_2025_et_00147','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',147,'O pagamento referente aos servic¢os de cessdo de uso de licenca de software e suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més').
et_source_item('et_ocs_088_2025',147,'pagina_34').
et_source_location('et_ocs_088_2025',147,pages([34])).
et_specification('et_ocs_088_2025',147,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O pagamento referente aos servic¢os de cessdo de uso de licenca de software e suporte técnico e telessuporte dos softwares sera realizado a partir do inicio de vigéncia de cada servico (detalhada no item 3.1) e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato, sempre no més').
et_provenance('c088_2025_et_00147','et_ocs_088_2025',paragraphs([147])).
et_provenance_page('c088_2025_et_00147','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00147','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00148','ET 4.3.2','subsequente ao periodo de referéncia.').
clause_of('c088_2025_et_00148','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',148,'subsequente ao periodo de referéncia.').
et_source_item('et_ocs_088_2025',148,'pagina_34').
et_source_location('et_ocs_088_2025',148,pages([34])).
et_specification('et_ocs_088_2025',148,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','subsequente ao periodo de referéncia.').
et_provenance('c088_2025_et_00148','et_ocs_088_2025',paragraphs([148])).
et_provenance_page('c088_2025_et_00148','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00148','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00149','ET 4.3.2','O pagamento referente ao servico de cessdo de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.3.3. A parcela').
clause_of('c088_2025_et_00149','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',149,'O pagamento referente ao servico de cessdo de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.3.3. A parcela').
et_source_item('et_ocs_088_2025',149,'pagina_34').
et_source_location('et_ocs_088_2025',149,pages([34])).
et_specification('et_ocs_088_2025',149,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O pagamento referente ao servico de cessdo de uso de licenca de software é limitado a capacidade utilizada, conforme descrito no item 2.3.3. A parcela').
et_provenance('c088_2025_et_00149','et_ocs_088_2025',paragraphs([149])).
et_provenance_page('c088_2025_et_00149','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00149','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00150','ET 4.3.2','mensal é calculada com base na capacidade efetiva maxima do equipamento em').
clause_of('c088_2025_et_00150','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',150,'mensal é calculada com base na capacidade efetiva maxima do equipamento em').
et_source_item('et_ocs_088_2025',150,'pagina_34').
et_source_location('et_ocs_088_2025',150,pages([34])).
et_specification('et_ocs_088_2025',150,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','mensal é calculada com base na capacidade efetiva maxima do equipamento em').
et_provenance('c088_2025_et_00150','et_ocs_088_2025',paragraphs([150])).
et_provenance_page('c088_2025_et_00150','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_et_00150','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00151','ET 4.3.2','@)BNDES').
clause_of('c088_2025_et_00151','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',151,'@)BNDES').
et_source_item('et_ocs_088_2025',151,'pagina_35').
et_source_location('et_ocs_088_2025',151,pages([35])).
et_specification('et_ocs_088_2025',151,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00151','et_ocs_088_2025',paragraphs([151])).
et_provenance_page('c088_2025_et_00151','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00151','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00152','ET 4.3.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00152','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',152,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',152,'pagina_35').
et_source_location('et_ocs_088_2025',152,pages([35])).
et_specification('et_ocs_088_2025',152,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00152','et_ocs_088_2025',paragraphs([152])).
et_provenance_page('c088_2025_et_00152','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00152','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00153','ET 4.3.2','uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois de').
clause_of('c088_2025_et_00153','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',153,'uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois de').
et_source_item('et_ocs_088_2025',153,'pagina_35').
et_source_location('et_ocs_088_2025',153,pages([35])).
et_specification('et_ocs_088_2025',153,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','uso 2 meses antes do més de referéncia (N-2), sempre a partir do dia dois de').
et_provenance('c088_2025_et_00153','et_ocs_088_2025',paragraphs([153])).
et_provenance_page('c088_2025_et_00153','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00153','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00154','ET 4.3.2','cada més.').
clause_of('c088_2025_et_00154','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',154,'cada més.').
et_source_item('et_ocs_088_2025',154,'pagina_35').
et_source_location('et_ocs_088_2025',154,pages([35])).
et_specification('et_ocs_088_2025',154,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','cada més.').
et_provenance('c088_2025_et_00154','et_ocs_088_2025',paragraphs([154])).
et_provenance_page('c088_2025_et_00154','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00154','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00155','ET 4.3.2','O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu vencimento, e conter sempre o numero').
clause_of('c088_2025_et_00155','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',155,'O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu vencimento, e conter sempre o numero').
et_source_item('et_ocs_088_2025',155,'pagina_35').
et_source_location('et_ocs_088_2025',155,pages([35])).
et_specification('et_ocs_088_2025',155,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O documento fiscal devera ser apresentado com antecedéncia minima de 10 (dez) dias Uteis, contados da data de seu vencimento, e conter sempre o numero').
et_provenance('c088_2025_et_00155','et_ocs_088_2025',paragraphs([155])).
et_provenance_page('c088_2025_et_00155','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00155','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00156','ET 4.3.2','do contrato.').
clause_of('c088_2025_et_00156','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',156,'do contrato.').
et_source_item('et_ocs_088_2025',156,'pagina_35').
et_source_location('et_ocs_088_2025',156,pages([35])).
et_specification('et_ocs_088_2025',156,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','do contrato.').
et_provenance('c088_2025_et_00156','et_ocs_088_2025',paragraphs([156])).
et_provenance_page('c088_2025_et_00156','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00156','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00157','ET 4.3.2','O BNDES efetuara o pagamento do objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias Uteis, a contar da data de apresentacdo da').
clause_of('c088_2025_et_00157','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',157,'O BNDES efetuara o pagamento do objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias Uteis, a contar da data de apresentacdo da').
et_source_item('et_ocs_088_2025',157,'pagina_35').
et_source_location('et_ocs_088_2025',157,pages([35])).
et_specification('et_ocs_088_2025',157,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O BNDES efetuara o pagamento do objeto do contrato por meio de crédito em conta bancaria em até 10 (dez) dias Uteis, a contar da data de apresentacdo da').
et_provenance('c088_2025_et_00157','et_ocs_088_2025',paragraphs([157])).
et_provenance_page('c088_2025_et_00157','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00157','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00158','ET 4.3.2','nota fiscal.').
clause_of('c088_2025_et_00158','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',158,'nota fiscal.').
et_source_item('et_ocs_088_2025',158,'pagina_35').
et_source_location('et_ocs_088_2025',158,pages([35])).
et_specification('et_ocs_088_2025',158,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','nota fiscal.').
et_provenance('c088_2025_et_00158','et_ocs_088_2025',paragraphs([158])).
et_provenance_page('c088_2025_et_00158','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00158','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00159','ET 4.3.2','As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou').
clause_of('c088_2025_et_00159','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',159,'As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou').
et_source_item('et_ocs_088_2025',159,'pagina_35').
et_source_location('et_ocs_088_2025',159,pages([35])).
et_specification('et_ocs_088_2025',159,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a Contratada, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou').
et_provenance('c088_2025_et_00159','et_ocs_088_2025',paragraphs([159])).
et_provenance_page('c088_2025_et_00159','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00159','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00160','ET 4.3.2','comprovar a corre¢ao dos valores contestados pelo BNDES.').
clause_of('c088_2025_et_00160','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',160,'comprovar a corre¢ao dos valores contestados pelo BNDES.').
et_source_item('et_ocs_088_2025',160,'pagina_35').
et_source_location('et_ocs_088_2025',160,pages([35])).
et_specification('et_ocs_088_2025',160,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','comprovar a corre¢ao dos valores contestados pelo BNDES.').
et_provenance('c088_2025_et_00160','et_ocs_088_2025',paragraphs([160])).
et_provenance_page('c088_2025_et_00160','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00160','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00161','ET 4.3.2','No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo documento de cobran¢a com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir').
clause_of('c088_2025_et_00161','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',161,'No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo documento de cobran¢a com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir').
et_source_item('et_ocs_088_2025',161,'pagina_35').
et_source_location('et_ocs_088_2025',161,pages([35])).
et_specification('et_ocs_088_2025',161,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a corregdo dos valores, sera facultado a Contratada emitir novo documento de cobran¢a com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir').
et_provenance('c088_2025_et_00161','et_ocs_088_2025',paragraphs([161])).
et_provenance_page('c088_2025_et_00161','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00161','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00162','ET 4.3.2','documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c088_2025_et_00162','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',162,'documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_088_2025',162,'pagina_35').
et_source_location('et_ocs_088_2025',162,pages([35])).
et_specification('et_ocs_088_2025',162,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c088_2025_et_00162','et_ocs_088_2025',paragraphs([162])).
et_provenance_page('c088_2025_et_00162','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00162','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00163','ET 4.3.2','Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidacao da despesa, aquela sera devolvida a Contratada e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizacdo da situacdo ou reapresentacdo do').
clause_of('c088_2025_et_00163','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',163,'Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidacao da despesa, aquela sera devolvida a Contratada e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizacdo da situacdo ou reapresentacdo do').
et_source_item('et_ocs_088_2025',163,'pagina_35').
et_source_location('et_ocs_088_2025',163,pages([35])).
et_specification('et_ocs_088_2025',163,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidacao da despesa, aquela sera devolvida a Contratada e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipdtese, o prazo para pagamento iniciar-se-a apds a regularizacdo da situacdo ou reapresentacdo do').
et_provenance('c088_2025_et_00163','et_ocs_088_2025',paragraphs([163])).
et_provenance_page('c088_2025_et_00163','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00163','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00164','ET 4.3.2','documento fiscal, ndo acarretando qualquer 6nus para o BNDES.').
clause_of('c088_2025_et_00164','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',164,'documento fiscal, ndo acarretando qualquer 6nus para o BNDES.').
et_source_item('et_ocs_088_2025',164,'pagina_35').
et_source_location('et_ocs_088_2025',164,pages([35])).
et_specification('et_ocs_088_2025',164,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','documento fiscal, ndo acarretando qualquer 6nus para o BNDES.').
et_provenance('c088_2025_et_00164','et_ocs_088_2025',paragraphs([164])).
et_provenance_page('c088_2025_et_00164','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00164','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00165','ET 4.3.2','As atividades que devam ser realizadas exclusivamente pela equipe do BNDES').
clause_of('c088_2025_et_00165','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',165,'As atividades que devam ser realizadas exclusivamente pela equipe do BNDES').
et_source_item('et_ocs_088_2025',165,'pagina_35').
et_source_location('et_ocs_088_2025',165,pages([35])).
et_specification('et_ocs_088_2025',165,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','As atividades que devam ser realizadas exclusivamente pela equipe do BNDES').
et_provenance('c088_2025_et_00165','et_ocs_088_2025',paragraphs([165])).
et_provenance_page('c088_2025_et_00165','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00165','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00166','ET 4.3.2','nao poderdo ser faturadas pela Contratada.').
clause_of('c088_2025_et_00166','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',166,'nao poderdo ser faturadas pela Contratada.').
et_source_item('et_ocs_088_2025',166,'pagina_35').
et_source_location('et_ocs_088_2025',166,pages([35])).
et_specification('et_ocs_088_2025',166,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','nao poderdo ser faturadas pela Contratada.').
et_provenance('c088_2025_et_00166','et_ocs_088_2025',paragraphs([166])).
et_provenance_page('c088_2025_et_00166','et_ocs_088_2025',pages([35])).
et_clause_scope('c088_2025_et_00166','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00167','ET 4.3.2','@)BNDES').
clause_of('c088_2025_et_00167','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',167,'@)BNDES').
et_source_item('et_ocs_088_2025',167,'pagina_36').
et_source_location('et_ocs_088_2025',167,pages([36])).
et_specification('et_ocs_088_2025',167,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00167','et_ocs_088_2025',paragraphs([167])).
et_provenance_page('c088_2025_et_00167','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00167','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00168','ET 4.3.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00168','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',168,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',168,'pagina_36').
et_source_location('et_ocs_088_2025',168,pages([36])).
et_specification('et_ocs_088_2025',168,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00168','et_ocs_088_2025',paragraphs([168])).
et_provenance_page('c088_2025_et_00168','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00168','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00169','ET 4.3.2','ACORDO DE NIVEL DE SERVICO').
clause_of('c088_2025_et_00169','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',169,'ACORDO DE NIVEL DE SERVICO').
et_source_item('et_ocs_088_2025',169,'pagina_36').
et_source_location('et_ocs_088_2025',169,pages([36])).
et_specification('et_ocs_088_2025',169,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','ACORDO DE NIVEL DE SERVICO').
et_provenance('c088_2025_et_00169','et_ocs_088_2025',paragraphs([169])).
et_provenance_page('c088_2025_et_00169','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00169','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00170','ET 4.3.2','Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir:').
clause_of('c088_2025_et_00170','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',170,'Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir:').
et_source_item('et_ocs_088_2025',170,'pagina_36').
et_source_location('et_ocs_088_2025',170,pages([36])).
et_specification('et_ocs_088_2025',170,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir:').
et_provenance('c088_2025_et_00170','et_ocs_088_2025',paragraphs([170])).
et_provenance_page('c088_2025_et_00170','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00170','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00171','ET 4.3.2','Severidade e Descri¢ao').
clause_of('c088_2025_et_00171','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',171,'Severidade e Descri¢ao').
et_source_item('et_ocs_088_2025',171,'pagina_36').
et_source_location('et_ocs_088_2025',171,pages([36])).
et_specification('et_ocs_088_2025',171,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Severidade e Descri¢ao').
et_provenance('c088_2025_et_00171','et_ocs_088_2025',paragraphs([171])).
et_provenance_page('c088_2025_et_00171','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00171','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00172','ET 4.3.2','Critica').
clause_of('c088_2025_et_00172','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',172,'Critica').
et_source_item('et_ocs_088_2025',172,'pagina_36').
et_source_location('et_ocs_088_2025',172,pages([36])).
et_specification('et_ocs_088_2025',172,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Critica').
et_provenance('c088_2025_et_00172','et_ocs_088_2025',paragraphs([172])).
et_provenance_page('c088_2025_et_00172','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00172','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00173','ET 4.3.2','Falha critica ou grave (ou risco iminente) que comprometa o funcionamento do equipamento ou software incorrendo em:').
clause_of('c088_2025_et_00173','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',173,'Falha critica ou grave (ou risco iminente) que comprometa o funcionamento do equipamento ou software incorrendo em:').
et_source_item('et_ocs_088_2025',173,'pagina_36').
et_source_location('et_ocs_088_2025',173,pages([36])).
et_specification('et_ocs_088_2025',173,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Falha critica ou grave (ou risco iminente) que comprometa o funcionamento do equipamento ou software incorrendo em:').
et_provenance('c088_2025_et_00173','et_ocs_088_2025',paragraphs([173])).
et_provenance_page('c088_2025_et_00173','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00173','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00174','ET 4.3.2','e Indisponibilidade (total ou parcial) do servigo ou ambiente.').
clause_of('c088_2025_et_00174','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',174,'e Indisponibilidade (total ou parcial) do servigo ou ambiente.').
et_source_item('et_ocs_088_2025',174,'pagina_36').
et_source_location('et_ocs_088_2025',174,pages([36])).
et_specification('et_ocs_088_2025',174,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Indisponibilidade (total ou parcial) do servigo ou ambiente.').
et_provenance('c088_2025_et_00174','et_ocs_088_2025',paragraphs([174])).
et_provenance_page('c088_2025_et_00174','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00174','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00175','ET 4.3.2','e Desempenho muito abaixo do usual que impossibilite 0 uso razoavel do equipamento.').
clause_of('c088_2025_et_00175','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',175,'e Desempenho muito abaixo do usual que impossibilite 0 uso razoavel do equipamento.').
et_source_item('et_ocs_088_2025',175,'pagina_36').
et_source_location('et_ocs_088_2025',175,pages([36])).
et_specification('et_ocs_088_2025',175,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Desempenho muito abaixo do usual que impossibilite 0 uso razoavel do equipamento.').
et_provenance('c088_2025_et_00175','et_ocs_088_2025',paragraphs([175])).
et_provenance_page('c088_2025_et_00175','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00175','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00176','ET 4.3.2','e Falha que ocasione perda de dados e seja necessaria a recuperagao via copia de seguranga.').
clause_of('c088_2025_et_00176','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',176,'e Falha que ocasione perda de dados e seja necessaria a recuperagao via copia de seguranga.').
et_source_item('et_ocs_088_2025',176,'pagina_36').
et_source_location('et_ocs_088_2025',176,pages([36])).
et_specification('et_ocs_088_2025',176,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Falha que ocasione perda de dados e seja necessaria a recuperagao via copia de seguranga.').
et_provenance('c088_2025_et_00176','et_ocs_088_2025',paragraphs([176])).
et_provenance_page('c088_2025_et_00176','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00176','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00177','ET 4.3.2','e Software ou componente indisponivel ou com _ funcionamento comprometido.').
clause_of('c088_2025_et_00177','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',177,'e Software ou componente indisponivel ou com _ funcionamento comprometido.').
et_source_item('et_ocs_088_2025',177,'pagina_36').
et_source_location('et_ocs_088_2025',177,pages([36])).
et_specification('et_ocs_088_2025',177,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Software ou componente indisponivel ou com _ funcionamento comprometido.').
et_provenance('c088_2025_et_00177','et_ocs_088_2025',paragraphs([177])).
et_provenance_page('c088_2025_et_00177','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00177','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00178','ET 4.3.2','Alta Falha que comprometa o funcionamento do equipamento, software ou componente incorrendo em:').
clause_of('c088_2025_et_00178','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',178,'Alta Falha que comprometa o funcionamento do equipamento, software ou componente incorrendo em:').
et_source_item('et_ocs_088_2025',178,'pagina_36').
et_source_location('et_ocs_088_2025',178,pages([36])).
et_specification('et_ocs_088_2025',178,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Alta Falha que comprometa o funcionamento do equipamento, software ou componente incorrendo em:').
et_provenance('c088_2025_et_00178','et_ocs_088_2025',paragraphs([178])).
et_provenance_page('c088_2025_et_00178','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00178','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00179','ET 4.3.2','e Falha de componente redundante critico resultando na formagao de ponto Unico de falha.').
clause_of('c088_2025_et_00179','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',179,'e Falha de componente redundante critico resultando na formagao de ponto Unico de falha.').
et_source_item('et_ocs_088_2025',179,'pagina_36').
et_source_location('et_ocs_088_2025',179,pages([36])).
et_specification('et_ocs_088_2025',179,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Falha de componente redundante critico resultando na formagao de ponto Unico de falha.').
et_provenance('c088_2025_et_00179','et_ocs_088_2025',paragraphs([179])).
et_provenance_page('c088_2025_et_00179','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00179','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00180','ET 4.3.2','e Impacto moderado no ambiente.').
clause_of('c088_2025_et_00180','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',180,'e Impacto moderado no ambiente.').
et_source_item('et_ocs_088_2025',180,'pagina_36').
et_source_location('et_ocs_088_2025',180,pages([36])).
et_specification('et_ocs_088_2025',180,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Impacto moderado no ambiente.').
et_provenance('c088_2025_et_00180','et_ocs_088_2025',paragraphs([180])).
et_provenance_page('c088_2025_et_00180','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00180','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00181','ET 4.3.2','e¢ Desempenho abaixo do esperado.').
clause_of('c088_2025_et_00181','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',181,'e¢ Desempenho abaixo do esperado.').
et_source_item('et_ocs_088_2025',181,'pagina_36').
et_source_location('et_ocs_088_2025',181,pages([36])).
et_specification('et_ocs_088_2025',181,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e¢ Desempenho abaixo do esperado.').
et_provenance('c088_2025_et_00181','et_ocs_088_2025',paragraphs([181])).
et_provenance_page('c088_2025_et_00181','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00181','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00182','ET 4.3.2','Média Problemas com solucdo de contorno disponivel e que pouco impactam 0 uso ou o desempenho do equipamento ou software, por exemplo:').
clause_of('c088_2025_et_00182','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',182,'Média Problemas com solucdo de contorno disponivel e que pouco impactam 0 uso ou o desempenho do equipamento ou software, por exemplo:').
et_source_item('et_ocs_088_2025',182,'pagina_36').
et_source_location('et_ocs_088_2025',182,pages([36])).
et_specification('et_ocs_088_2025',182,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Média Problemas com solucdo de contorno disponivel e que pouco impactam 0 uso ou o desempenho do equipamento ou software, por exemplo:').
et_provenance('c088_2025_et_00182','et_ocs_088_2025',paragraphs([182])).
et_provenance_page('c088_2025_et_00182','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00182','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00183','ET 4.3.2','e Falha em canal de comunicac¢do redundante que nao impacte a utilizagdo dos equipamentos.').
clause_of('c088_2025_et_00183','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',183,'e Falha em canal de comunicac¢do redundante que nao impacte a utilizagdo dos equipamentos.').
et_source_item('et_ocs_088_2025',183,'pagina_36').
et_source_location('et_ocs_088_2025',183,pages([36])).
et_specification('et_ocs_088_2025',183,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Falha em canal de comunicac¢do redundante que nao impacte a utilizagdo dos equipamentos.').
et_provenance('c088_2025_et_00183','et_ocs_088_2025',paragraphs([183])).
et_provenance_page('c088_2025_et_00183','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00183','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00184','ET 4.3.2','e Problemas que criam algumas restrigdes a operacdo do sistema.').
clause_of('c088_2025_et_00184','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',184,'e Problemas que criam algumas restrigdes a operacdo do sistema.').
et_source_item('et_ocs_088_2025',184,'pagina_36').
et_source_location('et_ocs_088_2025',184,pages([36])).
et_specification('et_ocs_088_2025',184,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e Problemas que criam algumas restrigdes a operacdo do sistema.').
et_provenance('c088_2025_et_00184','et_ocs_088_2025',paragraphs([184])).
et_provenance_page('c088_2025_et_00184','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00184','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00185','ET 4.3.2','Baixa').
clause_of('c088_2025_et_00185','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',185,'Baixa').
et_source_item('et_ocs_088_2025',185,'pagina_36').
et_source_location('et_ocs_088_2025',185,pages([36])).
et_specification('et_ocs_088_2025',185,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Baixa').
et_provenance('c088_2025_et_00185','et_ocs_088_2025',paragraphs([185])).
et_provenance_page('c088_2025_et_00185','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00185','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00186','ET 4.3.2','Demais assuntos sem impactos ao uso e operagao do equipamento ou software, incluindo servigos de configuragdéo, resolugdo de duvidas e informagées adicionais.').
clause_of('c088_2025_et_00186','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',186,'Demais assuntos sem impactos ao uso e operagao do equipamento ou software, incluindo servigos de configuragdéo, resolugdo de duvidas e informagées adicionais.').
et_source_item('et_ocs_088_2025',186,'pagina_36').
et_source_location('et_ocs_088_2025',186,pages([36])).
et_specification('et_ocs_088_2025',186,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Demais assuntos sem impactos ao uso e operagao do equipamento ou software, incluindo servigos de configuragdéo, resolugdo de duvidas e informagées adicionais.').
et_provenance('c088_2025_et_00186','et_ocs_088_2025',paragraphs([186])).
et_provenance_page('c088_2025_et_00186','et_ocs_088_2025',pages([36])).
et_clause_scope('c088_2025_et_00186','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00187','ET 4.3.2','@)BNDES').
clause_of('c088_2025_et_00187','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',187,'@)BNDES').
et_source_item('et_ocs_088_2025',187,'pagina_37').
et_source_location('et_ocs_088_2025',187,pages([37])).
et_specification('et_ocs_088_2025',187,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00187','et_ocs_088_2025',paragraphs([187])).
et_provenance_page('c088_2025_et_00187','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00187','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00188','ET 4.3.2','Classificacdo: Documento Ostensivo (Lei n® 13,').
clause_of('c088_2025_et_00188','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',188,'Classificacdo: Documento Ostensivo (Lei n® 13,').
et_source_item('et_ocs_088_2025',188,'pagina_37').
et_source_location('et_ocs_088_2025',188,pages([37])).
et_specification('et_ocs_088_2025',188,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificacdo: Documento Ostensivo (Lei n® 13,').
et_provenance('c088_2025_et_00188','et_ocs_088_2025',paragraphs([188])).
et_provenance_page('c088_2025_et_00188','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00188','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00189','ET 4.3.2','03/2016)').
clause_of('c088_2025_et_00189','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',189,'03/2016)').
et_source_item('et_ocs_088_2025',189,'pagina_37').
et_source_location('et_ocs_088_2025',189,pages([37])).
et_specification('et_ocs_088_2025',189,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','03/2016)').
et_provenance('c088_2025_et_00189','et_ocs_088_2025',paragraphs([189])).
et_provenance_page('c088_2025_et_00189','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00189','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00190','ET 4.3.2','A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela').
clause_of('c088_2025_et_00190','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',190,'A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela').
et_source_item('et_ocs_088_2025',190,'pagina_37').
et_source_location('et_ocs_088_2025',190,pages([37])).
et_specification('et_ocs_088_2025',190,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela').
et_provenance('c088_2025_et_00190','et_ocs_088_2025',paragraphs([190])).
et_provenance_page('c088_2025_et_00190','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00190','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00191','ET 4.3.2','abaixo para o servico de manutencao do Mainframe principal:').
clause_of('c088_2025_et_00191','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',191,'abaixo para o servico de manutencao do Mainframe principal:').
et_source_item('et_ocs_088_2025',191,'pagina_37').
et_source_location('et_ocs_088_2025',191,pages([37])).
et_specification('et_ocs_088_2025',191,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','abaixo para o servico de manutencao do Mainframe principal:').
et_provenance('c088_2025_et_00191','et_ocs_088_2025',paragraphs([191])).
et_provenance_page('c088_2025_et_00191','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00191','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00192','ET 4.3.2','abaixo para o servico de m').
clause_of('c088_2025_et_00192','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',192,'abaixo para o servico de m').
et_source_item('et_ocs_088_2025',192,'pagina_37').
et_source_location('et_ocs_088_2025',192,pages([37])).
et_specification('et_ocs_088_2025',192,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','abaixo para o servico de m').
et_provenance('c088_2025_et_00192','et_ocs_088_2025',paragraphs([192])).
et_provenance_page('c088_2025_et_00192','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00192','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00193','ET 4.3.2','Limite Severidade | Regime | Resolucdo Anual Critica 24x7 10 horas 2 Alta 24x7 10 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias -').
clause_of('c088_2025_et_00193','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',193,'Limite Severidade | Regime | Resolucdo Anual Critica 24x7 10 horas 2 Alta 24x7 10 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias -').
et_source_item('et_ocs_088_2025',193,'pagina_37').
et_source_location('et_ocs_088_2025',193,pages([37])).
et_specification('et_ocs_088_2025',193,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Limite Severidade | Regime | Resolucdo Anual Critica 24x7 10 horas 2 Alta 24x7 10 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias -').
et_provenance('c088_2025_et_00193','et_ocs_088_2025',paragraphs([193])).
et_provenance_page('c088_2025_et_00193','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00193','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00194','ET 4.3.2','A CONTRATADA deve garantir os Niveis Minimos de Si').
clause_of('c088_2025_et_00194','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',194,'A CONTRATADA deve garantir os Niveis Minimos de Si').
et_source_item('et_ocs_088_2025',194,'pagina_37').
et_source_location('et_ocs_088_2025',194,pages([37])).
et_specification('et_ocs_088_2025',194,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve garantir os Niveis Minimos de Si').
et_provenance('c088_2025_et_00194','et_ocs_088_2025',paragraphs([194])).
et_provenance_page('c088_2025_et_00194','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00194','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00195','ET 4.3.2','anutencgdo do Mainframe d').
clause_of('c088_2025_et_00195','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',195,'anutencgdo do Mainframe d').
et_source_item('et_ocs_088_2025',195,'pagina_37').
et_source_location('et_ocs_088_2025',195,pages([37])).
et_specification('et_ocs_088_2025',195,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','anutencgdo do Mainframe d').
et_provenance('c088_2025_et_00195','et_ocs_088_2025',paragraphs([195])).
et_provenance_page('c088_2025_et_00195','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00195','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00196','ET 4.3.2','ervico definidos na tabela le contingéncia:').
clause_of('c088_2025_et_00196','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',196,'ervico definidos na tabela le contingéncia:').
et_source_item('et_ocs_088_2025',196,'pagina_37').
et_source_location('et_ocs_088_2025',196,pages([37])).
et_specification('et_ocs_088_2025',196,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','ervico definidos na tabela le contingéncia:').
et_provenance('c088_2025_et_00196','et_ocs_088_2025',paragraphs([196])).
et_provenance_page('c088_2025_et_00196','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00196','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00197','ET 4.3.2','Limite Severidade | Regime | Resolucdo Anual Critica 24x7 24 horas 2 Alta 24x7 24 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias -').
clause_of('c088_2025_et_00197','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',197,'Limite Severidade | Regime | Resolucdo Anual Critica 24x7 24 horas 2 Alta 24x7 24 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias -').
et_source_item('et_ocs_088_2025',197,'pagina_37').
et_source_location('et_ocs_088_2025',197,pages([37])).
et_specification('et_ocs_088_2025',197,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Limite Severidade | Regime | Resolucdo Anual Critica 24x7 24 horas 2 Alta 24x7 24 horas 5 Média 9x5 5 dias 10 Baixa 9x5 7 dias -').
et_provenance('c088_2025_et_00197','et_ocs_088_2025',paragraphs([197])).
et_provenance_page('c088_2025_et_00197','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00197','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00198','ET 4.3.2','A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade | Regime | atendimento Resolugao Anual Critica 24x7 2 horas - 2 Alta 9x5 2 horas - 5 Média 9x5 4 horas - 10 Baixa 9x5 11 horas - -').
clause_of('c088_2025_et_00198','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',198,'A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade | Regime | atendimento Resolugao Anual Critica 24x7 2 horas - 2 Alta 9x5 2 horas - 5 Média 9x5 4 horas - 10 Baixa 9x5 11 horas - -').
et_source_item('et_ocs_088_2025',198,'pagina_37').
et_source_location('et_ocs_088_2025',198,pages([37])).
et_specification('et_ocs_088_2025',198,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade | Regime | atendimento Resolugao Anual Critica 24x7 2 horas - 2 Alta 9x5 2 horas - 5 Média 9x5 4 horas - 10 Baixa 9x5 11 horas - -').
et_provenance('c088_2025_et_00198','et_ocs_088_2025',paragraphs([198])).
et_provenance_page('c088_2025_et_00198','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00198','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00199','ET 4.3.2','Os Niveis Minimos de Servigo serao apurados pelo BNDES durante a prestacado').
clause_of('c088_2025_et_00199','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',199,'Os Niveis Minimos de Servigo serao apurados pelo BNDES durante a prestacado').
et_source_item('et_ocs_088_2025',199,'pagina_37').
et_source_location('et_ocs_088_2025',199,pages([37])).
et_specification('et_ocs_088_2025',199,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os Niveis Minimos de Servigo serao apurados pelo BNDES durante a prestacado').
et_provenance('c088_2025_et_00199','et_ocs_088_2025',paragraphs([199])).
et_provenance_page('c088_2025_et_00199','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00199','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00200','ET 4.3.2','do contrato e devem observar que:').
clause_of('c088_2025_et_00200','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',200,'do contrato e devem observar que:').
et_source_item('et_ocs_088_2025',200,'pagina_37').
et_source_location('et_ocs_088_2025',200,pages([37])).
et_specification('et_ocs_088_2025',200,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','do contrato e devem observar que:').
et_provenance('c088_2025_et_00200','et_ocs_088_2025',paragraphs([200])).
et_provenance_page('c088_2025_et_00200','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00200','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00201','ET 4.3.2','Os prazos de atendimento e resolucdo sao contados a partir da abertura do').
clause_of('c088_2025_et_00201','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',201,'Os prazos de atendimento e resolucdo sao contados a partir da abertura do').
et_source_item('et_ocs_088_2025',201,'pagina_37').
et_source_location('et_ocs_088_2025',201,pages([37])).
et_specification('et_ocs_088_2025',201,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os prazos de atendimento e resolucdo sao contados a partir da abertura do').
et_provenance('c088_2025_et_00201','et_ocs_088_2025',paragraphs([201])).
et_provenance_page('c088_2025_et_00201','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00201','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00202','ET 4.3.2','chamado técnico pelo BNDES.').
clause_of('c088_2025_et_00202','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',202,'chamado técnico pelo BNDES.').
et_source_item('et_ocs_088_2025',202,'pagina_37').
et_source_location('et_ocs_088_2025',202,pages([37])).
et_specification('et_ocs_088_2025',202,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','chamado técnico pelo BNDES.').
et_provenance('c088_2025_et_00202','et_ocs_088_2025',paragraphs([202])).
et_provenance_page('c088_2025_et_00202','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00202','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00203','ET 4.3.2','Os prazos em regime 24x7 sao contabilizados de forma continua, independente').
clause_of('c088_2025_et_00203','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',203,'Os prazos em regime 24x7 sao contabilizados de forma continua, independente').
et_source_item('et_ocs_088_2025',203,'pagina_37').
et_source_location('et_ocs_088_2025',203,pages([37])).
et_specification('et_ocs_088_2025',203,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os prazos em regime 24x7 sao contabilizados de forma continua, independente').
et_provenance('c088_2025_et_00203','et_ocs_088_2025',paragraphs([203])).
et_provenance_page('c088_2025_et_00203','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00203','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00204','ET 4.3.2','do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sao').
clause_of('c088_2025_et_00204','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',204,'do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sao').
et_source_item('et_ocs_088_2025',204,'pagina_37').
et_source_location('et_ocs_088_2025',204,pages([37])).
et_specification('et_ocs_088_2025',204,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sao').
et_provenance('c088_2025_et_00204','et_ocs_088_2025',paragraphs([204])).
et_provenance_page('c088_2025_et_00204','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00204','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00205','ET 4.3.2','contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 9h as 18h (horario de Brasilia).').
clause_of('c088_2025_et_00205','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',205,'contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 9h as 18h (horario de Brasilia).').
et_source_item('et_ocs_088_2025',205,'pagina_37').
et_source_location('et_ocs_088_2025',205,pages([37])).
et_specification('et_ocs_088_2025',205,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 9h as 18h (horario de Brasilia).').
et_provenance('c088_2025_et_00205','et_ocs_088_2025',paragraphs([205])).
et_provenance_page('c088_2025_et_00205','et_ocs_088_2025',pages([37])).
et_clause_scope('c088_2025_et_00205','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00206','ET 4.3.2','@)BNDES').
clause_of('c088_2025_et_00206','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',206,'@)BNDES').
et_source_item('et_ocs_088_2025',206,'pagina_38').
et_source_location('et_ocs_088_2025',206,pages([38])).
et_specification('et_ocs_088_2025',206,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00206','et_ocs_088_2025',paragraphs([206])).
et_provenance_page('c088_2025_et_00206','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00206','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00207','ET 4.3.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00207','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',207,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',207,'pagina_38').
et_source_location('et_ocs_088_2025',207,pages([38])).
et_specification('et_ocs_088_2025',207,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00207','et_ocs_088_2025',paragraphs([207])).
et_provenance_page('c088_2025_et_00207','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00207','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00208','ET 4.3.2','Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 7.1.').
clause_of('c088_2025_et_00208','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',208,'Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 7.1.').
et_source_item('et_ocs_088_2025',208,'pagina_38').
et_source_location('et_ocs_088_2025',208,pages([38])).
et_specification('et_ocs_088_2025',208,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES — ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 7.1.').
et_provenance('c088_2025_et_00208','et_ocs_088_2025',paragraphs([208])).
et_provenance_page('c088_2025_et_00208','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00208','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00209','ET 4.3.2','O objetivo dos Niveis Minimos de Servico a serem atingidos pela CONTRATADA no periodo de cobertura mensal é 0 de atender 95% (noventa e cinco por cento) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagdes sobre o andamento dos chamados').
clause_of('c088_2025_et_00209','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',209,'O objetivo dos Niveis Minimos de Servico a serem atingidos pela CONTRATADA no periodo de cobertura mensal é 0 de atender 95% (noventa e cinco por cento) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagdes sobre o andamento dos chamados').
et_source_item('et_ocs_088_2025',209,'pagina_38').
et_source_location('et_ocs_088_2025',209,pages([38])).
et_specification('et_ocs_088_2025',209,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O objetivo dos Niveis Minimos de Servico a serem atingidos pela CONTRATADA no periodo de cobertura mensal é 0 de atender 95% (noventa e cinco por cento) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagdes sobre o andamento dos chamados').
et_provenance('c088_2025_et_00209','et_ocs_088_2025',paragraphs([209])).
et_provenance_page('c088_2025_et_00209','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00209','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00210','ET 4.3.2','através da central de atendimento IBM.').
clause_of('c088_2025_et_00210','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',210,'através da central de atendimento IBM.').
et_source_item('et_ocs_088_2025',210,'pagina_38').
et_source_location('et_ocs_088_2025',210,pages([38])).
et_specification('et_ocs_088_2025',210,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','através da central de atendimento IBM.').
et_provenance('c088_2025_et_00210','et_ocs_088_2025',paragraphs([210])).
et_provenance_page('c088_2025_et_00210','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00210','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00211','ET 4.3.2','Uma vez que os servicos serdo prestados em regime ininterrupto, os tempos de solugdo serao computados normalmente, mesmo fora do horario comercial (compreendido entre 9h e 18h) e em fins de semana e feriados. O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecimento do instante de resolugao do problema é realizado pelo BNDES apos analise do relatorio do técnico da Contratada que realizar a intervengdo no equipamento. Entende-se como resolugdo do problema a correcdo do defeito ou a implementacgdo de solugdo de contorno para o retorno dos equipamentos a').
clause_of('c088_2025_et_00211','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',211,'Uma vez que os servicos serdo prestados em regime ininterrupto, os tempos de solugdo serao computados normalmente, mesmo fora do horario comercial (compreendido entre 9h e 18h) e em fins de semana e feriados. O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecimento do instante de resolugao do problema é realizado pelo BNDES apos analise do relatorio do técnico da Contratada que realizar a intervengdo no equipamento. Entende-se como resolugdo do problema a correcdo do defeito ou a implementacgdo de solugdo de contorno para o retorno dos equipamentos a').
et_source_item('et_ocs_088_2025',211,'pagina_38').
et_source_location('et_ocs_088_2025',211,pages([38])).
et_specification('et_ocs_088_2025',211,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Uma vez que os servicos serdo prestados em regime ininterrupto, os tempos de solugdo serao computados normalmente, mesmo fora do horario comercial (compreendido entre 9h e 18h) e em fins de semana e feriados. O atendimento dos chamados técnicos deve ser considerado resolvido somente quando o problema que ensejou a abertura do chamado for resolvido. O estabelecimento do instante de resolugao do problema é realizado pelo BNDES apos analise do relatorio do técnico da Contratada que realizar a intervengdo no equipamento. Entende-se como resolugdo do problema a correcdo do defeito ou a implementacgdo de solugdo de contorno para o retorno dos equipamentos a').
et_provenance('c088_2025_et_00211','et_ocs_088_2025',paragraphs([211])).
et_provenance_page('c088_2025_et_00211','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00211','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00212','ET 4.3.2','operacdo.').
clause_of('c088_2025_et_00212','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',212,'operacdo.').
et_source_item('et_ocs_088_2025',212,'pagina_38').
et_source_location('et_ocs_088_2025',212,pages([38])).
et_specification('et_ocs_088_2025',212,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','operacdo.').
et_provenance('c088_2025_et_00212','et_ocs_088_2025',paragraphs([212])).
et_provenance_page('c088_2025_et_00212','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00212','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00213','ET 4.3.2','O intervalo de tempo em que o chamado técnico ficar dependendo exclusivamente de acdes do BNDES, tais como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informagées, nao sera considerado no tempo para resolucdo do chamado para efeito de avaliacdo dos').
clause_of('c088_2025_et_00213','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',213,'O intervalo de tempo em que o chamado técnico ficar dependendo exclusivamente de acdes do BNDES, tais como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informagées, nao sera considerado no tempo para resolucdo do chamado para efeito de avaliacdo dos').
et_source_item('et_ocs_088_2025',213,'pagina_38').
et_source_location('et_ocs_088_2025',213,pages([38])).
et_specification('et_ocs_088_2025',213,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O intervalo de tempo em que o chamado técnico ficar dependendo exclusivamente de acdes do BNDES, tais como alocacdo de colaborador para acompanhamento do procedimento ou fornecimento de informagées, nao sera considerado no tempo para resolucdo do chamado para efeito de avaliacdo dos').
et_provenance('c088_2025_et_00213','et_ocs_088_2025',paragraphs([213])).
et_provenance_page('c088_2025_et_00213','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00213','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00214','ET 4.3.2','niveis de servico. Para o servigo de manutencado dos Mainframes:').
clause_of('c088_2025_et_00214','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',214,'niveis de servico. Para o servigo de manutencado dos Mainframes:').
et_source_item('et_ocs_088_2025',214,'pagina_38').
et_source_location('et_ocs_088_2025',214,pages([38])).
et_specification('et_ocs_088_2025',214,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','niveis de servico. Para o servigo de manutencado dos Mainframes:').
et_provenance('c088_2025_et_00214','et_ocs_088_2025',paragraphs([214])).
et_provenance_page('c088_2025_et_00214','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00214','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00215','ET 4.3.2','O atendimento dos chamados técnicos com severidade Critica ou Alta deve ser obrigatoriamente presencial (on-site) e o inicio do atendimento é considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
clause_of('c088_2025_et_00215','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',215,'O atendimento dos chamados técnicos com severidade Critica ou Alta deve ser obrigatoriamente presencial (on-site) e o inicio do atendimento é considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
et_source_item('et_ocs_088_2025',215,'pagina_38').
et_source_location('et_ocs_088_2025',215,pages([38])).
et_specification('et_ocs_088_2025',215,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O atendimento dos chamados técnicos com severidade Critica ou Alta deve ser obrigatoriamente presencial (on-site) e o inicio do atendimento é considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
et_provenance('c088_2025_et_00215','et_ocs_088_2025',paragraphs([215])).
et_provenance_page('c088_2025_et_00215','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00215','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00216','ET 4.3.2','O atendimento dos chamados técnicos com severidade Média e Baixa pode ser realizado através do telefone ou e-mail quando nao for necessaria a realizagao de procedimentos presenciais. O inicio do atendimento é considerado no momento do contato efetuado pelo técnico da CONTRATADA.').
clause_of('c088_2025_et_00216','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',216,'O atendimento dos chamados técnicos com severidade Média e Baixa pode ser realizado através do telefone ou e-mail quando nao for necessaria a realizagao de procedimentos presenciais. O inicio do atendimento é considerado no momento do contato efetuado pelo técnico da CONTRATADA.').
et_source_item('et_ocs_088_2025',216,'pagina_38').
et_source_location('et_ocs_088_2025',216,pages([38])).
et_specification('et_ocs_088_2025',216,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O atendimento dos chamados técnicos com severidade Média e Baixa pode ser realizado através do telefone ou e-mail quando nao for necessaria a realizagao de procedimentos presenciais. O inicio do atendimento é considerado no momento do contato efetuado pelo técnico da CONTRATADA.').
et_provenance('c088_2025_et_00216','et_ocs_088_2025',paragraphs([216])).
et_provenance_page('c088_2025_et_00216','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00216','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00217','ET 4.3.2','O tempo necessario ao recebimento das pecas de reposi¢ado nao sera descontado do tempo para resolugdo do chamado, para efeito de avaliacdo dos niveis de').
clause_of('c088_2025_et_00217','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',217,'O tempo necessario ao recebimento das pecas de reposi¢ado nao sera descontado do tempo para resolugdo do chamado, para efeito de avaliacdo dos niveis de').
et_source_item('et_ocs_088_2025',217,'pagina_38').
et_source_location('et_ocs_088_2025',217,pages([38])).
et_specification('et_ocs_088_2025',217,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O tempo necessario ao recebimento das pecas de reposi¢ado nao sera descontado do tempo para resolugdo do chamado, para efeito de avaliacdo dos niveis de').
et_provenance('c088_2025_et_00217','et_ocs_088_2025',paragraphs([217])).
et_provenance_page('c088_2025_et_00217','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00217','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00218','ET 4.3.2','servico.').
clause_of('c088_2025_et_00218','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',218,'servico.').
et_source_item('et_ocs_088_2025',218,'pagina_38').
et_source_location('et_ocs_088_2025',218,pages([38])).
et_specification('et_ocs_088_2025',218,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','servico.').
et_provenance('c088_2025_et_00218','et_ocs_088_2025',paragraphs([218])).
et_provenance_page('c088_2025_et_00218','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00218','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00219','ET 4.3.2','A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados técnicos em quantidades superiores ao nivel de servigo acordado.').
clause_of('c088_2025_et_00219','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',219,'A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados técnicos em quantidades superiores ao nivel de servigo acordado.').
et_source_item('et_ocs_088_2025',219,'pagina_38').
et_source_location('et_ocs_088_2025',219,pages([38])).
et_specification('et_ocs_088_2025',219,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve atuar de forma preventiva para evitar a abertura de chamados técnicos em quantidades superiores ao nivel de servigo acordado.').
et_provenance('c088_2025_et_00219','et_ocs_088_2025',paragraphs([219])).
et_provenance_page('c088_2025_et_00219','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_et_00219','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00220','ET 4.3.2','@)BNDES').
clause_of('c088_2025_et_00220','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',220,'@)BNDES').
et_source_item('et_ocs_088_2025',220,'pagina_39').
et_source_location('et_ocs_088_2025',220,pages([39])).
et_specification('et_ocs_088_2025',220,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00220','et_ocs_088_2025',paragraphs([220])).
et_provenance_page('c088_2025_et_00220','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00220','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00221','ET 4.3.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00221','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',221,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',221,'pagina_39').
et_source_location('et_ocs_088_2025',221,pages([39])).
et_specification('et_ocs_088_2025',221,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00221','et_ocs_088_2025',paragraphs([221])).
et_provenance_page('c088_2025_et_00221','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00221','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00222','ET 4.3.2','A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamento de chamados técnicos, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana.').
clause_of('c088_2025_et_00222','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',222,'A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamento de chamados técnicos, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana.').
et_source_item('et_ocs_088_2025',222,'pagina_39').
et_source_location('et_ocs_088_2025',222,pages([39])).
et_specification('et_ocs_088_2025',222,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve disponibilizar portal e atendimento telefénico para abertura e acompanhamento de chamados técnicos, em regime de 24 horas por sete dias (24 x 7), inclusive em feriados e finais de semana.').
et_provenance('c088_2025_et_00222','et_ocs_088_2025',paragraphs([222])).
et_provenance_page('c088_2025_et_00222','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00222','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00223','ET 4.3.2','A CONTRATADA deve apresentar relatério mensal, em formato eletrénico,').
clause_of('c088_2025_et_00223','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',223,'A CONTRATADA deve apresentar relatério mensal, em formato eletrénico,').
et_source_item('et_ocs_088_2025',223,'pagina_39').
et_source_location('et_ocs_088_2025',223,pages([39])).
et_specification('et_ocs_088_2025',223,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve apresentar relatério mensal, em formato eletrénico,').
et_provenance('c088_2025_et_00223','et_ocs_088_2025',paragraphs([223])).
et_provenance_page('c088_2025_et_00223','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00223','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00224','ET 4.3.2','contendo as seguintes informagées para cada chamado técnico: a) Numero identificador do chamado técnico;').
clause_of('c088_2025_et_00224','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',224,'contendo as seguintes informagées para cada chamado técnico: a) Numero identificador do chamado técnico;').
et_source_item('et_ocs_088_2025',224,'pagina_39').
et_source_location('et_ocs_088_2025',224,pages([39])).
et_specification('et_ocs_088_2025',224,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','contendo as seguintes informagées para cada chamado técnico: a) Numero identificador do chamado técnico;').
et_provenance('c088_2025_et_00224','et_ocs_088_2025',paragraphs([224])).
et_provenance_page('c088_2025_et_00224','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00224','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00225','ET 4.3.2','b) Data e hora do inicio e do término do atendimento;').
clause_of('c088_2025_et_00225','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',225,'b) Data e hora do inicio e do término do atendimento;').
et_source_item('et_ocs_088_2025',225,'pagina_39').
et_source_location('et_ocs_088_2025',225,pages([39])).
et_specification('et_ocs_088_2025',225,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','b) Data e hora do inicio e do término do atendimento;').
et_provenance('c088_2025_et_00225','et_ocs_088_2025',paragraphs([225])).
et_provenance_page('c088_2025_et_00225','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00225','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00226','ET 4.3.2','c) Descrigado do defeito;').
clause_of('c088_2025_et_00226','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',226,'c) Descrigado do defeito;').
et_source_item('et_ocs_088_2025',226,'pagina_39').
et_source_location('et_ocs_088_2025',226,pages([39])).
et_specification('et_ocs_088_2025',226,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','c) Descrigado do defeito;').
et_provenance('c088_2025_et_00226','et_ocs_088_2025',paragraphs([226])).
et_provenance_page('c088_2025_et_00226','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00226','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00227','ET 4.3.2','d) Providéncias adotadas; e').
clause_of('c088_2025_et_00227','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',227,'d) Providéncias adotadas; e').
et_source_item('et_ocs_088_2025',227,'pagina_39').
et_source_location('et_ocs_088_2025',227,pages([39])).
et_specification('et_ocs_088_2025',227,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','d) Providéncias adotadas; e').
et_provenance('c088_2025_et_00227','et_ocs_088_2025',paragraphs([227])).
et_provenance_page('c088_2025_et_00227','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00227','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00228','ET 4.3.2','e) Tempo para resposta do inicial do chamado;').
clause_of('c088_2025_et_00228','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',228,'e) Tempo para resposta do inicial do chamado;').
et_source_item('et_ocs_088_2025',228,'pagina_39').
et_source_location('et_ocs_088_2025',228,pages([39])).
et_specification('et_ocs_088_2025',228,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','e) Tempo para resposta do inicial do chamado;').
et_provenance('c088_2025_et_00228','et_ocs_088_2025',paragraphs([228])).
et_provenance_page('c088_2025_et_00228','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00228','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00229','ET 4.3.2','f) Tempo para resolugdo do chamado, considerando apenas o tempo aferido').
clause_of('c088_2025_et_00229','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',229,'f) Tempo para resolugdo do chamado, considerando apenas o tempo aferido').
et_source_item('et_ocs_088_2025',229,'pagina_39').
et_source_location('et_ocs_088_2025',229,pages([39])).
et_specification('et_ocs_088_2025',229,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','f) Tempo para resolugdo do chamado, considerando apenas o tempo aferido').
et_provenance('c088_2025_et_00229','et_ocs_088_2025',paragraphs([229])).
et_provenance_page('c088_2025_et_00229','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00229','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00230','ET 4.3.2','para questGes de SLA.').
clause_of('c088_2025_et_00230','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',230,'para questGes de SLA.').
et_source_item('et_ocs_088_2025',230,'pagina_39').
et_source_location('et_ocs_088_2025',230,pages([39])).
et_specification('et_ocs_088_2025',230,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','para questGes de SLA.').
et_provenance('c088_2025_et_00230','et_ocs_088_2025',paragraphs([230])).
et_provenance_page('c088_2025_et_00230','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00230','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00231','ET 4.3.2','A CONTRATADA deve apresentar relatério mensal, em formato eletrénico,').
clause_of('c088_2025_et_00231','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',231,'A CONTRATADA deve apresentar relatério mensal, em formato eletrénico,').
et_source_item('et_ocs_088_2025',231,'pagina_39').
et_source_location('et_ocs_088_2025',231,pages([39])).
et_specification('et_ocs_088_2025',231,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve apresentar relatério mensal, em formato eletrénico,').
et_provenance('c088_2025_et_00231','et_ocs_088_2025',paragraphs([231])).
et_provenance_page('c088_2025_et_00231','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00231','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00232','ET 4.3.2','contendo as seguintes informagées:').
clause_of('c088_2025_et_00232','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',232,'contendo as seguintes informagées:').
et_source_item('et_ocs_088_2025',232,'pagina_39').
et_source_location('et_ocs_088_2025',232,pages([39])).
et_specification('et_ocs_088_2025',232,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','contendo as seguintes informagées:').
et_provenance('c088_2025_et_00232','et_ocs_088_2025',paragraphs([232])).
et_provenance_page('c088_2025_et_00232','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00232','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00233','ET 4.3.2','a) A medida de disponibilidade do equipamento objeto do servico de assisténcia técnica;').
clause_of('c088_2025_et_00233','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',233,'a) A medida de disponibilidade do equipamento objeto do servico de assisténcia técnica;').
et_source_item('et_ocs_088_2025',233,'pagina_39').
et_source_location('et_ocs_088_2025',233,pages([39])).
et_specification('et_ocs_088_2025',233,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','a) A medida de disponibilidade do equipamento objeto do servico de assisténcia técnica;').
et_provenance('c088_2025_et_00233','et_ocs_088_2025',paragraphs([233])).
et_provenance_page('c088_2025_et_00233','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00233','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00234','ET 4.3.2','b) A descrigdo resumida das intervengées corretivas e preventivas;').
clause_of('c088_2025_et_00234','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',234,'b) A descrigdo resumida das intervengées corretivas e preventivas;').
et_source_item('et_ocs_088_2025',234,'pagina_39').
et_source_location('et_ocs_088_2025',234,pages([39])).
et_specification('et_ocs_088_2025',234,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','b) A descrigdo resumida das intervengées corretivas e preventivas;').
et_provenance('c088_2025_et_00234','et_ocs_088_2025',paragraphs([234])).
et_provenance_page('c088_2025_et_00234','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00234','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00235','ET 4.3.2','AJUSTES DE PAGAMENTOS').
clause_of('c088_2025_et_00235','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',235,'AJUSTES DE PAGAMENTOS').
et_source_item('et_ocs_088_2025',235,'pagina_39').
et_source_location('et_ocs_088_2025',235,pages([39])).
et_specification('et_ocs_088_2025',235,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','AJUSTES DE PAGAMENTOS').
et_provenance('c088_2025_et_00235','et_ocs_088_2025',paragraphs([235])).
et_provenance_page('c088_2025_et_00235','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00235','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00236','ET 4.3.2','Na hipdtese de a CONTRATADA deixar de garantir o acordo nivel de servico previstos na secdo 6, ficara sujeita a aplicagdo de desconto na fatura mensal referente ao(s) servico(s) em que houve descumprimento, conforme os percentuais definidos a seguir:').
clause_of('c088_2025_et_00236','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',236,'Na hipdtese de a CONTRATADA deixar de garantir o acordo nivel de servico previstos na secdo 6, ficara sujeita a aplicagdo de desconto na fatura mensal referente ao(s) servico(s) em que houve descumprimento, conforme os percentuais definidos a seguir:').
et_source_item('et_ocs_088_2025',236,'pagina_39').
et_source_location('et_ocs_088_2025',236,pages([39])).
et_specification('et_ocs_088_2025',236,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Na hipdtese de a CONTRATADA deixar de garantir o acordo nivel de servico previstos na secdo 6, ficara sujeita a aplicagdo de desconto na fatura mensal referente ao(s) servico(s) em que houve descumprimento, conforme os percentuais definidos a seguir:').
et_provenance('c088_2025_et_00236','et_ocs_088_2025',paragraphs([236])).
et_provenance_page('c088_2025_et_00236','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00236','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00237','ET 4.3.2','Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias').
clause_of('c088_2025_et_00237','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',237,'Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias').
et_source_item('et_ocs_088_2025',237,'pagina_39').
et_source_location('et_ocs_088_2025',237,pages([39])).
et_specification('et_ocs_088_2025',237,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias').
et_provenance('c088_2025_et_00237','et_ocs_088_2025',paragraphs([237])).
et_provenance_page('c088_2025_et_00237','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00237','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00238','ET 4.3.2','Critica 3% por hora excedente 10% por ocorréncia excedente').
clause_of('c088_2025_et_00238','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',238,'Critica 3% por hora excedente 10% por ocorréncia excedente').
et_source_item('et_ocs_088_2025',238,'pagina_39').
et_source_location('et_ocs_088_2025',238,pages([39])).
et_specification('et_ocs_088_2025',238,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Critica 3% por hora excedente 10% por ocorréncia excedente').
et_provenance('c088_2025_et_00238','et_ocs_088_2025',paragraphs([238])).
et_provenance_page('c088_2025_et_00238','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00238','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00239','ET 4.3.2','Alta 2% por hora excedente 10% por ocorréncia excedente').
clause_of('c088_2025_et_00239','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',239,'Alta 2% por hora excedente 10% por ocorréncia excedente').
et_source_item('et_ocs_088_2025',239,'pagina_39').
et_source_location('et_ocs_088_2025',239,pages([39])).
et_specification('et_ocs_088_2025',239,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Alta 2% por hora excedente 10% por ocorréncia excedente').
et_provenance('c088_2025_et_00239','et_ocs_088_2025',paragraphs([239])).
et_provenance_page('c088_2025_et_00239','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00239','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00240','ET 4.3.2','Média 3% por dia util excedente 10% por ocorréncia excedente').
clause_of('c088_2025_et_00240','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',240,'Média 3% por dia util excedente 10% por ocorréncia excedente').
et_source_item('et_ocs_088_2025',240,'pagina_39').
et_source_location('et_ocs_088_2025',240,pages([39])).
et_specification('et_ocs_088_2025',240,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Média 3% por dia util excedente 10% por ocorréncia excedente').
et_provenance('c088_2025_et_00240','et_ocs_088_2025',paragraphs([240])).
et_provenance_page('c088_2025_et_00240','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00240','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00241','ET 4.3.2','Baixa 2% por dia util excedente -').
clause_of('c088_2025_et_00241','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',241,'Baixa 2% por dia util excedente -').
et_source_item('et_ocs_088_2025',241,'pagina_39').
et_source_location('et_ocs_088_2025',241,pages([39])).
et_specification('et_ocs_088_2025',241,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Baixa 2% por dia util excedente -').
et_provenance('c088_2025_et_00241','et_ocs_088_2025',paragraphs([241])).
et_provenance_page('c088_2025_et_00241','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00241','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00242','ET 4.3.2','Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima.').
clause_of('c088_2025_et_00242','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',242,'Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima.').
et_source_item('et_ocs_088_2025',242,'pagina_39').
et_source_location('et_ocs_088_2025',242,pages([39])).
et_specification('et_ocs_088_2025',242,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima.').
et_provenance('c088_2025_et_00242','et_ocs_088_2025',paragraphs([242])).
et_provenance_page('c088_2025_et_00242','et_ocs_088_2025',pages([39])).
et_clause_scope('c088_2025_et_00242','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00243','ET 4.3.2','@)BNDES').
clause_of('c088_2025_et_00243','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',243,'@)BNDES').
et_source_item('et_ocs_088_2025',243,'pagina_40').
et_source_location('et_ocs_088_2025',243,pages([40])).
et_specification('et_ocs_088_2025',243,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00243','et_ocs_088_2025',paragraphs([243])).
et_provenance_page('c088_2025_et_00243','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00243','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00244','ET 4.3.2','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00244','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',244,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',244,'pagina_40').
et_source_location('et_ocs_088_2025',244,pages([40])).
et_specification('et_ocs_088_2025',244,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00244','et_ocs_088_2025',paragraphs([244])).
et_provenance_page('c088_2025_et_00244','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00244','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00245','ET 4.3.2','Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c088_2025_et_00245','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',245,'Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_088_2025',245,'pagina_40').
et_source_location('et_ocs_088_2025',245,pages([40])).
et_specification('et_ocs_088_2025',245,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serdo aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c088_2025_et_00245','et_ocs_088_2025',paragraphs([245])).
et_provenance_page('c088_2025_et_00245','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00245','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00246','ET 4.3.2','Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO.').
clause_of('c088_2025_et_00246','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',246,'Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO.').
et_source_item('et_ocs_088_2025',246,'pagina_40').
et_source_location('et_ocs_088_2025',246,pages([40])).
et_specification('et_ocs_088_2025',246,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a Contratada podera incorrer nas demais penalidades previstas no CONTRATO.').
et_provenance('c088_2025_et_00246','et_ocs_088_2025',paragraphs([246])).
et_provenance_page('c088_2025_et_00246','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00246','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00247','ET 4.3.2','PENALIDADES').
clause_of('c088_2025_et_00247','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',247,'PENALIDADES').
et_source_item('et_ocs_088_2025',247,'pagina_40').
et_source_location('et_ocs_088_2025',247,pages([40])).
et_specification('et_ocs_088_2025',247,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','PENALIDADES').
et_provenance('c088_2025_et_00247','et_ocs_088_2025',paragraphs([247])).
et_provenance_page('c088_2025_et_00247','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00247','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00248','ET 4.3.2','Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo').
clause_of('c088_2025_et_00248','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',248,'Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo').
et_source_item('et_ocs_088_2025',248,'pagina_40').
et_source_location('et_ocs_088_2025',248,pages([40])).
et_specification('et_ocs_088_2025',248,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Em descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo').
et_provenance('c088_2025_et_00248','et_ocs_088_2025',paragraphs([248])).
et_provenance_page('c088_2025_et_00248','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00248','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00249','ET 4.3.2','justificado, a Contratada ficara sujeita as seguintes penalidades:').
clause_of('c088_2025_et_00249','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',249,'justificado, a Contratada ficara sujeita as seguintes penalidades:').
et_source_item('et_ocs_088_2025',249,'pagina_40').
et_source_location('et_ocs_088_2025',249,pages([40])).
et_specification('et_ocs_088_2025',249,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','justificado, a Contratada ficara sujeita as seguintes penalidades:').
et_provenance('c088_2025_et_00249','et_ocs_088_2025',paragraphs([249])).
et_provenance_page('c088_2025_et_00249','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00249','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00250','ET 8.1.1','8.1.1. Adverténcia;').
clause_of('c088_2025_et_00250','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',250,'8.1.1. Adverténcia;').
et_source_item('et_ocs_088_2025',250,'8.1.1').
et_source_location('et_ocs_088_2025',250,pages([40])).
et_specification('et_ocs_088_2025',250,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','8.1.1. Adverténcia;').
et_provenance('c088_2025_et_00250','et_ocs_088_2025',paragraphs([250])).
et_provenance_page('c088_2025_et_00250','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00250','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00251','ET 8.1.2','8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da').
clause_of('c088_2025_et_00251','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',251,'8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da').
et_source_item('et_ocs_088_2025',251,'8.1.2').
et_source_location('et_ocs_088_2025',251,pages([40])).
et_specification('et_ocs_088_2025',251,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','8.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da').
et_provenance('c088_2025_et_00251','et_ocs_088_2025',paragraphs([251])).
et_provenance_page('c088_2025_et_00251','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00251','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00252','ET 8.1.2','infragdo, incidente sobre o valor global do Contrato; e').
clause_of('c088_2025_et_00252','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',252,'infragdo, incidente sobre o valor global do Contrato; e').
et_source_item('et_ocs_088_2025',252,'pagina_40').
et_source_location('et_ocs_088_2025',252,pages([40])).
et_specification('et_ocs_088_2025',252,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','infragdo, incidente sobre o valor global do Contrato; e').
et_provenance('c088_2025_et_00252','et_ocs_088_2025',paragraphs([252])).
et_provenance_page('c088_2025_et_00252','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00252','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00253','ET 8.1.3','8.1.3. Suspensdo temporaria de participacdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infracdo cometida.').
clause_of('c088_2025_et_00253','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',253,'8.1.3. Suspensdo temporaria de participacdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infracdo cometida.').
et_source_item('et_ocs_088_2025',253,'8.1.3').
et_source_location('et_ocs_088_2025',253,pages([40])).
et_specification('et_ocs_088_2025',253,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','8.1.3. Suspensdo temporaria de participacdo em licitagdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razdo da natureza e gravidade da infracdo cometida.').
et_provenance('c088_2025_et_00253','et_ocs_088_2025',paragraphs([253])).
et_provenance_page('c088_2025_et_00253','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00253','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00254','ET 8.1.3','O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei.').
clause_of('c088_2025_et_00254','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',254,'O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei.').
et_source_item('et_ocs_088_2025',254,'pagina_40').
et_source_location('et_ocs_088_2025',254,pages([40])).
et_specification('et_ocs_088_2025',254,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a Contratada. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei.').
et_provenance('c088_2025_et_00254','et_ocs_088_2025',paragraphs([254])).
et_provenance_page('c088_2025_et_00254','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00254','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00255','ET 8.1.3','Em qualquer hipdotese de aplicagdo de sangdes sera assegurado a Contratada o').
clause_of('c088_2025_et_00255','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',255,'Em qualquer hipdotese de aplicagdo de sangdes sera assegurado a Contratada o').
et_source_item('et_ocs_088_2025',255,'pagina_40').
et_source_location('et_ocs_088_2025',255,pages([40])).
et_specification('et_ocs_088_2025',255,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Em qualquer hipdotese de aplicagdo de sangdes sera assegurado a Contratada o').
et_provenance('c088_2025_et_00255','et_ocs_088_2025',paragraphs([255])).
et_provenance_page('c088_2025_et_00255','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00255','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00256','ET 8.1.3','contraditdrio e a ampla defesa.').
clause_of('c088_2025_et_00256','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',256,'contraditdrio e a ampla defesa.').
et_source_item('et_ocs_088_2025',256,'pagina_40').
et_source_location('et_ocs_088_2025',256,pages([40])).
et_specification('et_ocs_088_2025',256,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','contraditdrio e a ampla defesa.').
et_provenance('c088_2025_et_00256','et_ocs_088_2025',paragraphs([256])).
et_provenance_page('c088_2025_et_00256','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00256','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00257','ET 8.1.3','O total das multas aplicadas nado podera exceder a 10% (dez por cento) do valor').
clause_of('c088_2025_et_00257','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',257,'O total das multas aplicadas nado podera exceder a 10% (dez por cento) do valor').
et_source_item('et_ocs_088_2025',257,'pagina_40').
et_source_location('et_ocs_088_2025',257,pages([40])).
et_specification('et_ocs_088_2025',257,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O total das multas aplicadas nado podera exceder a 10% (dez por cento) do valor').
et_provenance('c088_2025_et_00257','et_ocs_088_2025',paragraphs([257])).
et_provenance_page('c088_2025_et_00257','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00257','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00258','ET 8.1.3','global do contrato.').
clause_of('c088_2025_et_00258','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',258,'global do contrato.').
et_source_item('et_ocs_088_2025',258,'pagina_40').
et_source_location('et_ocs_088_2025',258,pages([40])).
et_specification('et_ocs_088_2025',258,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','global do contrato.').
et_provenance('c088_2025_et_00258','et_ocs_088_2025',paragraphs([258])).
et_provenance_page('c088_2025_et_00258','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00258','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00259','ET 8.1.3','A aplicagdo das sangdes previstas ndo impede a extingdo do Contrato pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido naquele instrumento.').
clause_of('c088_2025_et_00259','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',259,'A aplicagdo das sangdes previstas ndo impede a extingdo do Contrato pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_item('et_ocs_088_2025',259,'pagina_40').
et_source_location('et_ocs_088_2025',259,pages([40])).
et_specification('et_ocs_088_2025',259,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A aplicagdo das sangdes previstas ndo impede a extingdo do Contrato pelo BNDES, nas hipdteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_provenance('c088_2025_et_00259','et_ocs_088_2025',paragraphs([259])).
et_provenance_page('c088_2025_et_00259','et_ocs_088_2025',pages([40])).
et_clause_scope('c088_2025_et_00259','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00260','ET 8.1.3','@)BNDES').
clause_of('c088_2025_et_00260','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',260,'@)BNDES').
et_source_item('et_ocs_088_2025',260,'pagina_41').
et_source_location('et_ocs_088_2025',260,pages([41])).
et_specification('et_ocs_088_2025',260,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00260','et_ocs_088_2025',paragraphs([260])).
et_provenance_page('c088_2025_et_00260','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00260','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00261','ET 8.1.3','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00261','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',261,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',261,'pagina_41').
et_source_location('et_ocs_088_2025',261,pages([41])).
et_specification('et_ocs_088_2025',261,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00261','et_ocs_088_2025',paragraphs([261])).
et_provenance_page('c088_2025_et_00261','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00261','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00262','ET 8.1.3','DOCUMENTAGAO PARA ACEITAGAO DA PROPOSTA DE PREGO').
clause_of('c088_2025_et_00262','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',262,'DOCUMENTAGAO PARA ACEITAGAO DA PROPOSTA DE PREGO').
et_source_item('et_ocs_088_2025',262,'pagina_41').
et_source_location('et_ocs_088_2025',262,pages([41])).
et_specification('et_ocs_088_2025',262,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','DOCUMENTAGAO PARA ACEITAGAO DA PROPOSTA DE PREGO').
et_provenance('c088_2025_et_00262','et_ocs_088_2025',paragraphs([262])).
et_provenance_page('c088_2025_et_00262','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00262','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00263','ET 8.1.3','A CONTRATADA deve apresentar Planilha de Precos, conforme modelo').
clause_of('c088_2025_et_00263','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',263,'A CONTRATADA deve apresentar Planilha de Precos, conforme modelo').
et_source_item('et_ocs_088_2025',263,'pagina_41').
et_source_location('et_ocs_088_2025',263,pages([41])).
et_specification('et_ocs_088_2025',263,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A CONTRATADA deve apresentar Planilha de Precos, conforme modelo').
et_provenance('c088_2025_et_00263','et_ocs_088_2025',paragraphs([263])).
et_provenance_page('c088_2025_et_00263','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00263','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00264','ET 8.1.3','apresentado a seguir:').
clause_of('c088_2025_et_00264','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',264,'apresentado a seguir:').
et_source_item('et_ocs_088_2025',264,'pagina_41').
et_source_location('et_ocs_088_2025',264,pages([41])).
et_specification('et_ocs_088_2025',264,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','apresentado a seguir:').
et_provenance('c088_2025_et_00264','et_ocs_088_2025',paragraphs([264])).
et_provenance_page('c088_2025_et_00264','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00264','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00265','ET 8.1.3','Valor Meses Valor Total Mensal').
clause_of('c088_2025_et_00265','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',265,'Valor Meses Valor Total Mensal').
et_source_item('et_ocs_088_2025',265,'pagina_41').
et_source_location('et_ocs_088_2025',265,pages([41])).
et_specification('et_ocs_088_2025',265,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Valor Meses Valor Total Mensal').
et_provenance('c088_2025_et_00265','et_ocs_088_2025',paragraphs([265])).
et_provenance_page('c088_2025_et_00265','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00265','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00266','ET 8.1.3','Servigo de manutencao do Mainframe').
clause_of('c088_2025_et_00266','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',266,'Servigo de manutencao do Mainframe').
et_source_item('et_ocs_088_2025',266,'pagina_41').
et_source_location('et_ocs_088_2025',266,pages([41])).
et_specification('et_ocs_088_2025',266,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Servigo de manutencao do Mainframe').
et_provenance('c088_2025_et_00266','et_ocs_088_2025',paragraphs([266])).
et_provenance_page('c088_2025_et_00266','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00266','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00267','ET 8.1.3','(AO) 12 meses (A= 12 x AO) principal Servigo de manutencao do Mainframe').
clause_of('c088_2025_et_00267','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',267,'(AO) 12 meses (A= 12 x AO) principal Servigo de manutencao do Mainframe').
et_source_item('et_ocs_088_2025',267,'pagina_41').
et_source_location('et_ocs_088_2025',267,pages([41])).
et_specification('et_ocs_088_2025',267,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','(AO) 12 meses (A= 12 x AO) principal Servigo de manutencao do Mainframe').
et_provenance('c088_2025_et_00267','et_ocs_088_2025',paragraphs([267])).
et_provenance_page('c088_2025_et_00267','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00267','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00268','ET 8.1.3','(BO) 3 meses (B= 3x BO) de contingéncia Cessdo de uso de licenca do software').
clause_of('c088_2025_et_00268','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',268,'(BO) 3 meses (B= 3x BO) de contingéncia Cessdo de uso de licenca do software').
et_source_item('et_ocs_088_2025',268,'pagina_41').
et_source_location('et_ocs_088_2025',268,pages([41])).
et_specification('et_ocs_088_2025',268,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','(BO) 3 meses (B= 3x BO) de contingéncia Cessdo de uso de licenca do software').
et_provenance('c088_2025_et_00268','et_ocs_088_2025',paragraphs([268])).
et_provenance_page('c088_2025_et_00268','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00268','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00269','ET 8.1.3','(Co) 12 meses (C=12x CO) z/OS e componentes Cessdo de uso de licenca do software').
clause_of('c088_2025_et_00269','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',269,'(Co) 12 meses (C=12x CO) z/OS e componentes Cessdo de uso de licenca do software').
et_source_item('et_ocs_088_2025',269,'pagina_41').
et_source_location('et_ocs_088_2025',269,pages([41])).
et_specification('et_ocs_088_2025',269,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','(Co) 12 meses (C=12x CO) z/OS e componentes Cessdo de uso de licenca do software').
et_provenance('c088_2025_et_00269','et_ocs_088_2025',paragraphs([269])).
et_provenance_page('c088_2025_et_00269','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00269','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00270','ET 8.1.3','(DO) 12 meses (D=12x D0) COBOL Cessdo de uso de licenca do software').
clause_of('c088_2025_et_00270','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',270,'(DO) 12 meses (D=12x D0) COBOL Cessdo de uso de licenca do software').
et_source_item('et_ocs_088_2025',270,'pagina_41').
et_source_location('et_ocs_088_2025',270,pages([41])).
et_specification('et_ocs_088_2025',270,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','(DO) 12 meses (D=12x D0) COBOL Cessdo de uso de licenca do software').
et_provenance('c088_2025_et_00270','et_ocs_088_2025',paragraphs([270])).
et_provenance_page('c088_2025_et_00270','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00270','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00271','ET 8.1.3','(EO) 12 meses (E = 12 x £0) DITTO Servigo de suporte técnico para o').
clause_of('c088_2025_et_00271','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',271,'(EO) 12 meses (E = 12 x £0) DITTO Servigo de suporte técnico para o').
et_source_item('et_ocs_088_2025',271,'pagina_41').
et_source_location('et_ocs_088_2025',271,pages([41])).
et_specification('et_ocs_088_2025',271,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','(EO) 12 meses (E = 12 x £0) DITTO Servigo de suporte técnico para o').
et_provenance('c088_2025_et_00271','et_ocs_088_2025',paragraphs([271])).
et_provenance_page('c088_2025_et_00271','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00271','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00272','ET 8.1.3','(FO) 12 meses (F = 12x FO) software IWS Server Servico de telessuporte para os').
clause_of('c088_2025_et_00272','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',272,'(FO) 12 meses (F = 12x FO) software IWS Server Servico de telessuporte para os').
et_source_item('et_ocs_088_2025',272,'pagina_41').
et_source_location('et_ocs_088_2025',272,pages([41])).
et_specification('et_ocs_088_2025',272,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','(FO) 12 meses (F = 12x FO) software IWS Server Servico de telessuporte para os').
et_provenance('c088_2025_et_00272','et_ocs_088_2025',paragraphs([272])).
et_provenance_page('c088_2025_et_00272','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00272','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00273','ET 8.1.3','(GO) 12 meses (G =12x G0) softwares Valor Global (A+B+C+D+E+F+G)').
clause_of('c088_2025_et_00273','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',273,'(GO) 12 meses (G =12x G0) softwares Valor Global (A+B+C+D+E+F+G)').
et_source_item('et_ocs_088_2025',273,'pagina_41').
et_source_location('et_ocs_088_2025',273,pages([41])).
et_specification('et_ocs_088_2025',273,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','(GO) 12 meses (G =12x G0) softwares Valor Global (A+B+C+D+E+F+G)').
et_provenance('c088_2025_et_00273','et_ocs_088_2025',paragraphs([273])).
et_provenance_page('c088_2025_et_00273','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00273','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00274','ET 8.1.3','Nos precos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a').
clause_of('c088_2025_et_00274','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',274,'Nos precos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a').
et_source_item('et_ocs_088_2025',274,'pagina_41').
et_source_location('et_ocs_088_2025',274,pages([41])).
et_specification('et_ocs_088_2025',274,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Nos precos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessdarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a').
et_provenance('c088_2025_et_00274','et_ocs_088_2025',paragraphs([274])).
et_provenance_page('c088_2025_et_00274','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00274','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00275','ET 8.1.3','prestacdo dos servicos.').
clause_of('c088_2025_et_00275','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',275,'prestacdo dos servicos.').
et_source_item('et_ocs_088_2025',275,'pagina_41').
et_source_location('et_ocs_088_2025',275,pages([41])).
et_specification('et_ocs_088_2025',275,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','prestacdo dos servicos.').
et_provenance('c088_2025_et_00275','et_ocs_088_2025',paragraphs([275])).
et_provenance_page('c088_2025_et_00275','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00275','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00276','ET 8.1.3','A Proposta de Preco devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os').
clause_of('c088_2025_et_00276','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',276,'A Proposta de Preco devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os').
et_source_item('et_ocs_088_2025',276,'pagina_41').
et_source_location('et_ocs_088_2025',276,pages([41])).
et_specification('et_ocs_088_2025',276,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A Proposta de Preco devera ser redigida em lingua portuguesa, salvo quanto as express6es técnicas de uso corrente, com clareza, sem emendas, rasuras ou entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condicdo que induza o julgamento a ter mais de um resultado, com todos os').
et_provenance('c088_2025_et_00276','et_ocs_088_2025',paragraphs([276])).
et_provenance_page('c088_2025_et_00276','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00276','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00277','ET 8.1.3','precos expressos em Reais (RS).').
clause_of('c088_2025_et_00277','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',277,'precos expressos em Reais (RS).').
et_source_item('et_ocs_088_2025',277,'pagina_41').
et_source_location('et_ocs_088_2025',277,pages([41])).
et_specification('et_ocs_088_2025',277,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','precos expressos em Reais (RS).').
et_provenance('c088_2025_et_00277','et_ocs_088_2025',paragraphs([277])).
et_provenance_page('c088_2025_et_00277','et_ocs_088_2025',pages([41])).
et_clause_scope('c088_2025_et_00277','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00278','ET 8.1.3','@)BNDES').
clause_of('c088_2025_et_00278','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',278,'@)BNDES').
et_source_item('et_ocs_088_2025',278,'pagina_42').
et_source_location('et_ocs_088_2025',278,pages([42])).
et_specification('et_ocs_088_2025',278,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','@)BNDES').
et_provenance('c088_2025_et_00278','et_ocs_088_2025',paragraphs([278])).
et_provenance_page('c088_2025_et_00278','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00278','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00279','ET 8.1.3','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
clause_of('c088_2025_et_00279','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',279,'Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_source_item('et_ocs_088_2025',279,'pagina_42').
et_source_location('et_ocs_088_2025',279,pages([42])).
et_specification('et_ocs_088_2025',279,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Classificaco: Documento Ostensivo (Lei n* 18.303/2016)').
et_provenance('c088_2025_et_00279','et_ocs_088_2025',paragraphs([279])).
et_provenance_page('c088_2025_et_00279','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00279','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00280','ET 8.1.3','OBRIGAGOES ESPECIAIS DA CONTRATADA').
clause_of('c088_2025_et_00280','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',280,'OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_088_2025',280,'pagina_42').
et_source_location('et_ocs_088_2025',280,pages([42])).
et_specification('et_ocs_088_2025',280,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_provenance('c088_2025_et_00280','et_ocs_088_2025',paragraphs([280])).
et_provenance_page('c088_2025_et_00280','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00280','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00281','ET 8.1.3','Cabera a Contratada cumprir as disposic¢6es regulamentares pertinentes aos servigos a serem prestados, ficando ainda responsdavel, além de outras').
clause_of('c088_2025_et_00281','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',281,'Cabera a Contratada cumprir as disposic¢6es regulamentares pertinentes aos servigos a serem prestados, ficando ainda responsdavel, além de outras').
et_source_item('et_ocs_088_2025',281,'pagina_42').
et_source_location('et_ocs_088_2025',281,pages([42])).
et_specification('et_ocs_088_2025',281,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Cabera a Contratada cumprir as disposic¢6es regulamentares pertinentes aos servigos a serem prestados, ficando ainda responsdavel, além de outras').
et_provenance('c088_2025_et_00281','et_ocs_088_2025',paragraphs([281])).
et_provenance_page('c088_2025_et_00281','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00281','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00282','ET 8.1.3','obrigacgées estipuladas no contrato e neste Anexo, por:').
clause_of('c088_2025_et_00282','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',282,'obrigacgées estipuladas no contrato e neste Anexo, por:').
et_source_item('et_ocs_088_2025',282,'pagina_42').
et_source_location('et_ocs_088_2025',282,pages([42])).
et_specification('et_ocs_088_2025',282,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','obrigacgées estipuladas no contrato e neste Anexo, por:').
et_provenance('c088_2025_et_00282','et_ocs_088_2025',paragraphs([282])).
et_provenance_page('c088_2025_et_00282','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00282','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00283','ET 8.1.3','Informar ao BNDES sobre a publicagdéo de novas datas de descontinuacdo de servicos relacionados aos equipamentos e softwares componentes do objeto contratado e de suas atualizagdes pela fabricante, com no minimo de seis meses').
clause_of('c088_2025_et_00283','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',283,'Informar ao BNDES sobre a publicagdéo de novas datas de descontinuacdo de servicos relacionados aos equipamentos e softwares componentes do objeto contratado e de suas atualizagdes pela fabricante, com no minimo de seis meses').
et_source_item('et_ocs_088_2025',283,'pagina_42').
et_source_location('et_ocs_088_2025',283,pages([42])).
et_specification('et_ocs_088_2025',283,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','Informar ao BNDES sobre a publicagdéo de novas datas de descontinuacdo de servicos relacionados aos equipamentos e softwares componentes do objeto contratado e de suas atualizagdes pela fabricante, com no minimo de seis meses').
et_provenance('c088_2025_et_00283','et_ocs_088_2025',paragraphs([283])).
et_provenance_page('c088_2025_et_00283','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00283','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00284','ET 8.1.3','de antecedéncia.').
clause_of('c088_2025_et_00284','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',284,'de antecedéncia.').
et_source_item('et_ocs_088_2025',284,'pagina_42').
et_source_location('et_ocs_088_2025',284,pages([42])).
et_specification('et_ocs_088_2025',284,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','de antecedéncia.').
et_provenance('c088_2025_et_00284','et_ocs_088_2025',paragraphs([284])).
et_provenance_page('c088_2025_et_00284','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00284','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00285','ET 8.1.3','No inicio da prestagdo dos servicos, a Contratada devera designar um profissional responsavel pelo acompanhamento das solicitagées abertas pelo BNDES. Cabera a este profissional supervisionar os técnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuara como o preposto perante o BNDES para assuntos relativos a execucdo dos servigos contratados. A comunicagdo do BNDES com esse profissional sera realizada obrigatoriamente').
clause_of('c088_2025_et_00285','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',285,'No inicio da prestagdo dos servicos, a Contratada devera designar um profissional responsavel pelo acompanhamento das solicitagées abertas pelo BNDES. Cabera a este profissional supervisionar os técnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuara como o preposto perante o BNDES para assuntos relativos a execucdo dos servigos contratados. A comunicagdo do BNDES com esse profissional sera realizada obrigatoriamente').
et_source_item('et_ocs_088_2025',285,'pagina_42').
et_source_location('et_ocs_088_2025',285,pages([42])).
et_specification('et_ocs_088_2025',285,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','No inicio da prestagdo dos servicos, a Contratada devera designar um profissional responsavel pelo acompanhamento das solicitagées abertas pelo BNDES. Cabera a este profissional supervisionar os técnicos da Contratada que forem responsaveis pelo atendimento dos chamados abertos pelo BNDES, ressaltando-se que este mesmo profissional atuara como o preposto perante o BNDES para assuntos relativos a execucdo dos servigos contratados. A comunicagdo do BNDES com esse profissional sera realizada obrigatoriamente').
et_provenance('c088_2025_et_00285','et_ocs_088_2025',paragraphs([285])).
et_provenance_page('c088_2025_et_00285','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00285','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00286','ET 8.1.3','em portugués do Brasil.').
clause_of('c088_2025_et_00286','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',286,'em portugués do Brasil.').
et_source_item('et_ocs_088_2025',286,'pagina_42').
et_source_location('et_ocs_088_2025',286,pages([42])).
et_specification('et_ocs_088_2025',286,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','em portugués do Brasil.').
et_provenance('c088_2025_et_00286','et_ocs_088_2025',paragraphs([286])).
et_provenance_page('c088_2025_et_00286','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00286','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00287','ET 8.1.3','OBRIGAGOES ESPECIAIS DO BNDES').
clause_of('c088_2025_et_00287','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',287,'OBRIGAGOES ESPECIAIS DO BNDES').
et_source_item('et_ocs_088_2025',287,'pagina_42').
et_source_location('et_ocs_088_2025',287,pages([42])).
et_specification('et_ocs_088_2025',287,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','OBRIGAGOES ESPECIAIS DO BNDES').
et_provenance('c088_2025_et_00287','et_ocs_088_2025',paragraphs([287])).
et_provenance_page('c088_2025_et_00287','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00287','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00288','ET 8.1.3','O BNDES deve enviar a CONTRATADA, no inicio de cada més, 0 relatdorio de sub-').
clause_of('c088_2025_et_00288','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',288,'O BNDES deve enviar a CONTRATADA, no inicio de cada més, 0 relatdorio de sub-').
et_source_item('et_ocs_088_2025',288,'pagina_42').
et_source_location('et_ocs_088_2025',288,pages([42])).
et_specification('et_ocs_088_2025',288,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','O BNDES deve enviar a CONTRATADA, no inicio de cada més, 0 relatdorio de sub-').
et_provenance('c088_2025_et_00288','et_ocs_088_2025',paragraphs([288])).
et_provenance_page('c088_2025_et_00288','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00288','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00289','ET 8.1.3','capacidade do Mainframe em uso como principal.').
clause_of('c088_2025_et_00289','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',289,'capacidade do Mainframe em uso como principal.').
et_source_item('et_ocs_088_2025',289,'pagina_42').
et_source_location('et_ocs_088_2025',289,pages([42])).
et_specification('et_ocs_088_2025',289,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','capacidade do Mainframe em uso como principal.').
et_provenance('c088_2025_et_00289','et_ocs_088_2025',paragraphs([289])).
et_provenance_page('c088_2025_et_00289','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00289','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00290','ET 8.1.3','GARANTIA CONTRATUAL').
clause_of('c088_2025_et_00290','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',290,'GARANTIA CONTRATUAL').
et_source_item('et_ocs_088_2025',290,'pagina_42').
et_source_location('et_ocs_088_2025',290,pages([42])).
et_specification('et_ocs_088_2025',290,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','GARANTIA CONTRATUAL').
et_provenance('c088_2025_et_00290','et_ocs_088_2025',paragraphs([290])).
et_provenance_page('c088_2025_et_00290','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00290','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00291','ET 8.1.3','A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias uteis, prorrogavel por igual periodo, a critério do BNDES,').
clause_of('c088_2025_et_00291','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',291,'A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias uteis, prorrogavel por igual periodo, a critério do BNDES,').
et_source_item('et_ocs_088_2025',291,'pagina_42').
et_source_location('et_ocs_088_2025',291,pages([42])).
et_specification('et_ocs_088_2025',291,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','A Licitante vencedora devera prestar garantia contratual no valor equivalente a 5% sobre o valor total do contrato, na modalidade que vier a escolher, dentre as previstas no paragrafo primeiro do artigo 70, da Lei n° 13.303/2016, no prazo maximo de até 10 dias uteis, prorrogavel por igual periodo, a critério do BNDES,').
et_provenance('c088_2025_et_00291','et_ocs_088_2025',paragraphs([291])).
et_provenance_page('c088_2025_et_00291','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00291','general').
contract_clause('contrato_ocs_088_2025','c088_2025_et_00292','ET 8.1.3','contado a partir da convocacdo do BNDES.').
clause_of('c088_2025_et_00292','contrato_ocs_088_2025').
et_source_paragraph('et_ocs_088_2025',292,'contado a partir da convocacdo do BNDES.').
et_source_item('et_ocs_088_2025',292,'pagina_42').
et_source_location('et_ocs_088_2025',292,pages([42])).
et_specification('et_ocs_088_2025',292,'mainframe_hardware_maintenance_software_licensing_and_support','documented_item','contado a partir da convocacdo do BNDES.').
et_provenance('c088_2025_et_00292','et_ocs_088_2025',paragraphs([292])).
et_provenance_page('c088_2025_et_00292','et_ocs_088_2025',pages([42])).
et_clause_scope('c088_2025_et_00292','general').
et_document('et_ocs_088_2025','Contrato_OCS_088_2025.pdf','bdd7eb3a0ea53554bd6326cfcb7ec588aae65b20552b89126deb76baafeb2ad2').
et_document_for_contract('et_ocs_088_2025','contrato_ocs_088_2025').
et_document_pdf_pages('et_ocs_088_2025',[27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42]).
et_document_link('et_ocs_088_2025','contrato_ocs_088_2025','c088_2025_main_00004').
annex_document_status('contrato_ocs_088_2025',2,'contract_annex_document').
annex_source_unit('doc_ocs_088_2025',2,'page_43',[43],'@)BNDES Classificaco: Documento Ostensivo (Lei n* 18.303/2016) Unidade Gestora: AJIJULIC/GLIC3 ANEXO II —- PROPOSTA 43').
annex_source_unit('doc_ocs_088_2025',2,'page_44',[44],'Proposta Comercial para a Solucado de Software e Servicos Apresentada ao Cliente: Banco Nacional de Desenvolvimento Econémico e Social - BNDES Cédigo do Cliente: 052700 Endereco: Av. Republica do Chile, 100 — CEP: 20031-917 — Rio de Janeiro, RJ CNPJ: 33.657.248/0001-89 Pelo Representante de Vendas: Helio Rodrigo Alves da Silva Endereco de E-mail: heliors@br.ibm.com Data de Emisso da Proposta: 10/03/2025 Numero da Proposta: OO6KaQOO00NTYlelAH Esta Proposta esta condicionada ao aceite, por parte de V.S.as. dos termos e condic¢ées ora fornecidos, até 31/03/2025. A IBM poderd considerar a mesma rejeitada e, reserva-se o direito de recusd-la, dando-a por nao valida, caso a mesma seja devolvida assinada, apos a citada data.').
annex_source_unit('doc_ocs_088_2025',2,'page_45',[45],'IBM BRASIL - Industria, Maquinas e Servicos Ltda. Av. Pasteur, 138/146 - Rio de Janeiro - RJ CEP 22296-900 Tel.: (21) 2132-5252 Internet: WWW.1BM.COM.BR CNPJ:33.372.251/0001-56 IBM BRASIL - Industria, Maquinas e Servicos Ltda Rodovia SP-101 - Trecho Campinas - Monte Mor, Km9 - Hortolandia - SP CEP 13185-900 Tel.: (19)3887-7000 Internet: WWW.IBIM.COM.BR CNP4J: 33.372.251/0062-78 © International Business Machines Corporation 2025 Todos os Direitos Reservados. IBM Corporation O contetido desta Proposta destina-se exclusivamente a andlise do BNDES, nao sendo permitida a sua divulgacdo a qualquer pessoa nado envolvida no projeto a que esta se destina ou a terceiros, sem a autorizagao prévia da IBM Brasil - Industria Maquinas e Servicos Ltda. (IBM). Este documento é de propriedade da IBM, nao sendo permitido o uso, copia ou divulgacao do todo ou parte do seu contetido, para qualquer outro propdsito que nao o de avaliacdo desta Proposta, sem autoriza¢ao prévia e por escrito da IBM. Todas as premissas assumidas na elaboragdo desta Proposta sdo es- tritamente baseadas em informagées fornecidas pelo BNDES. Quaisquer alteragdes que venham a ser realizadas no contetdo das informagées fornecidas, bem como a emissdo / publicacgdo de quaisquer documentos que afetem direta ou indiretamente as premissas aqui referidas e defini- das, implicarao em revisdo, pela IBM, dos termos e condi¢ées aqui propostos. Salvo por imposicao legal, a informagao contida nesta Proposta nao deve ser divulgada fora da organizagdo do BNDES e nao pode ser duplicada, usada ou revelada, no todo ou em parte, para qualquer proposito que nao seja o de avaliagdo da mesma pelo BNDES, ficando entendido que se um contrato for celebrado pela IBM como resultado desta Proposta, o BNDES podera duplicar, usar ou divulgar a informagao conforme disposto no contrato. Esta restrigdo nao limita o direito do BNDES de usar a informacdo contida nesta Proposta quando tal informacao tiver sido obtida de outra fonte sem restri¢ao. Os precos citados aqui refletem os precos atuais da IBM a partir da data da cotacdo, para o mo- delo/configuragao aplicavel. Os Produtos IBM est&o sujeitos a descontinuac¢do mediante aviso sendo certo que alteracdes nas configuragdes dos produtos ou produtos descontinuados podem resultar em alteragées de precos. Este documento e todas as informacées aqui contidas sao fornecidos NO ESTADO, sem garantia, e nada aqui contido, total ou parcialmente, sera considerado como constitui¢do de garantia. As Ma- quinas IBM estao sujeitas as condi¢ées do Certificado de Garantia que acompanha a respectiva Maquina. Os Produtos de Programas IBM sdo fornecidos sob seus respectivos termos de licenga. AIBM nao efetua qualquer declaracgdo que seja a respeito do tratamento contabil do BNDES apli- cavel ao presente contrato e suas condi¢ées de financiamento. A IBM contabiliza a presente de acordo com padrées de contabilidade locais e de acordo com os padrées de contabilidade geral- mente aceitos dos EUA para propésitos de divulgacado de informacées em tal pais. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 2 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_46',[46],'Na IBM, a responsabilidade social é tratada como Cidadania Corporativa, ou seja, a empresa con- duz os seus processos de negocios de forma a produzir um impacto positivo na sociedade. A Cida- dania Corporativa é para a IBM um imperativo de negocio e faz parte de suas estratégias e opera- ¢6es. Para isso, alinha os negocios, valores sociais e interesse dos investidores com impactos am- bientais, sociais e econdmicos. AIBM tem a Cidadania Corporativa integrada aos negécios, passando por transparéncia e ética na forma de conduzi-los, praticas de Responsabilidade Social, departamentos que tratam de segu- ranga e meio ambiente, investimentos macicos em pesquisas para desenvolver produtos e proces- sos para melhorar o meio ambiente, praticas de recursos humanos considerando as necessidades e individualidades dos empregados, politicas de diversidade, processos de Compras com fornece- dores de minorias, relagdes com Governo discutindo melhorias na sociedade e relagdes com Insti- tuigdes de ensino ajudando a desenvolver as atuais e as futuras geracdes. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 3 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_47',[47],'Proposta de Software e Servicgos indice 1 ~Precos 11 1.2 1.3 1.4 1s 1.6 Prego Total do Projeto 1.1.1 Prego dos Produtos e Servicgos 1.1.2. Encargos Adicionais 1.1.3 Equilibrio Programagao de Faturamento Condi¢ées de Pagamento 1.3.1 Pagamento 1.3.2. Encargos Moratorios Tributos Reajuste do Prego dos Servicos Encargos por Cancelamento 2 Outros Termos e Condigées 2.1 2.2 2.3 2.4 Prazos Endereco de Faturamento dos Produtos e Servi¢os Endereco de Entrega dos Produtos e Servicos Propriedade e Risco de Perda 3 Termos Contratuais Anexo 1 - Proposta de SW - Encargos zMLC (Monthly License Charges) 14 Anexo 2 — Suplemento De Programas OTC IPLA e Subscrigao e Suporte (S&S) zSeries para Sub-Capacidade 36 Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 4 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_48',[48],'roposta de Software e Se 1 Precos 1.1 Prego Total do Projeto PRECO TOTAL ESTIMADO DO PROJETO: R$ 7.462.684,53 (sete milhdes, quatrocentos e ses- senta e dois mil, seiscentos e oitenta e quatro reais e cinquenta e trés centavos) Data-Base do Preco: 01/03/2025. 1.1.1 Prego dos Produtos e Servigos Descricao Valor Mensal Meses Valor Total see ISSO) DR c/n gz40coe) Prin | R$ 60.403,87 12 meses A=RS 724.846,44 se unpenes (904281 ain Bodocas) RS 33.829,91 3 meses B=RS$ 101.489,73 Cessdo de uso de licenga do software z/OS e RS 425.186,03 12 meses C= R$ 5,102.232,36 componentes Cess&o de uso de Menca do software CO- RS 33.456,11 12 meses D=R$ 401.473,32 Cessdo de uso de licenca do software DITTO RS 8.394,13 12 meses E=RS$ 100.729,56 Subscrigao e Suporte para o software IWS RS 22,898.83 12 meses F=274.785,96 Server Servico de telessuporte para os softwares RS 63.093,93 12 meses G = R$ 757.127,16 Valor Global RS 7.462.684,53 Os termos de proposta para a Cessao de uso de licenc¢a do software z/OS, COBO! e DITTO es- tao descritos no Anexo 1 - Proposta de SW - Encargos zMLC (Monthly License Charges), e para Subscri¢do e Suporte para o software IWS Server, estao descritos no Anexo 2 - Subscri- Gao e Suporte para o software IWS Server. 1.1.2 Encargos Adicionais Dependendo do Produto, Servigo ou circunstancias particulares, poderdo ser aplicados encar- gos adicionais, como por exemplo, despesas de viagem. Tais despesas compreendem: despe- sas com alimentagado, hospedagem, tempo de permanéncia na localidade, bem como trans- porte aéreo e terrestre, os quais serdo reembolsadas pelo Cliente mediante a apresentacao dos respectivos comprovantes e de faturamento complementar, e desde que a viagem tenha Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 5 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_49',[49],'‘oposta de Software e Servigos sido previamente solicitada e autorizada pelo Cliente. A estes encargos cobrados a titulo de reembolso de despesas, serdo adicionados todos os tributos incidentes ou que venham a in- cidir sobre tais faturamentos, em conformidade com a legislagao vigente. 1.1.3. Equilibrio As Partes se comprometem a rever o equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposigdo de um 6nus excessivo para qualquer uma delas, re- fletido nos valores e precos dos produtos e servicos objeto deste instrumento. Entre outros, considera-se caracterizado o 6nus excessivo quando o valor do Délar Norte Americano acu- mular uma varia¢ao positiva ou negativa igual ou superior a 5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior a emissdo do presente instrumento e o dia imedi- atamente anterior 4 data do faturamento. A variagado sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informa¢ées do Banco Central do Brasil (SISBACEN), transagado PTAX. Para efeitos de aplicacdo desta disposi¢ao, a Parte que se considerar em desequilibrio contratual deverd notificar a outra até o dia imediatamente an- terior 4 emissdo da fatura, apresentando as razGes que justifiquem seu pedido. Apos esta data, o desequilibrio contratual nado mais poderd ser invocado em relagao a fatura emitida. Fica estabelecido que as Partes terao até 30 (trinta) dias corridos, contados a partir da comu- nicac¢do formal de uma Parte, para chegarem ao acordo com relacao ao precos dos Produtos e/ou Servicos afetados. Findo o prazo acima citado, caso as Partes ndo tenham chegado a um acordo, fica facultado a qualquer das Partes a rescisdo deste instrumento, sendo que neste caso o CLIENTE devera pagar a IBM os Produtos entregues ou ja adquiridos pela IBM, os Ser- vigos prestados até a data da efetiva rescisdo, e eventuais dispéndios comprovadamente in- corridos pela IBM e que nao possam ser recuperados até a efetivacao da rescisdo. 1.2 Programagdo de Faturamento Valor do Preco devido ou % do Preco jo do Evento de Faturamento Servicos de Manutengo Itens A + B 100% (cem por cento) Mensal Software IBM Itens C+D+E+F 100% (cem por centos) Mensal Servicos de Telesuporte Item G 100% (cem por cento) Mensal 1.3 Condigées de Pagamento 1.3.1 Pagamento O pagamento dos encargos sera devido contra apresentacdo da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que sé havera incidéncia de encargos moratorios, caso o referido pagamento nao seja efeti- vado dentro dos prazos previstos no item Encargos Moratorios, abaixo. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 6 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_50',[50],'Proposta de Software e Servicgos Todos os pagamentos serdo feitos nos bancos autorizados ou a pessoa a quem a IBM conferir procuracao especifica. 1.3.2 Encargos Moratorios Os encargos moratérios, para os casos de encargos mensais, passarao a incidir a partir do primeiro dia do més seguinte em que o servigo foi prestado ou 30 (trinta) dias, contados da data de emissdo da NFF ou Fatura, inclusive, o que ocorrer por ultimo. Para outros encargos (de cardter ndo continuo), os encargos moratérios passar4o a incidir 30 (trinta) dias, contados da data de emissdo da NFF ou Fatura, inclusive. O nao pagamento de quaisquer valores devidos pelo Cliente nos periodos acima mencionados implicard na incidéncia dos seguintes encargos moratorios, até a data do efetivo pagamento: Corregdéo Monetaria com base na evolugdo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposi- ¢do legal ou, por qualquer outro motivo seja impossivel a sua utilizagéo, as Partes concordam na utilizagao do [Indice de Precos ao Consumidor da Fundacao Instituto de Pesquisas Econémicas (IPC-FIPE). Qs encargos moratorios constaraéo do documento de cobran¢a e deverdo ser pagos através desse documento enquanto a fatura permanecer em cobranga bancaria. Poderdo participar das atividades de execu¢Go do objeto da presente Proposta as seguintes filiais IBM: Inscrigao Esta- dual Localidade Endereco A Av. Gov. José Malcher, 815 SBU - SL11 Belém 33.372251/0103-80 ¢13 - Ed. Paladium Center - Nazaré PA | 66055-260 15.000.923-0 Belo Hort 33.372.251/0028-76 | Av: Alvares Cabral, 1741 2° andar MG | 30017-001 | 620.020.210.093 zonte Santo Agostinho SCN Quadra 04 bloco "B" n? 100 torre Brasilia 33.372.251/0100-38 wae pF | 70714-900 | 733.352.200.244 ‘A sala 701 = 102 Curitiba 33.372.251/0080-50 | AY Marechal Deodoro 747 toPAndar | pe | g0020-320 | 1.012.722.814 Rua Adolfo Melo, 35 sala 101/102 Cen- Floriandpolis | 33.372.251/0123-24 tro sc 88015-090 250.166.526 2 |. Fortaleza 33.372.251/0066-00 | AV: Santos Dumont 1789 2 andar Al ce | 60150-160 06.100.082-5 Rodovia SP - 101 —- Trecho Campinas - Hortolandia | 33.372.251/0062-78 Monte Mor - Km 09 sP 13185-900 | 748.000.503.112 Av. Constantino Nery, 4165 Ed.:Empire Manaus 33.372.251/0093-74 Center - 104 - Chapada AM | 69050-002 04106820-3 Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 7 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_51',[51],'Rua Washington Luiz, 820 - 5¢andar - Porto Alegre | 33.372.251/0069-44 eee doe Contre RS | 90010-460 960372741 Recife 33.372.251/0085-64 | Cais do Apolo, 222 130.e14%andar- | 46 |) sonsq.930 | 181.001.0001121-1 Bairro: Recife Rio de Janeiro | _33.372.251/0128-39 Av. Pasteur, 138/146 - Urca Ri__| 22290-903 81.213.534 Av. Tancredo Neves, 450 ~ Sala 3201 - 41.820- Salvador | 33.372.251/0072-40 Bairro: Camtaho des Arvores BA Son 0.124.085 S80 Paulo | _33.372.251/0126-77 Rua Tutdia,1157 sp__| 04007-900 | 102.631.940.110 vee Av.Nossa Senhora da Penha, 1255 Sala Vitoria 33.372.251/0140-25 101/102. Senta Lista es | 29055-131 08126052-0 1.4 Tributos Os precos dos Servicos e/ou Produtos, objeto desta Proposta, incluem todos os tributos inci- dentes na data base, os quais sdo de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o Cliente que, caso ocorra alteragado quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto a forma de recolhimento, e/ou quanto a tributacao dos itens que integram o custo dos Servi- ¢os/ Produtos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decisao judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operagao, os precos contratados serdo alterados de forma a refletir a diminui¢ao ou o aumento efetivamente ocorrido. Da mesma forma, caso ocorra alteracdo do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de prestagdo dos Servicos, e/ou a alteracgdo da forma de comercializacdo dos Produtos e/ou Servicos, e/ou, ainda, a alteracdo da classificagao tributaria dos Servicos, os precgos contratados serdo alterados de forma a refletir o aumento ou a diminuicado efetiva da aliquota de tributos cabiveis. Nos contratos de servigos ndo devera ser deduzido do valor a pagar junto a IBM qualquer retencdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de reten¢do que de- vem ser observadas pelos Municipios na edigdo de regras de retencao de ISS. 1.5 Reajuste do Prego dos Servi¢os Os Precos/Encargos estabelecidos neste documento foram estabelecidos em 01 de marco de 2025 (“data base”) e serdo reajustados a cada 12 (doze) meses a partir da data de assinatura deste documento, com base na variagao do Indice de Precos ao Consumidor Amplo (IPCA) - do Instituto Brasileiro de Geografia e Estatistica (IBGE), ocorrida entre o més anterior a data base e o més anterior ao més em que o reajuste for aplicado. Caso o IPCA seja extinto, venha a se tornar inaplicavel em virtude de disposi¢do legal ou, por qualquer outro motivo, seja im- possivel a sua utilizagdo, as Partes concordam com a utilizag3o do Indice de Precgos ao Consu- midor da Fundagao Instituto de Pesquisas Econémicas (IPC-FIPE) e caso este também venha a ser extinto ou se torne por qualquer razdo inaplicavel, as Partes concordam com a utilizagéo Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 8 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_52',[52],'‘oposta de Software e Servigos de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Para servicos de manutencao, quando objeto desta Proposta, sero utilizados o indice Geral de Precos de Mercado, da Fundacao Gettlio Vargas (IGP-M/FGV) e o indice de Precos ao Con- sumidor Amplo do Instituto Brasileiro de Geografia e Estatistica IPCA (IBGE). O [ndice de Rea- juste ("IR") sera calculado pela média ponderada das variagdes dos indices estabelecidos neste pardgrafo, conforme a seguinte formula: IR = {55 % (cinqiienta e cinco por cento) da variagdo do IGP-M(FGV) + 45 % (quarenta e cinco por cento) da variacdo do IPCA(IBGE)}. Caso um ou ambos indices que integram o indice composto, mencionados neste paragrafo, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢do legal ou, por qualquer ou- tro motivo, seja impossivel a sua utilizagéo, as Partes concordam na utilizagdo de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisi- tivo da moeda, dentre os legalmente aplicaveis. Caso, durante a vigéncia da presente Proposta, em decorréncia de alteracdo na legislagao vi- gente, venha a ser possivel o reajuste dos precos em periodicidade inferior a 12 (doze) meses, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, mantidas as demais condi¢des previstas nesta Proposta. Extin¢ao dos indices: Caso um ou ambos os indices que integram o indice composto, sejam extintos, venham a se tornar inaplicaveis em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impos- sivel a sua utilizagdo, as Partes concordam na utilizagdo de indice de reconhecida idoneidade e abrangéncia nacional, que reflita de maneira mais acurada a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. 1.6 Encargos por Cancelamento Para Servicos de Manutencao com pagamento Mensal (**ou Trimestral) No caso dos Servigos de Manutencao o Cliente podera rescindir os Servigos para um ou mais produtos cobertos por este documento, com aviso prévio e por escrito de 30 (trinta) dias, sem 6nus, depois dele(s) ter(em) estado sob cobertura deste documento ou de outro Contrato de Servigos IBM equivalente por pelo menos 12 (doze) meses. Ocorrendo a rescisdo em menos de 12 (doze) meses, o Cliente concorda em pagar um encargo por cancelamento correspon- dente a 3 (trés) vezes o Prego Mensal de Servigos de Manutengao em vigor correspondente a(os) produtos(s) em questdo constante(s) na relagdo de produtos. Tal encargo devera ser pago dentro de 30 (trinta) dias corridos da data de emissao da fatura. O Cliente nao incorrera neste encargo por cancelamento caso venha, de fato, tirar o(s) produto(s) de uso produtivo dentro da sua Empresa. A IBM podera rescindir o Servigo de Manutencao para um produto com aviso prévio e por escrito de 30 (trinta) dias, desde que o produto tenha estado sob cobertura deste documento por pelo menos 12 (doze) meses. Para Servicos de Telesuporte com pagamento Mensal Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 9 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_53',[53],'Proposta de Software e Servicgos Qualquer das Partes poderd rescindir imotivadamente os Servicos de Suporte Remoto a SW sob Descritivo apds 0 122 (décimo - segundo) més de vigéncia, desde que comunique a sua decisdo de rescindir, por escrito 4 outra parte, com pelo menos um més de antecedéncia; Se o Cliente decidir cancelar os Servigos de Suporte Remoto a SW antes do término de 12 (doze) meses, devera pagar a IBM: 1) 0 valor dos servicos prestados até a efetiva rescisdo; 2) multa de 25% (vinte e cinco por cento) da diferenga entre o valor dos encargos relativos aos Servigos de Suporte Remoto a SW menos os encargos efetivamente pagos / recebidos até a solicitagdo do cancelamento. Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 10 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_54',[54],'roposta de Software e Se 2 Outros Termos e Condigdes 2.1 Prazos Data de Entrega dos Produtos solicitado pelo Cliente: Imediatamente apds assinatura do contrato/emissdo da ordem de compra, mediante disponibilidade do(s) equipamento(s)". Prazo Estimado de Entrega da IBM: A IBM envidarda esforcos para atender os prazos solicita- dos pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relacdo a previsdo de entrega. Em relacao a Programas que a IBM fornece ao Cliente por meio de midia (forma tangivel), a IBM tera cumprido suas obrigagdes de remessa e envio mediante a entrega destes a transportadora designada pela IBM, salvo se acordado diversamente por escrito entre o Cliente e a IBM. O Prazo de Entrega é estimado e estara sujeito a disponibilidade do produto junto ao fabri- cante. Prazo de licenciamento do Software: 12 meses Prazo de Servicos de Manutengao: Em até 12 (doze) meses. 2.2 Enderego de Faturamento dos Produtos e Servigos Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Endereco: Av. Republica do Chile, 100 — CEP: 20031-917 — Rio de Janeiro, RJ 2.3 Enderego de Entrega dos Produtos e Servi¢os Cédigo do cliente: 052700 CNPJ: 33.657.248/0001-89 Endereco: Av. Republica do Chile, 100 — CEP: 20031-917 — Rio de Janeiro, RJ 2.4 Propriedade e Risco de Perda A propriedade de cada Maquina sera transferida da IBM ao CLIENTE ou, se o CLIENTE preferir, seu arrendador, apos o pagamento de todos os valores devidos. Com relagdo a um dispositivo, conversao ou atualizagdo das maquinas, a propriedade da(s) nova(s) pega(s) sera transferida ao CLIENTE quando a IBM tiver recebido todos os valores devidos. O CLIENTE declara-se ciente de que as pecas removidas deverdo ser devolvidas a IBM para descarte adequado, cabendo ao CLIENTE a emissdo do documento fiscal de transito das refe- ridas pegas. Para cada Maquina, a IBM assume 0 risco de perda ou dano até o momento em que a IBMa entrega a transportadora por ela designada para envio ao Cliente ou ao local designado pelo Cliente. A partir da entrega a transportadora, o Cliente assume este risco. Cada Maquina sera objeto de seguro contratado e pago pela IBM, tendo como beneficiario o Cliente, com cober- tura até que a Maquina seja entregue ao Cliente ou no local por ele designado. Para qualquer hipdtese de perda ou dano, o Cliente devera i) notificar a IBM, por escrito, sobre a perda ou dano no prazo de 10 (dez) dias Uteis contados da data da entrega, e ii) seguir o procedimento de reclamacao aplicavel. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 11 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_55',[55],'‘oposta de Software e Servigos 3 Termos Contratuais Mediante a assinatura do presente Instrumento, o Cliente declara ter conhecimento dos ter- mos e condi¢ées do Contrato de Relacionamento com o Cliente, doravante denominado "Con- trato", aceitando que o mesmo fa¢a parte integrante do presente Instrumento como se nele estivesse transcrito. O Contrato se encontra registrado no sistema e-Sign sob o n. QP20190729222041, na sua versdo n. Z126-6548-BR-904-2019, que esta disponivel para con- sulta) no endereco da_Internet:https://www.ibm.com/easytools/runtime/prod/pu- blic/esign/Customer/download.wss?docid=63554&file=CRA_LEGAL+BR_Z126-6548-09-04- 2019-br-pt-br.pdf. O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicadveis sao aplicados a dados pessoais contidos no Contetido, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protecdo de dados identificadas em http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicdvel ao Servigo pode ser encontrado em: http://www- 03.ibm.com/software/sla/sladb.nsf/sla/dpa, Protecdo de Dados - O Anexo de Processamento de Dados (DPA em inglés) que pode ser visu- alizado em http://ibm.com/dpa e seu Suplemento_https://www.ibm.com/mysupport/s/arti- cle/support-privacy, aplicam-se e modificam o contrato anteriormente referenciado no caso e a medida em que o Regulamento Geral de Protecdo de Dados UE UE 2016/679 (GDPR) seja aplicavel aos Dados Pessoais do Cliente, conforme descrito no DPA. Todas as relagdes referentes ao objeto deste Instrumento, serao regidas Unica e exclusiva- mente pelos seus termos e condi¢des. Todo e qualquer Pedido ou Ordem de Compra ("Or- dem"), ou documento equivalente, emitido pelo Cliente, devera mencionar, explicitamente, o numero deste Instrumento e a emissdo dentro da validade do mesmo, sem o que a Ordem nao sera aceita pela IBM. Em caso de conflito, os termos e condigées deste Instrumento pre- valecerao sobre a Ordem. Quaisquer condicdes eventualmente existentes na referida Ordem que aqui nado tenham respaldo serdo consideradas sem efeito e nulas de pleno direito, nado gerando quaisquer obrigagées entre as Partes. Quaisquer sugestdes de alteracdo dos termos e condic¢ées deste Instrumento deverdo ser apresentados pelo Cliente através de contraproposta formal a IBM, antes da assinatura deste documento. A contraproposta devera ser negociada pelas Partes para e produzir qualquer efeito. Todas as Ordens enviados pelo Cliente a IBM antes da apreciacgdo da contraproposta serdo regidas pelos termos e condicées apresentados neste Instrumento. Esta Proposta, seus respectivos Anexos, Contratos e/ou Formularios referenciados na Clausula TERMOS CONTRATUAIS acima, e recebidos pelo Cliente, constituem o acordo completo rela- tivo a esta Proposta e substituem qualquer comunicagao prévia, verbal ou escrita, relativa ao objeto aqui especificado. A assinatura pelas Partes, desta Proposta, representa a plena e total aceitac¢do dos termos e condi¢ées constantes dos citados documentos. E, por estarem assim justas e contratadas, as Partes, através de seus representantes legais abaixo assinados, assinam o presente Instrumento em 2 (duas) vias, na presenga das teste- munhas abaixo firmadas. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 12 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_56',[56],'Proposta de Software e Servicgos de de IBM Brasil — Industria, Maquinas e Servicgos LTDA. e-Signed by Guilherme Salazar 2025-03-10 Por. Representante Legal Nome: CPF: Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 13 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_57',[57],'Proposta de Software e Servicgos Anexo 1 - Proposta de SW - Encargos zMLC (Monthly License Char- ges) Maquina Designada Tipo/Modelo 3907-NO3 8240C98 Encargos Continuos — Licenciamento Revere " Encargos DataSolictada ot ge Licenca/ Part Number Desericdo : Unitérios (R$) Totais (R$) ben a Referéncia (**) 5655103 DITTO/ESA for MVS 1 NC NC 07/03/2025 01/02/2025 “5001819 DITTO/ESA FOR MVS LICENSED | Ne Ne . ; FUN __awaxooos — |DITTO/ESA FORNNSHICENSED |g 8.394,13, 8.394,13 - - Total WO - : : 8.394,13 : - S655EC6 Enterprise COBOL 2/OSVé | 1 NC NC 07/03/2025 | 01/02/2025 _SO17RBR IBM Enterprise COBOL for z/OS] - NC NC : - _AAAB0127_—_‘| IBM Enterprise COBOL for 2/05] 1 5.064,79 5.064,79 : - _-AAAB0128 ‘| IBM Enterprise COBOL for 2/os | 14 208,50 2.919,00 : . —AAABO0129 IBM Enterprise COBOL for z/OS| 13 409,59 5.324,67 - : —AAABO0130 IBM Enterprise COBOL for z/OS| 15 647,91 9.718,65 - - __AAABO131 IBM Enterprise COBOL for z/OS| 42 104,29 4.380,18 - : —AAAB0132 IBM Enterprise COBOL for z/OS| 58 104,29 6.048,82 - - Total SWO - - - 33.456,11 - - 5655Z0S 2/0S3 1 NC NC 07/03/2025 | 01/02/2025 _S018NKS 2/OS V3 DFSORT - NC NC - - _60000F2R 2/OS V3 DFSORT 1 1.977,75 1.977,75 - - _S018NL3 2/0S V3 Security Server : NC Nc - - _G0000H24 2/08 V3 Security Server | 13, 180,47 2.34611 - - _G0000H26 2/08 V3 Security Server | 58 150,35 8.720,30 : - _G0000H27 2/0S V3 Security Server 1 1.413,77 1.413,77 : . —G0000H29 z/OS V3 Security Server 14 180,47 2.526,58 - : _—G0000H2B 2/OS V3 Security Server 15 180,47 2.707,05, - - _G0000H2C z/OS V3 Security Server 42 150,35 6.314,70 - - Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 14 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_58',[58],'_SO18NKK 2/OS V3 Base - NC NC - - _GO000CLD 2/OS V3 Base 58 2.120,51 122.989,58 - - __G0000CLG 2/OS V3 Base 1 23.875,12 23.875,12 - - _G0000cL) 2/OS V3 Base 14 2.624,34 36.740,76 - - __GOOOOCLL 2/OS V3 Base 13 2.624,34 34,116,42 - - _GO000CLM 2/OS V3 Base 15 2.624,34 39.365,10 - - __GOOO0CLN 2/OS V3 Base 42 2.135,62 89.696,04 - - _SO18NKN 2/OS V3 DFSMS dsshsm - NC NC : - __g0000D4s 2/OS V3 DFSMS dsshsm 58 142,85 8.285,30 : - __G0000D4T 2/OS V3 DFSMS dsshsm 1 5.722,49 5.722,49 - - _Go000D4w 2/OS V3 DFSMS dsshsm 14 150,35 2.104,90 - - __Goo00D4y 2/OS V3 DFSMS dsshsm 13 150,35 1.95455 - - _G0000D50 2/OS V3 DFSMS dsshsm 15 150,35 2.255,25 - - 0000051 2/OS V3 DFSMS dsshsm 42 127,79 5.367,18 - - _S018NLO 2/OS V3 RMF - NC NC - - _.G0000GBT 2/OS V3 RMF 42 108,23 4.545,66 - - __G0000GBV z/OS V3 RMF 58 108,23 6.27734 - - _G00006BW 2/OS V3 RMF 1 1.127,97 1.127,97 - - _G0000GBx 2/OS V3 RMF 13 126,36 1.642,68 - - _G0000GBZ 2/OS V3 RMF 15 126,36 1.895,40 - - _G0000GC1 2/OS V3 RMF 14 126,36 1.769,04 : - _SO18NL2 2/OS V3 SDSF - NC NC - - _G00006X6 2/OS V3 SDSF 42 52,00 2.184,00 - : _.G00006X7 2/OS V3 SDSF 58 52,00 3.016,00 - - _G00006x8 2/OS V3 SDSF 1 2.064,99 2.064,99 - - _.G00006x9 2/OS V3 SDSF 13 52,00 676,00 - - _G00006XC 2/OS V3 SDSF 15 52,00 780,00 - - _G0000GXF 2/OS V3 SDSF 14 52,00 728,00 - - Total Swo : : - 425.186,03 - : Totais (R$) - - - 467.036,27 - : Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 15 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_59',[59],'Produtos sem encargos Prog./ Disp. sob Encargos Data Solicitada | Data de Licenga/ Part Descrigao Qtd. para Entrega | Referéncia Number Unitarios (R$) Totais (R$) “ oy 5655Z0S 2/083 1 NC NC 07/03/2025 01/02/2025 _SO18NKS 2/OS V3 DFSORT - NC NC - - _G0000F2) 2/OS V3 DFSORT 14 0,00 0,00 - - _GO000F2L 2/OS V3 DFSORT 13 0,00 0,00 - - _GO000F2N 2/OS V3 DFSORT 15 0,00 0,00 - : _.G0000F2P 2/OS V3 DFSORT 42 0,00 0,00 - - _G0000F2Q 2/OS V3 DFSORT 58 0,00 0,00 - - Total SWO - : - 0,00 - - Totais (RS) - - - 0,00 - - Proposta de Programas IBM Proposta de SW - Encargos zMLC (Monthly License Charges) A IBM, em resposta a sua solicitagdo, apresenta a presente proposta para o fornecimento de licengas de uso de software dos programas listados neste documento ("Programas"), segundo os termos a seguir expostos que deverdo pautar a emissdo do contrato pelo Cliente. Os Programas estado protegidos por direitos autorais, razdo pela qual sdo licenciados e nao vendidos. A propriedade nao é, assim, transferida ao Cliente, sendo que os encargos cobrados referem-se ao direito de uso dos softwares. Os programas somente podem ser usados na(s) maquina(s) para a(s) qual(is) o Cliente obteve a(s) licenga(s) e, portanto, fica o Cliente declara estar ciente de que nao pode sublicenciar, ceder ou transferir a(s) mesma(s), copiar e distribuir a terceiros, reverter a montagem ou a compilagao ou, de qualquer forma, traduzir os Programas. Encargos Os encargos dos Programas, informados na "Configuracao de Programas", ja incluem todas as despesas de producdo e envio, bem como os impostos que incidem sobre os mesmos. Condigdes de Pagamento Encargos Continuos AIBM faturara mensalmente os encargos continuos (definidos como aqueles devidos durante 0 prazo do contrato), cabendo ao Cliente paga-lo até o dia 5 (cinco) do més subseqiiente ao més em que o servico for prestado, ou em 30 (trinta) dias corridos da data de emissdo da fatura, inclusive, o que ocorrer por Ultimo. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 16 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_60',[60],'‘oposta de Software e Servigos Pagamento Os valores dos encargos deverdo ser pagos na data de vencimento da Nota Fiscal Fatura de Servicos (NFFS). Reajuste Na hipotese de prazos contratuais, incluindo renovacées, superiores a 24 (vinte e quatro) me- ses, as partes deverdo negociar reajuste especifico para o MLC com base no percentual infla- cionario acumulado dos 24 (vinte e quatro) meses antecedentes, de acordo com 0 indice ofi- cial estipulado, o qual devera ser formalizado por meio de aditivo contratual. Encargos de Licenca de Software zSeries Os encargos relativos aos programas executados em uma maquina IBM,devem ser pagos de acordo com os termos e condi¢ées do Anexo de Encargos de Licencgas para Capacidade Utili- zada (INTC-6516-10), abaixo. Relatérios de Sub-Capacidade (SCRT), conforme definigdo contida no INTC-6516-10, nao po- dem ser usados para efetuar novos pedidos ou descontinuagées de licengas, tampouco para mover as licencas entre maquinas, reportar ampliagdes de modelo de maquina ou ativar/de- sativar dispositivos de Programa. Qualquer alteracgado na configuracdo atual da maquina do Cliente e/ou nas licengas de Programa deve ser refletida em um Termo de Alteragao Contra- tual (Aditivo), ou mediante a celebragao de um novo Contrato, a ser assinado pelas partes, que indicara claramente os encargos revisados. Ambas as partes concordam que o aumento da capacidade da(s) maquina(s), por meio da aquisigdo de nova(s) maquina(s) ou ampliagdo de modelo(s) de maquina(s) ja instaladas, sera utilizado como base para a elaboragao do Termo de Alteragao Contratual (Aditivo) ou a cele- bracdo de um novo Contrato, concomitantemente com a celebracdo do Contrato de Compra e Venda de Maquinas. Os precos dos softwares MLC (Monthly License Charge) descritos no presente documento fo- ram calculados para utilizagdo exclusiva sob a familia/tipo de hardware(s) mencionada(s) na tabela "Maquina Designada". Caso o cliente opte por fazer upgrade de processadores dentro da mesma familia/tipo de hardware, por exemplo apenas aumentar o ntimero de processadores de um hardware z13 (tipo 2964), os precos de referéncia serao mantidos. Contudo, caso seja ativado um novo hardware de uma nova familia/tipo - por exemplo a substituicdo um 213 (tipo 2964) por um 214 (tipo 3906) - havendo o upgrade de familia/tipo, toda a tabela de preco de referéncia descrita no presente documento deveraser atualizada. Para os casos onde houver multiplos hardwares conectados através de um sysplex, haveraa necessidade de atualizacdo da tabela de precos referéncia somente quando ocorrer o upgrade para nova familia/tipo de todos hardwares participantes do sysplex. Caso o ambiente seja composto por diferentes familias/tipo de maquinas, o sysplex deverdseguir o os pregos de referéncia para ambientes mistos. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 17 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_61',[61],'‘oposta de Software e Servigos Os precos considerando a nova referéncia passardo a ser validos a partir do més subsequente a instalagao dos softwares no novo hardware comprovado através do relatério de consumo SCRT. Sem prejuizo do disposto acima, com base na elaboracgdo do Termo de Alteracdo Contratual (Aditivo) ou a celebracgao de um novo Contrato, o Cliente autoriza a IBM a faturar: a) efetu- ando qualquer aumento ou diminuicdo de capacidade conforme Relatorio de Sub-Capacidade, b) o produto reportado no relatério de sub-capacidade e nao licenciado para aquela maquina, de acordo com os termos e condi¢ées de licenciamento daquele produto contratado para ou- tra maquina. O Cliente concorda em pagar tais encargos revisados na forma prevista nesta Proposta. Relatorios de Sub-Capacidade que nao sejam enviados até a data considerada "data limite" (dia 9), resultarao no faturamento em funcdo da Capacidade Plena do Modelo Ldgico, tendo em vista a configuragdo da maquina do Cliente efetivamente em uso a época. Trata-se de uma regra mundial, prevista no link do Subcapacity Corner: http://www-03.ibm.com/sys- tems/z/resources/swprice/subcap/index.html, o qual delimita a data de envio do relatério SCRT como segundo dia do més, com tolerancia até 0 nono dia. Migracao entre versdes de produtos Os programas constantes dos Contratos/Aditivos anteriores, que tiveram suas novas versdes contratadas pelo presente Instrumento, se reportadas no Relatério de Sub-Capacidade (SCRT), apds assinatura deste, terdo sua cobran¢a efetuada conforme segue abaixo. Quando a nova versdo e a versdo antiga(s) sdo elegiveis para os pregos em Sub-Capacidade, a nova versdo sera cobrada pela combinacdo entre o pico simultaneo de MSUs de ambas as vers6es, como reportado no relatdério de Sub-Capacidade do cliente. Quando ambas as ver- s6es do produto estado em execugado, o SCRT vai reportar a combinagao corrente do pico de MSUs das duas versdes em uma linha contendo o nome do produto com um sufixo "(All)", por exemplo, "DB2 for z/OS (All)". Se apenas uma versao do produto érelatada pelo SCRT, entao, a nova versdo écobrada conforme o relatério de MSU’s da versdo reportada. Quando os encargos de Full-Capacidade se aplicam, os encargos para a nova versdo e a versdo antiga(s) sio baseados no valor de MSUs da capacidade total da Maquina e faturadas pelo preco da nova versdo a partir da data de licenciamento da nova versao. Quando o faturamento baseado na capacidade total da maquina se aplicar, a quantidade de MSUs para a nova versdo sera a correspondente a capacidade total da maquina. Novos programas contratados, estando o Cliente ja em sub-capacidade, serdo faturados da seguinte forma: a. més da instalagao (x-2) - nada sera faturado independente do dia que processou a instala- Gao. b. més seguinte a instalagdo (x-1) - sera faturado baseado na capacidade utilizada pelo z/OS. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 18 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_62',[62],'‘oposta de Software e Servigos c. dois meses apés a instalagdo em Cliente (x) - por ja estar em sub-capacidade, sera faturado baseado na quantidade de MSUs reportada no relatério enviado com os dados coletados no més x-2. Independente da data de desligamento do SW, os encargos serdo devidos até o Ultimo dia do més em que ocorre referido desligamento. Os produtos de encargos unicos, que ja tiverem sido pagos pelo Cliente em contratos anteri- ores, ndo serao devidos novamente, a menos que haja alguma diferenga com relagao a au- mento de capacidade, quando deverd ser faturada apenas a diferenga. Cancelamento de Produtos Para o cancelamento de produtos, a IBM ndo pratica pro-rata. Cancelamentos solicitados no més corrente serdo processados no més seguinte, quando nado havera cobran¢a do referido produto. Migracado de maquinas Durante uma migragdo entre maquinas, o cliente se compromete a enviar relatérios mensais (SCRT) de ambas as maquinas até a conclusdo da migracdo no prazo de um més calendario - dia 02 de um més atéo dia 01 do més seguinte (més calendario segundo os relatdrios SCRT). Durante esse periodo serdconsiderado o maior consumo entre os relatérios segundo os pre- Gos da maquina mais atualizada. Caso a migragado exceda o prazo de um més, o cliente sera cobrado por ambos os relatérios até a conclusdo da migracao. Caso o cliente utilize qualquer valor acima das MSUs contratadas,, devera haver o acerto de contas no prazo maximo de 30 dias para a cobranga adicional desse uso nao autorizado, apds envio da proposta IBM contemplando esta capacidade. Delivery A IBM no realiza entrega via midia fisica. O delivery dos produtos sera feito exclusivamente via Shopz. Suporte incluso no licenciamento zMLC Suporte remoto cobrindo busca de solucdo de defeito e busca de determinacao de problemas dos produtos MLC (licenga com pagamento mensal) de mainframe. O suporte telefénico esta disponivel através dos numeros (11) 3885-9966 (SP) ou 0800-728- 7378 (demais localidades) e na internet com abertura de um chamado eletrénico (ESR) no seguinte endereco: http://www.ibm.com/support/br/pt/ Horario de atendimento: 22 a 6afeira, em horario comercial (das 8h30m as 17h30m), exceto feriados, para duvidas ou problema; Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 19 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_63',[63],'‘oposta de Software e Servigos Diretrizes para Ambiente de Contingéncia e Disaster Recovery Classificagdes de Ambiente de Contingéncia (Backup) O Hardware por si s6 nao é classificado como backup, apenas os programas que rodam nele serao classificados numa das seguintes maneiras: COLD Maquina ligada contendo cépias dos programas que podem ser armazenadas para fins de backup no HW desde que os programas nao sejam inicializados ou executados. Nao havera custos de licenciamento p/ esta modalidade. WARM Maquina ligada contendo cdpias dos programas que podem ser hospedadas para fins de backup no HW, os programas podem ser inicializado contudo devem permanecer inativos sem autorizac3o para executar qualquer tipo de workload, NAO devendo haver duplexing, espe- lhamento de dados, atualizacgdo de arquivos, sincronizagdo de programas, dados e outros re- cursos e também a comunicagado com outras maquinas que estejam em produgao. Nao haverd custos de licenciamento p/ esta modalidade. HOT Maquina ligada contendo cépias dos programas podem ser hospedadas para fins de backup no HW e estas serem inicializadas e executarem workload, contudo deve ser aberto um pe- dido de licenciamento para os programas junto a IBM, podendo neste caso haver duplexing, espelhamento de dados, atualizacao de arquivos, sincronizagado de programas, dados e outros recursos e também a comunicagao com outras maquinas que estejam em producao. Havera custos de licenciamento p/ esta modalidade. Esta operacao suplementar dos programas pode se prolongar por um periodo determinado enquanto o HW de produgao se encontra inoperavel. Se este periodo se tornar excessivo (ex. 3 semanas), o cliente e a IBM devem rever a situagdo de Disaster Recovery (DR) do HW em questao. Para consulta temos os links: http://www-03.ibm.com/software/sla/sladb.nsf/pdf/poli- cies/Sfile/Feb-2003-ICA-backup.pdf oe também ° http://www-03.ibm.com/sof- tware/sla/sladb.nsf/pdf/policies/Sfile/Feb-2003-IPLA-backup.pdf Politica de testes de Ambiente de Contingéncia (Backup) Quanto aos Testes para Ambiente de Contingéncia, podem ser realizados simultaneamente em Maquina Designada em Producao. Os testes nao incluem Trabalho Produtivo, Desenvolvi- mento, Manutengao de Programa ou Teste de Programa. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 20 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_64',[64],'‘oposta de Software e Servigos Nao haverd custos para testes, havendo limitagdo de 1-3 testes por ano, cada um com 2-3 dias de durac¢do. Se mais ou mais testes forem necessdarios, sera necessaria regularizagdo contra- tual. Testes em CBU — Para CBU, o Cliente deve observar os termos e condigées estabelecidos no Contrato CBU que prevalecerao sobre os demais termos e condicées. Encargos Moratorios O nao pagamento de quaisquer valores devidos pelo Cliente nas datas acima mencionadas das NFF e Faturas Comerciais implicara a incidéncia dos seguintes encargos moratdrios, até a data do efetivo pagamento: . Correcdo Monetaria com base na evolucgdo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata die"; e . Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso Os encargos moratérios constardo do documento de cobranga e deverdo ser pagos através desse documento enquanto a fatura permanecer em cobran¢a bancaria. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposi¢ao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagdo, as Partes concordam na utili- zac&o do {ndice de Precos ao Consumidor da Fundaco Instituto de Pesquisas Econémicas (IPC-FIPE). Tabela de Encargos de Licenca por Capacidade Utilizada IBM Sistema z (Exhibit) - (INTC 6324- 11) 1. Sistemas Operacionais Elegiveis z/OS 5650-ZOS 2/OS 5694-A01 2/OS.e 5655-G52 (0 proprio z/OS.e nao é elegivel a WLC) 2/TPF 5748-115 (z/ TPF nao é elegivel para encargos agregados, e nao oferece suporte para a fungdo limitadora) 2. Maquinas Elegiveis Para informacgées de produto, consulte http://www.ibm.com/zseries/library/swpriceinfo/ 3. Dispositivos de Acoplamento Aplicaveis Facilidades Standalone de Acoplamento em um Sistema z, como listado na coluna de Maqui- nas da secdo Facilidades Standalone de Acoplamento em http://www.ibm.com/zseries/li- brary/swpriceinfo/ Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 21 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_65',[65],'roposta de Software e Se Sistemas de Maquinas z nas quais as LPARs podem ser configurados para atuar como Facili- dades de Acoplamento como listado em http://www.ibm.com/zseries/library/swpriceinfo/. Maquinas qualificadas sao designadas pelas letras "CF" na coluna Facilidade de Acoplamento. Ambos requerem que a Maquina esteja rodando com o cddigo de controle Facilidade de Aco- plamento. 4. Fungées de Habilitagao de Sistemas 1) Compartilhamento de Dados entre Aplicagées, incluindo: IMS TM com IMS DB ou DB2 CICS: com IMS DB ou DB2 ou VSAM RLS Compartilhamento de dados entre TSO e DB2 ADAPLEX+ (Um produto do Software AG) ORACLE7 Servidor Paralelo para MVS (Um produto da Oracle Corp.) CA-IDMS Rel 14.0 (Um produto de Computer Associates Corp) CA-Datacom Rel 9.0 (Um produto de Computer Associates Corp) 2) Implementagao de GRS Estrela 3) Checkpoint JES2 no Dispositivo de Acoplamento 4) Cache do banco de dados RACF 5) Processamento multisistemas SmartBatch 6) Recurso Genéricos VTAM 7) Sess6es Persistentes VTAM MULTINONE 8) Compartilhamento e chaveamento automatico de fitas 9) Log do sistema SYSLOG (OPERLOG) 10) Log do sistema LOGREC 11) Log do sistema Resource Recovery Services 12) Filas de mensagens compartilhadas WebSphere MQ 13) Filas de recall comuns HSM 14) Compartilhamento aprimorado de catalogo Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 22 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_66',[66],'roposta de Software e Se ANEXO DE ENCARGOS DE LICENCA POR CAPACIDADE UTILIZADA IBM Sistema z (INTC 6516- 10) 1. DEFINIGOES EWLC (Entry Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos Business Class (z10BC, z9BC, eServer zSeries z890 e z800). A modalidade EWLC permite aos clientes qualificados pagar sub-capacidade software IBM elegiveis com base na utilizagéo do LPAR ou LPARs onde esse produto é executado desde que estejam em um Sysplex Paralelo totalmente qualificado. WLC ou VWLC (Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos IBM System z rodando z/OS ou z/TPF no modo z/Arquitetura (64-bit). Sys- tem z10 EC, System z9 EC, eServer zSeries 990, e eServer zSeries 900 servidores podem ser precificados por subcapacidade, quando em um Sysplex Paralelo ou quando stand-alone. AWLC (Advanced Workload License Charges) — Modalidade de precificacao mensal utilizada para equipamentos IBM z13 (z13), IBM zEnterprise EC12 (zEC12), rodando z/OS ou z/TPF no modo z/Architecture (64-bit), quando stand alone, ou quando em um Sysplex Paralelo, ou em quando em z/TPF Loosely Coupled Complex. Os servidores IBM z13s (213s), IBM zEnterprise BC12 (zBC12) e IBM zEnterprise 114 (z114) podem ter AWLC quando em um z/OS ativamente acoplado Sysplex paralelo ou z / TPF Loosely Coupled Complex for composto inteiramente de sistemas z ou servidores mais recentes. AEWLC (Advanced Entry Workload License Charges) — Modalidade de precificagao mensal utilizada para equipamentos a IBM z13s (z13s), IBM zEnterprise BC12 (zBC12) e IBM zEnter- prise 114 (z114) rodando z/OS, z/TPF, ou z/VSE em z/Arquiteture (64-bit). Todos os produtos elegiveis para sub-capacidade serdo tarifados usando a métrica de precos do AEWLC, os res- tantes produtos elegiveis a ndo subcapacidade serdo tarifados utilizando a estrutura de pre- Gos Tiered EWLC (TWLC). O AEWLC é precificado quando as maquinas elegiveis estio em stand-alone, quando agregadas em Parallel Sysplex os pregos sido mensaurados pela métrica AWLC Capacidade de Utilizagdo de LPAR do Produto — A maior quantidade de MSUs utilizadas pelas partigdes ldgicas (“LPARs”) combinadas, nas quais um Programa da IBM sujeito aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC execute simultaneamente durante o Periodo de Relatério. A quantidade de MSUs é baseada em uma utilizagdo com média continua de quatro horas ("four-hour rolling average"). Capacidade de Utilizagdo do Produto — A maior quantidade de MSUs utilizadas simultanea- mente por todas as cépias de um Programa da IBM, que estejam executando na mesma Ma- quina Elegivel durante o Periodo de Relatdorio. A quantidade de MSUs é baseada em uma uti- lizagdo com média continua de quatro horas ("four-hour rolling average"). Familia de Sistema Operacional — Um sistema operacional da IBM e 0 middleware IBM que execute sob tal sistema operacional da IBM. Os sistemas operacionais aplicaveis da IBM sao 2/OS, z/TPF e z/VSE V4 ou superiores. LPAR Hospede - z/TPF ou z/OS, quando estiver executando sob z/VM. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 23 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_67',[67],'roposta de Software e Se Maquina Elegivel — Uma Maquina para a qual um Sistema Operacional Elegivel esta licenci- ado. As Maquinas Elegiveis estao especificadas acima, nas descrigdes das modalidades: VWLC/ WLC/ AWLC/ AEWLC/ EWLC MSUs - Milhdes de Unidades de Servicgo por hora; medida da capacidade da carga de trabalho de uma Maquina Elegivel. MSUs de Capacidade Total — A capacidade total de uma Maquina Elegivel. LPAR Nativo - z/TPF ou z/OS, quando n@o estiver executando sob z/VM. Periodo de Relatério — O periodo que comega no segundo dia de um més e termina no pri- meiro dia do més seguinte. Preco por Subcapacidade — Estabelecimento de encargos para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC com base em uma quantidade de MSUs inferior a quantidade total de MSUs de uma Maquina. Relatério de Subcapacidade — Um relatério gerado pelo SCRT para permitir que a IBM calcule o Prego por Subcapacidade dos Programas sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e /ou CMLC. O Cliente fica obrigado a enviar o relatério a IBM somente se o Prego por Subcapacidade estiver em vigor. SCRT — A versdo mais recente da Ferramenta de Relatérios de Subcapacidade da IBM (ou “IBM Sub Capacity Reporting Tool”) disponibilizada pela IBM. O SCRT analisa os dados dos Recursos de Gerenciamento do Sistema (“SMF” ou “System Management Facilities”), os dados do SCRT89 e outros dados, calculando a Capacidade de Utilizagdo de LPAR do Produto para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC. Sistema Operacional Elegivel — Um sistema operacional especificado na Segao "Demonstra- tivo AWLC", que execute na modalidade z/Architecture (64 bits) em uma Maquina Elegivel. 2. Encargos 1) Encargos por Fullcapacity: Quando o cliente opta por nao enviar os relatorios SCRT, ou quando nao se submete as regras de subcapacidade previamente acordadas, os encargos sdo um valor mensal fixo. 2) Encargos por Subcapacidade: a. Encargos mensais se baseiam na quantidade de MSUs que aparecem no Relatorio de Sub- Capacidade para o Programa na Maquina especificada durante o Periodo de Relatorio. Este valor corresponde a Capacidade de Utilizagdo da LPAR do Produto, ou, numa Maquina Elegivel nao particionada, precisa ser igual ao valor de MSUs a Capacidade Plena. Caso o Prego por Sub-Capacidade nao esteja em vigor, os encargos mensais se baseiam nas MSUs a Capacidade Plena; NOTA: Informacdo sobre o processo de faturamento da IBM, inclusive como determinar o Periodo de Relatorio aplicavel para os encargos de um determinado més, pode ser encontrada no web site "Canto de Sub-Capacidade", em http://www.ibm.com/zseries/swprice/subcap/; Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 24 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_68',[68],'roposta de Software e Se b. Novas licengas de Sistemas Operacionais sdo cobrados com base em MSUs a Capacidade Plena até que a IBM tenha processado o relatério de Sub-Capacidade inicial para aquele Sis- tema Operacional Elegivel naquela Maquina, disponibilizando a precificagdo por Sub-Capaci- dade. c. Os encargos iniciais mensais para novas licencgas de um sistema ndo-operacional sera base- ado nas MSUs do sistema operacional aplicavel. d. depois que a precificagao por Sub-Capacidade tiver comegado para um Sistema Operacional Elegivel em uma Maquina, se um Programa nao aparecer em um Relatdério de Sub-Capacidade subsequente ao encargo mensal inicial, ele sera cobrado com base no VWLC/ WLC/ AWLC/ AEWLC/ EWLC da quantidade minima de MSUs. e. se o Cliente decidir ter Precos de Sub-Capacidade para qualquer Programa IBM VWLC/ WLC/ AWLC/ AEWLC/ EWLC em uma Maquina Elegivel, entdéo ele deve ter Sub-Capacidade para todos os Programas VWLC/ WLC/ AWLC/ AEWLC/ EWLC IBM naquela Maquina Elegivel. f. Data em que o Cliente devera transmitir para a IBM os Relatorios de Sub-capacidade: Se- gundo dia do més, com tolerancia até 0 nono dia. g. O endereco de e-mail para transmissdo dos Relatdérios de Sub-Capacidade para a IBM é scrtrpt@us.ibm.com, maiores informagées verifique o seguinte Web site: http://www- 1.ibm.com/servers/eserver/zseries/swprice/scrt, h. Mensalmente todas as partigées que rodam z/OS devem ser reportadas. i. E necessdrio que o cliente guarde os registros SMF (70, 89), minimo de 95% para aceitacao. j. O cliente deve se comprometer a criar um processo para as rodadas mensais da SCRT, além de alocar de um ponto focal para gerenciar este processo. 3) Quando VWLC/ WLC/ AWLC/ AEWLC/ EWLC agregado se aplica a Programas IBM, os encar- gos agregados: a. esto disponiveis apenas para Programas IBM usados numa Maquina Elegivel num Sysplex Paralelo. b. baseiam-se na soma de MSUs nos Relatérios de Sub-Capacidade que o Cliente submete a IBM para cada copia de um Programa IBM instalada em Maquinas Elegiveis qualificadas num Sysplex Paralelo. Caso nao esteja em vigor o Preco por Sub-Capacidade encargos agregados se baseiam nas MSUs a Capacidade Plena. c. exigem que duas ou mais Maquinas Elegiveis estejam acopladas ativamente usando as liga- ¢des de acoplamento e o Dispositivo de Acoplamento adequados especificados na Tabela. d. Para as maquinas estarem ativamente acopladas, os seguintes critérios devem ser atendi- dos: i. Todas as maquinas do Sysplex Paralelo devem estar fisicamente conectadas por ligacdes de acoplamento a um Dispositivo de Acoplamento comum. Além disso, o tempo de sincronizagao deve ser fornecido ao utilizar quaisquer ligagdes de timer a um mesmo Sysplex Timer ou ao Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 25 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_69',[69],'‘oposta de Software e Servigos acoplar ligagdes que transportem informacdo de sincronismo do Protocolo de Tempo do Ser- vidor (STP) em uma Rede de Sincronismo STP Coordenada ("CTN"). Caso 0 Dispositivo de Aco- plamento esteja dividido em LPAR''s, todas as maquinas devem estar conectadas a mesma LPAR do Dispositivo de Acoplamento. ii. Todas as imagens de Sistemas Operacionais Elegiveis que compdem o ambiente Sysplex Paralelo devem ter pelo menos uma Fungao de Habilitacdo de Sistemas, conforme listada na Tabela, utilizada em comum e ativada para usar o Dispositivo de Acoplamento ao longo de todas as imagens no Sysplex Paralelo. iii. A configuragao e modos de operagao descritos neste Anexo devem ser o modo de operagao normal para este ambiente. iv. Um maquina s6 pode estar num Unico Sysplex Paralelo para efeito de faturamento. As ima- gens de Sistemas Operacionais Elegiveis que participam de uma ou mais Funcées de Habilita- Gado de Sistemas precisam ser responsaveis por pelo menos 50 por cento da carga total do Sistema Operacional Elegivel em cada Maquina Elegivel. No caso de existirem duas LPARs, cada uma representando 50 por cento da carga total do Sistema Operacional Elegivel, conectadas a dois Sysplex Paralelos, o Cliente podera selecionar em que Sysplex Paralelo a Maquina Operacional Elegivel sera incluida para efeito de fatura- mento v. Anualmente, se a IBM solicitar, o Cliente devera fornecer a IBM um Pacote de Verificacao IBM Sysplex Completo (disponivel em: http://www-03.ibm.com/servers/eserver/zse- ries/swprice/sysplex/sysplex_valid.html) em qualquer ano, enquanto o Cliente estiver sob a precificagdo WLC. e. Informacées adicionais relativamente aos aspetos técnicos da agregacao Sysplex Paraleloe informagées detalhadas sobre as ferramentas, processos e procedimentos podem ser encon- tradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zse- ries/swprice/sysplex/ 3. Responsabilidades Da IBM AIBM: A) especificara, na Tabela a) as Maquinas Elegiveis e seus MSUs a Capacidade Plena, b) os Dispositivos de Acoplamento aplicaveis, c) Sistemas Operacionais Elegiveis, d) Fungdes de Ha- bilitagdo de Sistema, e e) a data e o processo para o Cliente transmitir a IBM os Relatorios de Sub-Capacidade; B) fornecerd a Ferramenta de Relatdorio de Sub-Capacidade; C) ajustaraé o VWLC/ WLC/ AWLC/ AEWLC/ EWLC em resposta as alteragdes que o Cliente in- dicar nos Relatérios de Sub-Capacidade que ele submeter; e D) registrara Maquinas Elegiveis quando o Cliente submeter os Relatérios de Sub-Capacidade iniciais. 4. Responsabilidades Do Cliente Sob Precos Por Relatério De Sub-Capacidade Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 26 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_70',[70],'‘oposta de Software e Servigos O Cliente concorda em: A) instalar e habilitar prontamente o cdédigo para Programas IBM ou a Codificag&o Interna sob Licenga IBM Sistema z ("LIC") do IBM zSeries necessdrio para estabelecimento de Precos por Sub-Capacidade; B) coletar e reter por um periodo ndo menor que seis meses os registros de dados SMF refe- rentes a todas as LPARs, por Maquina, que sejam necessarios para a Ferramenta de Relatdrios de Sub-Capacidade para cada Periodo de Relatério; C) rodar a versdo mais atualizada da Ferramenta de Relatério de Sub-Capacidade contra os dados SMF coletados a fim de produzir um Relatério de Sub-Capacidade. Atualizar o Relatério de Sub-Capacidade com as MSUs de Capacidade de Utilizagao da LPAR do Produto referentes a qualquer Programa IBM para o qual os dados SMF necessarios nado possam ser coletados. Caso tenha havido circunstancias especiais durante o Periodo de Relatério, o Cliente pode ainda fornecer valores alternativos conforme definido no Guia de Utilizagéo do SCRT, para cada Programa IBM, com uma explicagdo para a discrepancia. D) enviar para a IBM dentro do periodo especificado na Tabela de Encargos de Licenca para Capacidade Utilizada: a. o Relatério de Sub-Capacidade inicial baseado nos dados referentes ao Perjodo de Relatério inicial completo, referente a cada Maquina Elegivel que o Cliente queira que a IBM registre na modalidade de Preco por Sub-Capacidade; e b. os Relatorios de Sub-Capacidade subseqtientes que sdo baseados nos dados para cada Pe- riodo de Relatério completo para cada Maquina Elegivel registrada. Relatorios de Sub-Capa- cidade ndo podem ser usados para efetuar pedidos ou descontinuar licengas, movimentar licengas entre Maquinas, reportar ampliagdes de modelos de Maquinas, ou para habilitar ou desabilitar dispositivos de Programas IBM. Ambas as partes concordam que Relatorios de Sub- Capacidade que reflitam uma alteragdo a Capacidade de Utilizagdo da LPAR do Produto serdo considerados como sendo pedidos colocados pelo Cliente sem exigir mais nenhuma a¢do por parte do Cliente, e o Cliente autoriza a IBM a efetuar qualquer aumento ou diminuigao resul- tante no faturamento. Relatérios de Sub-Capacidade nao submetidos dentro do periodo es- tabelecido na tabela de Encargos de Licenga para Capacidade Utilizada: irdo resultar em Pro- gramas a serem faturados com base nas MSUs a Capacidade Plena; E) configurar sua Maquina para enviar semanalmente a IBM as TransmissGes de Dados de Disponibilidade do Sistema ("TSAD") usando o Dispositivo de Suporte Remoto ("RSF", Remote Support Facility). Isto permite que a IBM verifique que as MSUs da Capacidade de Utilizagao da LPAR do Produto que constam dos Relatérios de Sub-Capacidade que o Cliente transmite a IBM sejam consistentes com a efetiva configuragdo de maquina do Cliente. Uma forma al- ternativa de o Cliente coletar e transmitir estes dados é fornecida na publicagdo "Planeja- mento z/OS para Sub-Capacidade". Se o Cliente deixar de submeter os TSAD, isto podera re- sultar no faturamento dos Programas a base de MSUs a Capacidade Plena; F) designar uma pessoa da organizagao do Cliente com autoridade para discutir e resolver prontamente quaisquer perguntas relativas a Relatorios de Sub-Capacidade ou a inconsistén- cias entre o contetdo do Relatério de Sub-Capacidade, ou a autorizacao atual da licenga e os dados de configuragado reportados através do RSF; e Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 27 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_71',[71],'‘oposta de Software e Servigos G) notificar a IBM caso o Cliente decida migrar de Prego por Sub-Capacidade para WLC com base em MSUs a Capacidade Plena. 5. Verificagao De Conformidade Para os propésitos desta secdo, os "Termos do Programa CRA" significam os termos aplicaveis aos Programas CRA no Contrato de Cliente IBM e aos documentos de transacdes e anexos (inclusive este anexo). Apés devida notificagao, a IBM pode verificar se o Cliente esta em conformidade com os Ter- mos do Programa CRA em todos os sites e em todos os ambientes, nos quais o Cliente usa ou instala Programas CRA (para teste, uso produtivo ou de outra forma). Essa verificagdo sera feita durante o horario comercial normal do Cliente e de uma maneira que minimize interrup- gdes no andamento dos negocios do Cliente. A|BM pode usar um auditor independente para fazer a verificagdo, desde que a IBM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessario para verificar o uso e a instalagdo dos Programas CRA do Cliente e o cumprimento dos Termos do ProgramaCRA, o Cliente concorda em: 1) criar, man- ter e fornecer para a IBM e seus auditores registros escritos e outros, saidas das ferramentas do sistema e outras informagées eletrénicas ou impressas do sistema, inclusive informagédes referentes as configuracées do sistema no qual os Programas CRA operam; e 2) permitir que a IBM e seus auditores estejam presentes e observem o Cliente acessar as maquinas para fornecer tais registros, saidas e outras informagées do sistema. A IBM notificara 0 Cliente por escrito se qualquer verificagdo indicar que o Cliente nao esta em conformidade com os Termos do Programa CRA. O Cliente concorda em pagar pronta- mente quaisquer despesas adicionais e outros encargos. O Cliente se obriga a pagar com base no uso e implementacdo que fizer dos Programas CRA ou pela nado conformidade com os Ter- mos do Programa CRA a qualquer tempo durante o periodo que os Programas CRA estiverem licenciados para o Cliente. Os direitos e obrigacgdes nesta seg¢do permanecem em vigor durante o periodo em que os Programas CRA estiverem licenciados para o Cliente e por dois anos apés esse periodo. Esta segdo aplica-se a todos os Programas CRA licenciados dentro da Empresa do Cliente, inclusive quaisquer licengas em Anexos e Documentos de Transagées separados, nao obstante quais- quer provisdes de auditoria em contrario que possam estar contidas nesses documentos. Ambas as Partes concordam que a integra do acordo entre elas com relagao a esta transacao consiste deste Anexo, dos Documentos de Transacdo aplicaveis e do Contrato IBM (ou qual- quer contrato equivalente em vigor entre elas) e que tais documentos substituem qualquer prévia comunicagao verbal ou escrita entre as Partes. Uma vez assinado, qualquer reproducao deste Anexo feita por meios confidveis (por exemplo, fotocdpia ou facsimile) é considerada um original, desde que permitido pela Legislacgdo Local. AMBIENTE SYSPLEX PARALELO (INTC-5206-58) Ambiente Sysplex Paralelo: Para ser elegivel a encargos de licenga Sysplex Paralelo, o Cliente precisa ter duas ou mais maquinas do Grupo A ativamente acopladas, usando os dispositivos e ligagdes de acoplamento aplicaveis do Grupo B e operando os programas do Grupo C. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 28 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_72',[72],'roposta de Software e Se Anualmente, se a IBM solicitar, o Cliente devera fornecer a IBM um Pacote de Verificacgao IBM Sysplex Completo (disponivel em __ http://www-03.ibm.com/servers/eserver/zse- ries/swprice/sysplex/sysplex_valid.html) em qualquer ano, enquanto o Cliente estiver sob a precificagao PSLC. Encargos de Licenga Sysplex Paralelo seraéo baseados na soma das unidades de servi¢o (mos- tradas como milhdes de unidades de servigo por hora (MSU) de todas as maquinas de um ambiente Sysplex Paralelo em que um programa é usado. Para estarem ativamente acopladas, os seguintes critérios precisam ser atendidos: 1 - Todas as maquinas do Sysplex Paralelo precisam estar fisicamente conectadas através de conexées de acoplamento a um mesmo Dispositivo de Acoplamento do Grupo B desta Tabela. Além disso, 0 tempo de sincronizagao deve ser fornecido ao utilizar quaisquer ligagdes de timer a um mesmo Sysplex Timer ou ao acoplar ligagdes que transportem informagao de sin- cronismo do Protocolo de Tempo do Servidor (STP) em uma Rede de Sincronismo STP Coor- denada ("CTN"). OBS: Se um Dispositivo de Acoplamento for dividido em multiplas Partig6es Logicas (LPARs), todas as maquinas precisam estar conectadas a mesma LPAR do Dispositivo de Acoplamento. 2 - Todas as imagens z/OS, zOS.e, OS/390 e MVS/ESA V5 que compédem o ambiente Sysplex Paralelo precisam ter pelo menos uma fungao de capacitacdo de sistemas ativada em comum para usar o Dispositivo de Acoplamento ao longo de todas as imagens do sysplex. As fungdes de capacitac¢do de sistemas elegiveis estdo listadas abaixo: . Compartilhamento de Dados em nivel de aplicagao, incluindo: ° IMS/TM: com IMS DB ou DB2 ° CICS: com IMS DB ou DB2 ou VSAM RLS ° Compartilhamento de dados entre TSO e DB2 ° Um Banco de Dados elegivel de Fornecedor Independente de Software do Grupo C desta tabela. . GRS em Implementacdo Estrela . JES2 Checkpoint no Dispositivo de Acoplamento . Cache da base de dados do RACF . Processamento multi-sistema SmartBatch . Recursos Genéricos do VTAM . Sessdes Persistentes MULTINODE VTAM . Compartilhamento e chaveamento automatico de fitas Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 29 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_73',[73],'. Logger SYSLOG do Sistema (OPERLOG) . Logger LOGREC do Sistema . Logger "Resource Recovery Services" do Sistema . Filas de mensagens compartilhadas WebSphere MQ. . Filas de recall comuns HSM . Compartilhamento aprimorado de catalogo 3 - A configuragado e os modos de operacao descritos nesta tabela precisam ser o modo normal de operacao para este ambiente. As imagens z/OS, z/OS.e, OS/390 e MVS que participam das fungdes Sysplex listadas acima precisam representar pelo menos 50% da carga total z/OS, z/OS.e, OS/390 e MVS em cada maquina. Uma maquina s6 pode estar num Sysplex Paralelo, para efeitos de precos. Se a maquina for particionada, e as partigdes estiverem em diferentes Sysplex Paralelos elegiveis, o Cliente po- dera selecionar em qual Sysplex Paralelo a maquina estard incluida para efeitos de fatura- mento. Aumentos em qualquer encargo PSLC de Programa do Sistema z que sejam devidos a mudan- cas de classificagdéo MSU de alguma maquina para a qual o programa estava licenciado entra- rao em vigor por um periodo minimo de um més. O Cliente tem a opcao de selecionar o Workload License Charges ("WLC") ou o Parallel Sysplex License Charges ("PSLC"), se estiver disponivel, mas nao os dois, para todos os programas IBM em uma maquina que tenha z/OS ou z/OS.e licenciado para ela. Entretanto: 1 - os programas IBM com WLC podem nao estar licenciados para a mesma maquina que os programas IBM com PSLC; 2 - uma vez que vocé selecionou 0 WLC, vocé nao pode voltar para o PSLC sem a aprovagao prévia da IBM, que sera concedida a critério exclusivo da IBM; e 3 - os Programas WLC e os Programas PSLC podem nao ser agregados juntos para efeito de definicao de precos. Informagées adicionais relativamente aos aspetos técnicos da agregacdo Sysplex Paralelo e informagées detalhadas sobre as ferramentas, processos e procedimentos podem ser encon- tradas no website da Sysplex Aggregation no URL seguinte: http://ibm.com/zse- ries/swprice/sysplex/ GrupoA Para informacées de produtos IBM, Amdahl e HDS, consulte http://www.ibm.com/zseries/li- brary/swpriceinfo/ (Veja Maquinas com PSLC=Sim ou PSLC=Agg na coluna PSLC). Nota: A fim de uma Maquina IBM 2066, 2086 ou 2096 seja elegivel, o Cliente precisa assinar também o Anexo de Encargos Licen¢a de Software para EWLC, TWLC, zELC e z/OS.e, INTC-6587). Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 30 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_74',[74],'roposta de Software e Se Grupo B Dispositivos de Acoplamento elegiveis podem ser um dos seguintes: 1. Dispositivos de Acoplamento isolados em maquinas IBM ou de outro fabricante, conforme listados na coluna de Maquinas da secdo de Dispositivos de Acoplamento Isolados em http://www.ibm.com/zseries/library/swpriceinfo/ Maquinas Amdahl, Comparex, Fujitsu, HDS, Hitachi e Olivetti precisam ter os dispositivos de acoplamento externos instalados e operacionais. 2. Processadores (maquinas) em que LPARs possam ser configurados para atuar como Dispo- sitivos de Acoplamento conforme listado na segdo apropriada do fabricante em http://www.ibm.com/zseries/library/swpriceinfo/ Maquinas que se qualificam sao designadas pelas letras "CF" na coluna de Dispositivo de Aco- plamento. As seguintes condig6es especificas se aplicam a estes processadores (maquinas): Para IBM: Uma maquina com um Dispositivo de Acoplamento Interno (ICF), ou Um 9672, 2064, 2066, 2084, 2086, 2096, 2094, 2097, 2098, 2817, 2818, 2827, 2828, 2964, 2965, ou equipamentos mais atualizados com um ou mais complexos eletrénicos centrais (CECs) ou partigdes logicas rodando o cédigo de controle do Dispositivo de Acoplamento, ou Um 9021 com o nivel de engenharia 228270 ou posterior instalado, e uma parti¢ao logica rodando o cédigo de controle do Dispositivo de Acoplamento. Grupo C2 Os seguintes programas, no nivel de release especificado ou superior, sao requeridos. Descrigao Cédigo de Programa UM DENTRE 2/OS.e (z/OS.e propriamente dito nao é elegivel a PSLC) 5655-G52 OU Z/OS V2 5650-ZOS ou Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 31 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_75',[75],'Proposta de Software e Servicgos 2/OS V1 OU Os/390 OU Os/390 V2 OU MVS/ESA Versdo 5 Release 2.2, e com fungdo plena ou qualquer das alternativas 1a5,e ACF/VTAM Versao 4 Release 3 para MVS/ESA OU MVS/ESA Versao 5 Release 1, e ACF/VTAM Verso 4 Release 2 para MVS/ESA Um Gerenciador de Banco de Dados Paralelo - um dos seguintes: IMS/ESA Vers&o 14 com o dispositivo IMS DB IBM Database 2 para MVS/ESA Verso 11 ADAPLEX+ (3) ORACLE? Parallel Server para MVS (4) CA-IDMS Rel 14.0 (5) 5694-A01 5645-001 5647-A01 JES2 5655-068, ou JES3 5 069 5695-117 JES2 5655-068, ou JES3 5 069 5695-117 5635-A05 5615-DB2 Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 32 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_76',[76],'‘oposta de Software e Servigos CA-Datacom Rel 9.0 (5) Um Gerenciador de TransacGes Paralelo - um dos seguintes: CICS/ESA Versdo-5 5655-Y04 IMS/ESA Versao 14 com dispositivo IMS/TM 5635-A05 Tivoli Netview for z/OS Versdo 6 5697-NV6 WebSphere MQ for z/OS Versdo 8 5655-W97 Enterprise Cobol for z/OS Versao 5 5655-W32 Enterprise PL/I Versdo 4 5655-W67 (2) Qualquer alteracao a esta lista de programas precisa ser acordz por escrito pela IBM. (3) Um produto da Software AG. (4) Um produto da Oracle Corp. (5) Um produto da Computer Associates Corp. Tributos Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tri- butos incidentes na data base, os quais sdo de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM e o CLIENTE que, caso ocorra alteragado quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto & forma de recolhimento, e/ou quanto a tributa¢do dos itens que integram o custo dos Servi- ¢os/Produtos, e/ou quanto a qualquer outro aspecto legal relativo aos tributos incidentes na data base, assim como caso ocorra a criagdo e incidéncia de novo tributo sobre a operacdo, os precos contratados serao alterados de forma a refletir a diminuicéo ou aumento efetiva- mente ocorrido. Da mesma forma, caso ocorra alteracgdo do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de prestacdo dos Servicos, e/ou a alteragdo da forma de comercializacdo dos Produtos e/ou Servicos, e/ou, ainda, a alterac4o da classificagdo tributaria dos Servicos, os precos contratados serdo alterados de forma a refletir o aumento ou a diminui¢do efetiva da aliquota de tributos cabiveis. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 33 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_77',[77],'‘oposta de Software e Servigos Nos contratos que tenham como objeto exclusivamente a prestagao de Servicos, nao devera ser deduzido do valor a pagar junto a IBM qualquer retengdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03. Prazos . Prazo de Validade da Proposta: 30 dia(s) a partir da data de emissdo. . Prazo para pagamento sem incidéncia de encargos moratérios: 35 (trinta e cinco) dia(s) apds a data de emissdo da NFF ou Fatura, inclusive. Instalagdo Ainstalagao e adaptacdo dos Programas ao ambiente operacional do Cliente, salvo se previsto em contrario neste documento. Se solicitado, a IBM possa prestar tais servicos mediante a cobranga de encargos em separado aprovados pelo Cliente e desde que dentro dos limites legais para aumento do valor contratual. Garantia Em relagdo aos Programas, a IBM garante que na data de entrega eles estardo de acordo com suas especificagdes. Apos aceitacdo desta Proposta, o Cliente emitira um Instrumento Contratual apropriado com os Termos e Condigées para formalizar a contratac¢ao. Obrigagées da IBM: 1. A IBM obriga-se a manter durante toda a execu¢ao do contrato, a compatibilidade com as suas obrigagdes assumidas e todas as condicées de habilitacdo e qualificagdo comprovadas quando da assinatura do contrato. 2. A IBM sera responsavel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos do art. 70 da lei de licitagées. Ficam excluidos os danos indiretos, como por exemplo, perda de lucros ou de receita. 3. A IBM obriga-se a aceitar o aumento ou diminuigao do valor total do contrato corrigido anualmente até o limite de 25% (vinte e cinco por cento). Disposi¢gdes Gerais 1. Nos termos da lei aplicavel, o contrato do Cliente refletira as condigées desta Proposta, incluindo-a como parte integrante, e incluira as clausulas sobre a completa qualificagdo das partes, a forma de contratagao (referéncia ao processo administrativa de licitagdo, dispensa ou inexigibilidade), aceitagao dos servigos (compativel com o objeto), crédito pelo qual cor- rerad a despesa (dotagdo orgamentaria e emissdo de nota de empenho), direitos e responsa- bilidades das partes, casos de resciséo que poderdo apenas citar o artigo prdprio da lei de licitagdes, a legislagao aplicavel e o foro. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 34 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_78',[78],'Proposta de Software e Servigos 2. AIBM estara faturando o licenciamento da cessdo de uso de Programas a partir do estabe- lecimento prestador desses Servicos, a Filial Hortolandia - Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 - Hortolandia - SP, CNPJ: 33.372.251/0062-78. 3. O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicaveis sdo aplicados a dados pessoais contidos no Contetido, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protecao de dados identificadas em http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicavel ao Servico pode ser encontrado em http://www.ibm.com/mysu- pport/s/article/support-privacy A IBM Brasil Ltda. Prezados Senhores, Estamos de acordo com a Proposta de Produtos IBM numero 571559 -1 e solicitamos a emis- so dos instrumentos contratuais especificos. RIO DE JANEIRO, de de 2025. Aceito por CLIENTE: Banco Nacional de Desenvolvimento Econémico e Social - BNDES Assinatura Nome Cargo Proposta Comercial n° OO6Ka00O0ONTYleIAH Confidencial BNDES / IBM Pagina 35 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_79',[79],'Proposta de Software e Servicgos Anexo 2 — Suplemento De Programas OTC IPLA e Subscrigdo e Su- porte (S&S) zSeries para Sub-Capacidade 1. Relagdo de Programas Maquina Designada Tipo/Modelo 2059-B17 02005GO Encargos Continuos - Subscri¢4o e Suporte (S&S) Data Solicitada para ] Data de Re- Entrega (*) feréncia (**) u s (R$) s (R$) Prog./ Disp. sob Licenga/ Part Number Descrigao IBM Z Workload 5698851 Scheduler S&S 1 NC NC 09/02/2025 01/01/2025 IBM Z Workload _S010CSM Scheduler S&S - - 22.898,83 - - 1BM Z Workload —AAAA0013 Scheduler S&S 8 7 . 7 7 Total SWO 22.898,83 TOTAIS (R$) 22.898,83 - - (*) AIBM envidara esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e manterd o Cliente atualizado com relagdo a previsdo de entrega (**) Os Precos serao calculados tendo como referéncia esta data. Data de Referéncia corres- ponde a Data Base do Prego. 2. Licengas de Uso (Cessdo de Uso de SW) Estes produtos sdo licenciados de acordo com os Termos e Condi¢ées do International Pro- gram License Agreement - IPLA - juntamente com os suplementos para contratacdo de S&S e respectivos adendos, nos quais esto inclusos os servigos técnicos em garantia, de acordo com a quantidade de processadores onde estes produtos estardo sendo usados. Proposta Comercial n° 0O6Ka00000NTYlelAH Confidencial BNDES / IBM Pagina 36 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_80',[80],'‘oposta de Software e Servigos 3. Licenga de Subscrigado e Suporte (Uso de Novas VersGes e Novos Releases) Os termos do referido licenciamento serao regidos de acordo com a clausula 10 deste suple- mento. 4, Revisdo de Encargos 4.1 Encargos Continuos Os encargos estabelecidos neste Suplemento serdo revistos a cada dia primeiro do Més de Revisdo de Encargos, previsto neste Suplemento (Data de Revisdo). A primeira revisdo efe- tuar-se-4 quando os encargos tiverem completado, no minimo, 12 (doze) meses de vigéncia, contados a partir da Data de Referéncia, conforme especificada neste Suplemento. As revi- sdes subseqiientes serao efetuadas a cada periodo sucessivo de 12 (doze) meses contados da Data de Revis&o anterior. A revisdo efetuar-se-a da seguinte forma: No més de revisdo os encargos devidos serdo rejustados confome disposto abaixo: O valor dos encargos devidos sera ajustado anualmente através do IPCA (ou o que vier a substitui-lo eventualmente) considerando o acumulado dos 12 (doze) ultimos meses anteriores ao més da revisdo de precos. . O valor base para aplicagado do reajuste pelo IPCA sera o ultimo faturamento emitido no més anterior ao més da revisdo. Caso, em uma Data de Revisdo, exista impedimento legal para a Revisdo de Encargos, a revisdo dos mesmos somente se efetuara no dia primeiro do més subseqiiente ao término de tal im- pedimento. Os valores revistos passardo a viger a partir dessa data, inclusive. Contudo, as Datas de Revisdo subseqtientes, inicialmente contratadas serao mantidas. 4.2 Encargos Unicos Os encargos Unicos e iniciais, j4 faturados, e por periodo definido, cujo periodo ja se tenha iniciado, ndo estardo sujeitos a esta revisdo de encargos. 5. Prazo 5.1 Encargos Continuos O prazo de vigéncia deste Suplemento tera inicio na data de sua assinatura e tera como tér- mino o dia anterior a primeira Data de Revisdo dos encargos, definida no Item - Revisdo de Encargos, acima. Dai em diante, este Suplemento sera automaticamente renovado por periodos consecutivos de 12 (doze) meses, a menos que rescindido por qualquer das Partes nos termos do Contrato em referéncia ou deste Suplemento, ficando estabelecido que a cada data de inicio de novo periodo contratual os encargos serdo revistos conforme previsto no Item - Revisdo de Encar- gos. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 37 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_81',[81],'‘oposta de Software e Servigos Para os programas ainda nao entregues pela IBM, as disposic¢ées estabelecidas neste instru- mento, no que tange as obrigagées do Cliente, sd serao validas e eficazes a partir do recebi- mento, pelo mesmo, dos referidos programas. 5.2 Encargos Unicos Os encargos Unicos, iniciais e por periodo definido serdo devidos apds a remessa do Programa pela IBM. 6. Faturamento e Pagamento O pagamento dos encargos Unicos e dos Encargos de Continuos sera devido contra apresen- tacdo da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que so havera incidéncia de encargos moratorios caso o referido pagamento nao seja efetivado dentro do prazo previsto no item 8.ENCARGOS MO- RATORIOS. 6.1 Encargos Continuos O primeiro faturamento se dara no 12 (primeiro) dia do més seguinte ao da instalacao do Programa. A IBM faturara mensalmente os Encargos Continuos subsequentes Independente da data de desligamento do Programa, os Encargos Continuos serao devidos até 0 Ultimo dia do més em que esta ocorrendo o referido desligamento. 6.2 Encargos Unicos O pagamento dos encargos relativos aos programas que é feito de uma Unica vez é chamado de Encargos Unicos. A IBM faturara os encargos Unicos apos a remessa do Programa. 7. Pagamento Qualquer pagamento efetuado pelo Cliente sem que sejam identificadas as faturas que estao sendo pagas, sera aplicado pela IBM nas faturas vencidas e ndo pagas, bem como com seus respectivos encargos moratdrios, e sempre da mais antiga para a mais nova. O pagamento de quaisquer outros encargos deverd ser feito conforme especificado na NFF ou Fatura respectiva. Todos os pagamentos sero feitos no escritério da IBM, nos bancos autorizados ou a pessoa ou firma a quem a IBM conferir procuragdo especifica. 8. Encargos Moratorios O n&o pagamento de quaisquer valores devidos pelo Cliente nas datas acima mencionadas das NFF e Faturas Comerciais implicara a incidéncia dos seguintes encargos moratérios, até a data do efetivo pagamento: . Correc¢do Monetaria com base na evolucgdo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao més, ambos calculados "pro rata di e Multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 38 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_82',[82],'‘oposta de Software e Servigos 8.1 Encargos Continuos Para Encargos Continuos os encargos moratérios passarao a incidir a partir do primeiro dia do més seguinte em que o servico foi prestado ou 30 (trinta) dias apds a data de emissdo da NFF ou Fatura, inclusive, o que ocorrer por ultimo. 8.2 Encargos Unicos Para Encargos Unicos, os encargos moratorios passarao a incidir 30 (trinta) dias apds a data de emissdo da NFF ou Fatura, inclusive. 9. Tributos Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tri- butos incidentes na data base, os quais sao de responsabilidade da IBM. Fica, entretanto, expressamente acordado entre a IBM eo CLIENTE que, caso ocorra alteragado quanto a aliquota e/ou quanto a forma de calculo e/ou quanto a base de calculo e/ou quanto a forma de recolhimento, e/ou quanto a tributacgado dos itens que integram o custo dos Servi- ¢os/Produtos, e/ou quanto a qualquer outro aspecto legal ou decorrente de decis&o judicial relativos aos tributos incidentes na data base, assim como caso ocorra a criagao e incidéncia de novo tributo sobre a operagao, os precos contratados serdo alterados de forma a refletir a diminuigdo ou aumento efetivamente ocorrido. Da mesma forma, caso ocorra alteracdo do originalmente previsto quanto aos locais de ori- gem/destino dos Produtos e/ou aos locais de prestacdo dos Servicos, e/ou a alteragdo da forma de comercializacdo dos Produtos e/ou Servicos, e/ou, ainda, a alteraco da classificagdo tributaria dos Servicos, os precos contratados serdo alterados de forma a refletir o aumento ou a diminuicgdo efetiva da aliquota de tributos cabiveis. Nos contratos que tenham como objeto a prestacdo de Servigos, ndo devera ser deduzido do valor a pagar junto a IBM, qualquer retengdo efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03. 10. Subscri¢gdo e Suporte (S&S) 10.1 Aquisi¢ao de Subscrigao e Suporte (INTC-6011-02) A Aquisi¢ao de S&S, incluindo os servigos de suporte técnico em garantia (S&S) pelo Cliente, inclui: 1. subscri¢do, como atualizagdes de Programa, aprimoramentos, servico preventivo ou novas versdes/releases; 2. assisténcia técnica, via telefone e, se disponivel, por acesso eletrénico, para consultas en- volvendo perguntas relacionadas a defeitos de cddigo; e 3. resposta a regulamentag¢ao, como informacao sobre mudangas exigidas por orgdos gover- namentais. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 39 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_83',[83],'‘oposta de Software e Servigos SWM 6 fornecido apenas para aqueles Programas Elegiveis instalados dentro da Empresa do Cliente. 10.1.1 Subscrigéo e Suporte Para Programas operando na plataforma zSeries (S/390) ou equivalente: Programas Elegiveis: Programas sob Licencga para os quais estd disponivel o S&S sdo listados em www- 1.ibm.com/servers/eserver/zseries/library/swpriceinfo/. Clique em Exhibits: Subscription and Support. Periodo de Subscri¢ao e Suporte: Um ano. Quando o Cliente efetuar 0 pedido de S&S junto com um Programa, o Periodo de S&S inicial comeca na data em que a IBM disponibiliza o Programa para o Cliente. Se o Cliente rescindir o S&S, a IBM nao efetuara qualquer crédito relativo a parte nao utilizada de um Perjodo de S&S. A rescisdo deve ser notificada com no minimo 30(trinta) dias de antecedéncia. S&S: Para a parte inalterada de um Programa, e na medida em que os problemas possam ser recriados no Ambiente Especificado de Operacdo, estado inclusas: 1. Corregdes de cédigo: cédigo para corrigir desvios substanciais das Especificagdes entdo apli- caveis do Programa que tenham sido relatados; 2. Corregdes: corregdes de cddigo, restrigdes ou resolucdo existentes para problemas relata- dos; 3. Atualizagées de Programa: distribuicdo periddica de conjuntos de corregées de cddigo, cor- recdes, aprimoramentos funcionais (inclusive modificagdes para cumprir exigéncias governa- mentais) e novas versGes e releases do Programa e da documentacao. 4. Assisténcia Técnica: assisténcia remota por telefone, correio, fac-simile (fax) ou e-mail para abordar suspeitas de defeitos de Programa. O centro de suporte da IBM oferece assisténcia técnica no pais do Cliente. Detalhes, incluindo hordrios de operagao, sdo especificados no Manual de Referéncia de Suporte de Software, em www.techsupport.services.ibm.com/gui- des/handbook.html Encargo de Retomada: Igual ao valor total de todos os Encargos de S&S que o Cliente teria pago durante o intervalo da interrup¢ao (i) se o Cliente nao tivesse recusado S&S no momento em que adquiriu a licencga de um Programa para o qual o Cliente agora deseja contratar S&S; ou (ii) se o Cliente quiser retomar S&S que ele tenha rescindido anteriormente. Um Periodo de S&S neste caso tem inicio na data em que a IBM aceitar o pedido do Cliente. 10.2 Condigées de Transferéncia de Subscrigao e Suporte O Cliente pode transferir S&S apenas para um local dentro de sua Empresa e localizado no Brasil. Uma "Empresa" neste Instrumento é qualquer entidade legal (tal como uma corpora- Gao) e as subsididrias de que possui mais de 50 por cento. 10.3 Responsabilidades do Cliente O Cliente concorda que quando ele adquire S&S para um Programa: Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 40 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_84',[84],'. Ele ira adquirir S&S no mesmo nivel de autorizacdo de uso que tem o Programa para o qual ele esta adquirindo S&S, bem como para todas as cépias do Programa usadas naquele mesmo local. Isto inclui Programas que o Cliente ja tenha adquirido, e os que ele possa adqui- rir depois; . O Cliente concorda que ele é responsavel pelos resultados obtidos ao usar S&S; . O Cliente é responsavel por proteger adequadamente seu sistema e todos os dados nele contidos sempre que a IBM efetuar acesso remoto autorizado pelo Cliente para ajuda-lo a isolar a causa de um problema de software; . Ele deve conceder a IBM acesso suficiente, livre e seguro as suas instalagdes para que a IBM possa cumprir suas obrigagées; . Ter equipamento ou programas especificados instalados em sua localidade, se S&S for fornecido através de uma ligacdo de telecomunicacées; . N&o ceder ou transferir de qualquer outra forma este Instrumento ou seus direitos de acordo com este Instrumento, nem delegar suas obrigagdes sem a prévia autoriza¢do por escrito da IBM. Qualquer tentativa de fazé-lo sera nula. 10.4 Principios Gerais do Relacionamento entre as Partes Ambas as partes concordam que de acordo com este Instrumento: . Nenhuma das partes concede a outra o direito de utilizar suas marcas registradas, nomes comerciais ou outras formas de designacdo (ou de qualquer uma de suas Empresas) em qualquer promogao ou publicagado sem o prévio consentimento por escrito da outra Parte. . Toda informagcao trocada é nao-confidencial. Se qualquer das partes precisar trocar informagées confidenciais, isto sera feito sob um Instrumento assinado de confidencialidade; . Cada uma das partes é livre para celebrar Instrumentos similares com terceiros; . Cada uma das partes pode comunicar-se com a outra por meios eletrénicos, e esta comunica¢ao sera aceita como um documento por escrito e assinado na medida do que a legislagdo aplicavel permitir. Um cédigo de identificagdo (denominado "ID do usuario") con- tido em um documento eletrénico é suficiente para certificar a identidade do remetente ea autenticidade do documento. . AIBM podera fornecer algumas partes do S&S através de uma conexdo de telecomu- nicagdes; . Cada uma das partes dara a outra oportunidade razoavel de sanar o problema antes de declarar que ela deixou de cumprir suas obrigagdes; O Cliente concorda que este Instru- mento nao cria qualquer direito ou causa de acdo judicial para qualquer terceiro, nem a IBM sera responsavel por qualquer demanda de terceiros contra o Cliente exceto conforme auto- rizado pela se¢do abaixo de Limitagdo de Responsabilidade nos casos de lesdes corporais (in- clusive morte) ou dano a propriedade real ou propriedade pessoal tangivel pelo qual a IBM seja legalmente responsavel; Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 41 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_85',[85],'roposta de Software e Se . Os prazos prescricionais observardo o disposto nos Artigos 205 e 206 do Cédigo Civil Brasileiro, Lei no. 10.406 de 10 de janeiro de 2002. . Nenhuma das partes é responsavel por falhas no cumprimento de quaisquer obriga- g6es devido a causas fora do seu controle; . Se qualquer provisdo deste Instrumento for considerada invalida ou inimputavel, as demais provisdes permanecerdo em pleno vigor e efeito; e . O Cliente concorda em permitir que a International Business Machines Corporation e suas subsidiarias armazenem e usem a informagao de contato do Cliente, inclusive nomes, numeros de telefones e enderecos comerciais de e-mail, em qualquer lugar onde operem. Estas informagdes serdo processadas e usadas em conexdo com as relagdes comerciais entre a IBM eo Cliente, e poderdo ser fornecidas a empresas contratadas atuando em beneficio da IBM, Parceiros Comerciais IBM que promovam, comercializem e déem suporte a determina- dos produtos e servicos da IBM e cessionarios da International Business Machines Corporation e de suas subsididrias, para usos compativeis com o relacionamento de negécios entre as par- tes. 10.5 Garantia de Subscrigado e Suporte A IBM garante que S&S sera fornecido usando cuidado e capacitacdo, e de acordo com sua descrigdo atualizada. As garantias serdo anuladas no caso de mal uso, acidente, modificagao, ambiente fisico ou operacional inadequado, operagao em ambiente diferente do ambiente especificado de ope- ragdo ou falha causada por um produto pelo qual a IBM nao seja responsavel. ESTAS GARANTIAS SAO AS GARANTIAS EXCLUSIVAS DO CLIENTE E SUBSTITUEM TODAS AS DE- MAIS GARANTIAS OU CONDICOES, EXPRESSAS OU IMPLICITAS, INCLUINDO, MAS NAO SE LI- MITANDO, AS GARANTIAS IMPLICITAS OU CONDICOES DE COMERCIALIZACAO E ADEQUACAO AUM FIM ESPECIFICO. A IBM nao garante fornecimento ininterrupto ou livre de erros de S&S. 10.6 Limitagao de Responsabilidade para Subscri¢ao e Suporte (S&S) Podem advir circunstancias em que, por falha ou outro ato de responsabilidade da IBM, 0 Cliente tenha direito a recuperar danos diretos da IBM. Em cada um desses casos, indepen- dentemente do fundamento que qualifica o CLIENTE a reclamar danos diretos da IBM (inclu- indo inadimplemento contratual, negligéncia, declaragao falsa ou outra reivindicacgao contra- tual ou de responsabilidade civil extracontratual), a responsabilidade da IBM se limita: 1. a danos diretos por lesdo corporal (inclusive morte) e danos a imdveis e bens pessoais tan- giveis;e 2. o valor referente a qualquer outro dano direto real, até o maior valor entre USS 100.000,00 (ou equivalente em moeda nacional corrente) ou os encargos relativos a "S&S" que constitui 0 objeto da reivindicagao. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 42 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_86',[86],'roposta de Software e Se Este limite se aplica também a qualquer Parceiro Comercial, subcontratado ou desenvolvedor de Programa da IBM. E 0 maximo pelo qual a IBM e seus Parceiros Comerciais, subcontratados e desenvolvedores de Programa sao coletivamente responsaveis. Itens pelos quais a IBM nao se responsabiliza Sob nenhuma circunstancia a IBM, seus Parceiros Comerciais, subcontratados ou desenvolve- dores de Programas serdo responsaveis por qualquer das seguinte situagdes: 1. reivindicagdes de danos diretos feitas por terceiros contra o Cliente (exceto aquelas espe- cificadas no primeiro item listado acima); 2. perda de, ou danos a, registros ou dados do Cliente; ou 3. perdas ou danos especiais, incidentais ou indiretos, ou por quaisquer danos de conseqiién- cia econémica (inclusive lucros cessantes ou economias nao realizadas), mesmo que a IBM seja informada da possibilidade deles ocorrerem. 11. Precos de Sub-Capacidade para Programas Aditivos de Precos de Sub-Capacidade para Programas do Sistema z IBM (INTC-6929-06) 11.1 Termos Incorporados Definigées: EWLC (Entry Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos Business Class (z10BC, z9BC, eServer zSeries z890 e z800). A modalidade EWLC permite aos clientes qualificados pagar sub-capacidade software IBM elegiveis com base na utilizaggo do LPAR ou LPARs onde esse produto é executado desde que estejam em um Sysplex Paralelo totalmente qualificado. WLC ou VWLC (Workload License Charges) — Modalidade de precificagdo mensal utilizada para equipamentos IBM System z rodando z/OS ou z/TPF no modo z/Arquitetura (64-bit). System 210 EC, System z9 EC, eServer zSeries 990, e eServer zSeries 900 servidores podem ser preci- ficados por subcapacidade, quando em um Sysplex Paralelo ou quando stand-alone. AWLC (Advanced Workload License Charges) — Modalidade de precificagao mensal utilizada para equipamentos IBM 213 (z13), IBM zEnterprise EC12 (zEC12), rodando z/OS ou z/TPF no modo z/Architecture (64-bit), quando stand alone, ou quando em um Sysplex Paralelo, ou em quando em 2z/TPF Loosely Coupled Complex. Os servidores IBM z13s (z13s), IBM zEnterprise BC12 (zBC12) e IBM zEnterprise 114 (2114) podem ter AWLC quando em umz / OS ativamente acoplado Sysplex paralelo ou z / TPF Loosely Coupled Complex for composto inteiramente de sistemas z ou servidores mais recentes. AEWLC (Advanced Entry Workload License Charges) — Modalidade de precificagao mensal uti- lizada para equipamentos a IBM 213s (213s), IBM zEnterprise BC12 (zBC12) e IBM zEnterprise 114 (z114) rodando z/OS, z/TPF, ou z/VSE em z/Arquiteture (64-bit). Todos os produtos elegi- veis para sub-capacidade serdo tarifados usando a métrica de precos do AEWLLC, os restantes produtos elegiveis a ndo subcapacidade serdo tarifados utilizando a estrutura de precos Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 43 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_87',[87],'roposta de Software e Se Tiered EWLC (TWLC). O AEWLC é precificado quando as maquinas elegiveis estao em stand- alone, quando agregadas em Parallel Sysplex os pregos séo mensaurados pela métrica AWLC Capacidade de Utilizagéo de LPAR do Produto — A maior quantidade de MSUs utilizadas pelas partigdes ldgicas (“LPARs”) combinadas, nas quais um Programa da IBM sujeito aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC execute simultaneamente durante o Periodo de Relatério. A quantidade de MSUs é baseada em uma utilizagdéo com média continua de quatro horas ("four-hour rolling average"). Capacidade de Utilizagéo do Produto — A maior quantidade de MSUs utilizadas simultanea- mente por todas as cépias de um Programa da IBM, que estejam executando na mesma Ma- quina Elegivel durante o Periodo de Relatério. A quantidade de MSUs é baseada em uma uti- lizagéo com média continua de quatro horas ("four-hour rolling average"). Familia de Sistema Operacional — Um sistema operacional da IBM e o middleware IBM que execute sob tal sistema operacional da IBM. Os sistemas operacionais aplicaveis da IBM sao 2/OS, z/TPF e z/VSE V4 ou superiores. LPAR Hospede - z/TPF ou z/OS, quando estiver executando sob z/VM. Maquina Elegivel — Uma Maquina para a qual um Sistema Operacional Elegivel esta licenciado. As Maquinas Elegiveis estao especificadas acima, nas descrigdes das modalidades: VWLC/ WLC/ AWLC/ AEWLC/ EWLC MSUs — Milhdes de Unidades de Servico por hora; medida da capacidade da carga de trabalho de uma Maquina Elegivel. MSUs de Capacidade Total — A capacidade total de uma Maquina Elegivel. LPAR Nativo - z/TPF ou z/OS, quando nao estiver executando sob z/VM. Periodo de Relatério — O periodo que comeca no segundo dia de um més e termina no pri- meiro dia do més seguinte. Preco por Subcapacidade — Estabelecimento de encargos para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC com base em uma quantidade de MSUs inferior 4 quantidade total de MSUs de uma Maquina. Relatorio de Subcapacidade — Um relatério gerado pelo SCRT para permitir que a IBM calcule o Preco por Subcapacidade dos Programas sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e /ou CMLC. O Cliente fica obrigado a enviar o relatério 4 IBM somente se 0 Preco por Subcapacidade estiver em vigor. SCRT —A versdo mais recente da Ferramenta de Relatérios de Subcapacidade da IBM (ou “IBM Sub Capacity Reporting Tool”) disponibilizada pela IBM. O SCRT analisa os dados dos Recursos de Gerenciamento do Sistema (“SMF” ou “System Management Facilities”), os dados do SCRT89 e outros dados, calculando a Capacidade de Utilizagdo de LPAR do Produto para os Programas da IBM sujeitos aos encargos VWLC/ WLC/ AWLC/ AEWLC/ EWLC e/ou CMLC. Sistema Operacional Elegivel — Um sistema operacional especificado na Se¢ao "Demonstrativo AWLC", que execute na modalidade z/Architecture (64 bits) em uma Maquina Elegivel. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 44 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_88',[88],'‘oposta de Software e Servigos 11.2. Definigdes Adicionais 1. Ambiente Maquina isolada ou Sysplex Paralelo 2. Termos baseados em Execucdo: Termos de licenca baseados em Execucao se aplicam a Programas Elegiveis cujo valor se ba- seie na capacidade do Ambiente de execugdo (do momento de execucdo). A capacidade de um Programa Elegivel com termos baseados em Execucao precisa ser igual a capacidade dos LPARs em que ele esta sendo executado. 3. Termos baseados em Referéncia: (a) Termos de licenga baseados em Referéncia se aplicam a Programas Elegiveis que adicio- nam valor a Programas de encargo de licenga mensal (MLC) especificos. A capacidade de um Programa Elegivel com termos baseados em Referéncia precisa ser igual a capacidade do Pro- grama MLC aplicavel. Este Programa MLC é denominado "Programa Pai/ Referéncia." (b) Programas Elegiveis com termos baseados em Referéncia adicionam valor ao Programa Pai/ Refer€ncia em todo o Ambiente, independente de onde os Programas sdo executados dentro do Ambiente. (c) Quando um Programa Elegivel com termos baseados em Referéncia é usado em um Sysplex Paralelo qualificado a capacidade do Programa Elegivel precisa ser igual 4 capacidade dos Pro- gramas Pais/ Referéncias ao longo do Sysplex Paralelo. (d) Quando existirem multiplas vers6es do Programa Pai/ Referéncia licenciados no Ambiente, os encargos IPLA serdo baseados no total de MSUs faturaveis dos Programas Pai/ Referéncia, mas limitados pela capacidade MSU z/OS do Programa Pai/ Referéncia. 4. Termos baseados em z/OS: Termos de licenga baseados em z/OS se aplicam a Programas Elegiveis que oferecem valor a maquina especifica em que o Programa é usado. A capacidade de um Programa Elegivel com Termos baseados em z/OS precisa ser igual 4 capacidade do z/OS naquela maquina. 11.3. Qualificagées 1. O Cliente precisa concordar em manter a IBM informada a respeito do tipo, modelo e nu- mero de série de cada maquina em que cada Programa Elegivel esteja executando. O escopo da monitoragao do Cliente se estende a todas as maquinas de sua Empresa, independente dos Programas Elegiveis terem encargos de Sub-Capacidade ou de Capacidade Plena. Se o Cliente ndo quiser ou nado puder cumprir suas responsabilidades de monitoragdo, a IBM po- dera rescindir este contrato mediante notificagao prévia por escrito de 30 dias. Neste caso se aplicariam termos de Capacidade Plena. 2. Se o Cliente tiver Programas Elegiveis com termos baseados em Execugdo ou com termos baseados em 2/OS, ele precisa ter selecionado Pregos de Sub-Capacidade, conforme Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 45 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_89',[89],'‘oposta de Software e Servigos apropriado, na maquina em que o Programa Elegivel estiver sendo usado, caso contrario, MSUs de capacidade plena sao aplicaveis. 3. Se o Cliente tiver Programas Elegiveis com termos baseados em Referéncia, ele precisa ter selecionado Precos de Sub-Capacidade para sua respectiva modalidade de precificagao, con- forme apropriado, para os Programas Pai/ Refer€ncia. MSUs de Capacidade Plena se aplicarao a qualquer maquina em que o Programa Pai/ Referéncia nado esteja em modalidade de Sub- Capacidade. 4. z/OS ou z/OS.e precisam rodar em modalidade de z/Architecture (64-bits). 5. OS/390 e MVS nao podem ser licenciados para uma maquina com Pregos de Sub-Capaci- dade. 6. Para qualificagdes de maquinas especificas, consulte http://ibm.com/zseries/library/swpri- ceinfo/ 7. Relatorios mensais de Sub-Capacidade, gerados pela Ferramenta de Relatério de Sub-Ca- pacidade ("SCRT") precisam ser submetidos para manter a elegibilidade a precos de Sub-Ca- pacidade. (NOTA: No caso do Cliente nado poder submeter seu Relatério SCRT até o nono dia de calendario do més, ele precisa enviar um e-mail para scrtrpt@us.ibm.com até o nono dia do calendario, para solicitar uma extensdo. 8. No caso de uma situagdo fora do normal, o Cliente tera oportunidade de reescrever os valores MSU no Relatorio SCRT antes de envia-lo. O Cliente precisa fornecer uma explicacdo para cada correcao feita. 9. Termos de Sub-Capacidade nao podem ser transferidos para terceiros. 11.4. Revendedores Quando o Cliente efetua um pedido de Programas Elegiveis sob este aditivo através de um revendedor, a IBM nao é responsavel por 1) as agdes do revendedor, 2) qualquer obrigagao adicional que o revendedor possa ter em relacao ao Cliente, ou 3) qualquer produto ou servi¢o que o revendedor possa fornecer ao Cliente sob os contratos do revendedor. Quando o Cli- ente obtém Programas Elegiveis ou Subscri¢ao e Suporte ("S&S") de seu revendedor, é 0 re- vendedor quem estabelece os termos de encargos e de pagamento. A IBM, no entanto, esta- belece os termos de encargos e de pagamento para aumentos dos encargos que resultem da submissdo de Relatorios SCRT por parte do Cliente. 11.5. Encargos 1. Encargos Unicos sao baseados no numero de MSUs reportadas no Relatorio SCRT durante um Periodo de Relatdrio. Este valor corresponde a Capacidade de Utilizagdo do Produto em um LPAR de Programas Elegiveis com termos baseados em Execucao ou com termos baseados em 2/OS ou do Programa Pai/ Referéncia, conforme aplicavel. Se Prego por Sub-Capacidade nao estiver em vigor, encargos Unicos se baseiam nas MSUs de Capacidade Plena ou na Capa- cidade Plena do Modelo Légico, conforme apropriado. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 46 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_90',[90],'roposta de Software e Se NOTA: Informacdo sobre o processo de faturamento da IBM, inclusive como determinar o Periodo de Relatério aplicavel para os encargos de um determinado més, pode ser encontrada no site web "Canto de Sub-Capacidade", em http://www.ibm.com/zseries/swprice/subcap/ . 2. Para LPARs com z/OS nativo, o numero de MSUs associadas a um LPAR é equivalente ao maior valor de utilizagdo média observado em periodos méveis de 4 horas de um Periodo de Relatério. O Cliente pode gerenciar a utilizagdo de z/OS nativo no LPAR especificando explici- tamente a capacidade definida das partigdes légicas (LPARs) na Console de Gerenciamento do Hardware ("HMC"). Entretanto, isto nao é necessdrio para obter beneficios de Prego de Sub- Capacidade. 3. Se o Cliente decidir especificar a capacidade do(s) LPAR(s), a Ferramenta de Relatdrio de Sub-Capacidade usara o menor valor dentre a capacidade especificada e a utilizagéo média em intervalos méveis de 4 horas, para determinar a Capacidade de Utilizagdo do Produto em um LPAR para cada Programa. 4. Para LPARs com z/OS ou z/OS.e ndo-nativos (isto é, z/OS rodando debaixo de VM), a quan- tidade de MSUs associada a um LPAR é equivalente a capacidade maxima potencial de MSUs daquele LPAR. 5. A fungao limitadora do Sistema Operacional Elegivel é usada para assegurar que a carga de trabalho nao exceda a capacidade definida para o LPAR que o Cliente especificou em uma média deslizante de quatro horas. Para conseguir isto, a fun¢do limitadora pode automatica- mente reduzir e limitar os recursos de computador utilizados por cargas de trabalho rodando naquele LPAR. Ao definir a capacidade de um LPAR o Cliente autoriza a fungao limitadora a limitar os recursos do computador conforme definido. 6. Se Preco por Sub-Capacidade nao estiver em vigor, os encargos agregados sao baseados nas MSUs de Capacidade Plena ou na Capacidade Plena do Modelo Logico, conforme apropri- ado. Quando qualquer das condigdes acima nao se verificar, o Programa Elegivel nao se qualifica mais. O Cliente concorda que uma alteragao dessas sera considerada como um pedido colo- cado pelo Cliente sem necessidade de agao adicional da parte dele, e o Cliente autoriza a IBM a efetuar qualquer acréscimo resultante de faturamento, inclusive S&S se aplicavel. AIBM nao concedera créditos ou reembolso de encargos ja devidos ou pagos no caso da Ca- pacidade de Utilizagao do Produto em um LPAR referente a um Programa Elegivel cair abaixo do nivel autorizado entao corrente. 11.6. Responsabilidades da IBM 1. AIBM disponibilizaré o seguinte no Web site SCRT (http://ibm.com/zseries/swprice/scrt/): (a) a Ferramenta de Relatérios de Sub-Capacidade, que nao é cobrada. (NOTA: Notificagao por escrito de atualizacdes sera enviada por e-mail) (b) o processo para transmissdo de Relatérios SCRT e Notificagdo de Mudangas para a IBM. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 47 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_91',[91],'‘oposta de Software e Servigos 2. AIBM calcularad os MSUs aplicaveis para os Programas Elegiveis com termos Baseados em Referéncia ou termos baseados em z/OS usando os MSUs dos Programas Pai/ Referéncia ou z/OS, conforme aplicavel, a partir dos Relatorios SCRT. 11.7. Alteragées dos Termos A fim de manter a flexibilidade do relacionamento comercial entre as partes, a IBM pode al- terar os termos deste Aditivo notificando o Cliente por escrito com trés meses de antecedén- cia. No entanto, estas mudangas nao sao retroativas. Elas se aplicam, a partir da data de vi- géncia que a IBM especificar na notificagdo, apenas a novos pedidos e renovacées. Afora isto, para que uma alteracdo seja valida ela precisa estar assinada por ambas as partes. Termos adicionais ou distintos incluidos em qualquer comunicac¢ao escrita do Cliente (tal como um pedido) sao nulos. 11.8. Verificagao de Conformidade Para os propésitos desta secdo, os "Termos do Programa IPLA" significam o IPLA e os Aditivos aplicaveis (incluindo este Aditivo), além de documentos de transacées. Apés devida notificagao, a IBM pode verificar se o Cliente esta em conformidade com os Ter- mos do Programa IPLA em todos os sites e em todos os ambientes, nos quais o Cliente usa ou instala Programas IPLA (para teste, uso produtivo ou de outra forma). Essa verificacdo sera feita durante o horario comercial normal do Cliente e de uma maneira que minimize interrup- gdes no andamento dos negocios do Cliente. ABM pode usar um auditor independente para fazer a verificagdo, desde que a IBM tenha um acordo de confidencialidade escrito em vigor com esse auditor. Como razoavelmente necessario para verificar o uso e a instalagdo dos Programas IPLA do Cliente e o cumprimento dos Termos do Programa IPLA, o Cliente concorda em: 1) criar, man- ter e fornecer para a IBM e seus auditores registros escritos e outros, saidas das ferramentas do sistema e outras informagées eletrénicas ou impressas do sistema, inclusive informagées referentes as configuracdes do sistema no qual os Programas IPLA operam; e 2) permitir que a IBM e seus auditores estejam presentes e observem o Cliente acessar as maquinas para fornecer tais registros, saidas e outras informacées do sistema. A IBM notificara o Cliente por escrito se qualquer verificagdo indicar que o Cliente nao esta em conformidade com os Termos do Programa IPLA. O Cliente concorda em pagar pronta- mente quaisquer despesas adicionais e outros encargos. O Cliente se obriga a pagar com base no uso e implementagao que fizer dos Programas IPLA ou pela nado conformidade com os Ter- mos do Programa IPLA a qualquer tempo durante o periodo que os Programas IPLA estiverem licenciados para o Cliente. Os direitos e obrigacdes nesta secdo permanecem em vigor durante o periodo em que os Programas IPLA estiverem licenciados para o Cliente e por dois anos apos esse periodo. Esta secao aplica-se a todos os Programas ICA licenciados dentro da Empresa do Cliente, inclusive quaisquer licencas em Anexos e Documentos de Transacdes separados, nao obstante quais- quer provisées de auditoria em contrdrio que possam estar contidas nesses documentos. 12. Disposigées Finais Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 48 de 49').
annex_source_unit('doc_ocs_088_2025',2,'page_92',[92],'‘oposta de Software e Servigos O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicaveis s&o aplicados a dados pessoais contidos no Contetdo, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protecdo de dados identificadas em http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicavel pode ser encontrado em www.ibm.com/mysupport/s/article/su- pport-privacy Todas as relagdes referentes ao objeto deste Instrumento, serdo regidas Unica e exclusiva- mente pelos seus termos e condi¢ées. Todo e qualquer Pedido ou Ordem de Compra ("Or- dem"), ou documento equivalente, emitido pelo Cliente, devera mencionar, explicitamente, o numero deste Instrumento, sem o que a Ordem nao sera aceita pela IBM. Em caso de con- flito, os termos e condigdes deste Instrumento prevalecerdo sobre a Ordem. Quaisquer con- digdes eventualmente existentes na referida Ordem que aqui nado tenham respaldo serao con- sideradas sem efeito e nulas de pleno direito, nado gerando quaisquer obrigacdes entre as Par- tes. Quaisquer sugestées de alteragdo dos termos e condicées deste Instrumento deverdo ser apresentados pelo Cliente através de contraproposta formal a IBM, antes da assinatura deste documento. A contraproposta deverd ser negociada pelas Partes para produzir qualquer efeito. Todas as Ordens enviadas pelo Cliente a IBM antes da apreciacdo da contraproposta serdo regidas pelos termos e condigdes apresentados neste Instrumento. As Partes declaram que o Contrato em referéncia, e este Suplemento correspondem a mani- festacdo final, completa e exclusiva do acordo celebrado entre as Partes, substituindo as pro- postas ou contratos anteriores, verbais ou escritos, bem como todas as demais comunicagées anteriores entre as Partes, com relacdo ao objeto deste Instrumento. Proposta Comercial n° OO6KaQ0000NTYlelAH Confidencial BNDES / IBM Pagina 49 de 49').
annex_document_status('contrato_ocs_088_2025',3,'contract_annex_document').
annex_source_unit('doc_ocs_088_2025',3,'page_93',[93],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 A. Riscos atinentes ao tempo da execução Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Níveis mínimos de serviços contratual por culpa da serviços de suporte e orientação estabelecidos e previsão de Contratada. técnica e aplicação de ajustes de pagamento e penalidades. penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual. Fatos retardadores ou Período sem cobertura dos 01. Planejamento empresarial. impeditivos da execução do serviços de assistência técnica. Contrato próprios do risco ordinário da atividade empresarial ou da execução. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Atraso na execução do objeto Período sem cobertura dos 01. Cumprimento pelo BNDES contratual por culpa do BNDES serviços de assistência técnica. das atividades necessárias a regular execução contratual. Fatos retardadores ou Aumento do custo do produto 01. Revisão de preço. impeditivos da execução do e/ou do serviço. Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 93').
annex_source_unit('doc_ocs_088_2025',3,'page_94',[94],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 B. Riscos da Atividade Empresarial Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Alteração de enquadramento Aumento ou diminuição do lucro 01. Planejamento tributário. tributário, em razão do resultado da Contratada. ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Variação da inflação. Aumento do custo do produto 01. Reajuste pelo ICTI. e/ou do serviço. Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Variação da inflação. Aumento do custo do produto 01. Planejamento orçamentário. e/ou do serviço. Aumento de preços pelo Aumento do custo do produto 01. Pesquisa de Contratos no fornecedor exclusivo. e/ou do serviço. processo de contratação. C. Riscos Técnicos e Operacionais Alocação de Riscos para o BNDES Descrição Consequência Medidas Mitigadoras Impossibilidade de instalação de Problemas na operação da 01. Mapeamento de atualização e/ou correção solução. customizações e planejamento fornecida nos termos dos das ações de implementação. serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço. 94').
annex_source_unit('doc_ocs_088_2025',3,'page_95',[95],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 D. Riscos Tributários e Fiscais Alocação de Riscos para a Contratada Descrição Consequência Medidas Mitigadoras Responsabilização do BNDES Débito ou crédito tributário ou 01. Ressarcimento, pela por recolhimento indevido em fiscal (não tributário). Contratada, ou retenção de valor menor ou maior que o pagamento e compensação necessário, ou ainda de com valores a esta devidos, da ausência de recolhimento, quantia despendida pelo quando devido, sem que haja BNDES. culpa do BNDES. 95').
annex_document_status('contrato_ocs_088_2025',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_088_2025',4,'page_96',[96],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA CONTRATOS ADMINISTRATIVOS IBM BRASIL - INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede em Rodovia SP -101- trecho Campinas – Monte mor, Km 9 – Hortolândia – SP, CEP 13185-900, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78 e filial em Avenida Pasteur, 138/146 – Rio de Janeiro – RJ, CEP 22.296- 900, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0001-56, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 088/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou 96').
annex_source_unit('doc_ocs_088_2025',4,'page_97',[97],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 não deveriam ser de conhecimento de terceiros, bem como grafadas como confidenciais, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 088/2025. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 088/2025, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 088/2025, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, 97').
annex_source_unit('doc_ocs_088_2025',4,'page_98',[98],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 088/2025, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar tempestivamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter 98').
annex_source_unit('doc_ocs_088_2025',4,'page_99',[99],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após 5 (cinco) anos da cessação do vínculo do Contrato OCS nº 088/2025 entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 088/2025. DE ACORDO, RESPONSÁVEL 99').
document_unit_parent('c088_2025_norm_0001','c088_2025_main_00004').
contract_provenance('c088_2025_norm_0001','doc_ocs_088_2025',paragraphs([4])).
contract_provenance_page('c088_2025_norm_0001','doc_ocs_088_2025',pages([2])).
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de manutenção de hardware para os Mainframes principal e de contingência, bem como a cessão de uso de licença do software z/OS e seus componentes, cessão de uso de licença do software COBOL, cessão de uso de licença do software DITTO, suporte técnico do software IBM Workload Scheduler Server, além do serviço de telessuporte aos softwares contratados, conforme especificações constantes do Projeto Básico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
clause_of('c088_2025_norm_0001','contrato_ocs_088_2025').
contract_legal_relation('c088_2025_norm_0001','duty_to_act','c088_2025_provider','perform_contracted_service','none','general').
contract_action_target('c088_2025_norm_0001','perform_contracted_service','mainframe_hardware_maintenance_software_licensing_and_support').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c088_2025_lm_0001','duty_to_act').
instance_of('c088_2025_lm_0001','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0001','c088_2025_norm_0001').
legal_moment_bearer('c088_2025_lm_0001','c088_2025_provider').
legal_moment_action('c088_2025_lm_0001','perform_contracted_service').
legal_moment_condition('c088_2025_lm_0001','none').
legal_moment_part_of_agreement('c088_2025_lm_0001','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0001','duty_to_act','c088_2025_provider','perform_contracted_service').
document_unit_parent('c088_2025_norm_0002','c088_2025_main_00129').
contract_provenance('c088_2025_norm_0002','doc_ocs_088_2025',paragraphs([129])).
contract_provenance_page('c088_2025_norm_0002','doc_ocs_088_2025',pages([19])).
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de o Coordenador da (ATI/DESET/GPRO), a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c088_2025_norm_0002','contrato_ocs_088_2025').
contract_legal_relation('c088_2025_norm_0002','right_to_action','c088_2025_customer','audit_contract_execution','none','general').
contract_action_target('c088_2025_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c088_2025_lm_0002','right_to_action').
instance_of('c088_2025_lm_0002','sc_entitlement').
legal_moment_source('c088_2025_lm_0002','c088_2025_norm_0002').
legal_moment_bearer('c088_2025_lm_0002','c088_2025_customer').
legal_moment_action('c088_2025_lm_0002','audit_contract_execution').
legal_moment_condition('c088_2025_lm_0002','none').
legal_moment_part_of_agreement('c088_2025_lm_0002','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0002','right_to_action','c088_2025_customer','audit_contract_execution').
document_unit_parent('c088_2025_norm_0003','c088_2025_main_00116').
contract_provenance('c088_2025_norm_0003','doc_ocs_088_2025',paragraphs([116])).
contract_provenance_page('c088_2025_norm_0003','doc_ocs_088_2025',pages([16])).
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c088_2025_norm_0003','contrato_ocs_088_2025').
contract_legal_relation('c088_2025_norm_0003','duty_to_act','c088_2025_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c088_2025_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c088_2025_lm_0003','duty_to_act').
instance_of('c088_2025_lm_0003','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0003','c088_2025_norm_0003').
legal_moment_bearer('c088_2025_lm_0003','c088_2025_provider').
legal_moment_action('c088_2025_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c088_2025_lm_0003','none').
legal_moment_part_of_agreement('c088_2025_lm_0003','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0003','duty_to_act','c088_2025_provider','comply_with_signed_confidentiality_term').
annex_source_unit('doc_ocs_088_2025',4,'clausula_primeira',[96],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 088/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_088_2025',4,'clausula_primeira','c088_2025_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c088_2025_norm_0004','doc_ocs_088_2025',4,'clausula_primeira',[96]).
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0004','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 088/2025, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c088_2025_norm_0004','contrato_ocs_088_2025').
annex_legal_relation('c088_2025_norm_0004','duty_to_act','c088_2025_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c088_2025_norm_0004','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c088_2025_lm_0004','duty_to_act').
instance_of('c088_2025_lm_0004','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0004','c088_2025_norm_0004').
legal_moment_bearer('c088_2025_lm_0004','c088_2025_provider').
legal_moment_action('c088_2025_lm_0004','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c088_2025_lm_0004','none').
legal_moment_part_of_agreement('c088_2025_lm_0004','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0004','duty_to_act','c088_2025_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c088_2025_norm_0005','c088_2025_main_00004').
contract_provenance('c088_2025_norm_0005','doc_ocs_088_2025',paragraphs([4])).
contract_provenance_page('c088_2025_norm_0005','doc_ocs_088_2025',pages([2])).
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0005','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de manutenção de hardware para os Mainframes principal e de contingência, bem como a cessão de uso de licença do software z/OS e seus componentes, cessão de uso de licença do software COBOL, cessão de uso de licença do software DITTO, suporte técnico do software IBM Workload Scheduler Server, além do serviço de telessuporte aos softwares contratados, conforme especificações constantes do Projeto Básico e da Proposta apresentada pela CONTRATADA, respectivamente, Anexos I e II deste Contrato.').
clause_of('c088_2025_norm_0005','contrato_ocs_088_2025').
contract_legal_relation('c088_2025_norm_0005','duty_to_act','c088_2025_provider','provide_technical_support','none','general').
contract_action_target('c088_2025_norm_0005','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c088_2025_lm_0005','duty_to_act').
instance_of('c088_2025_lm_0005','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0005','c088_2025_norm_0005').
legal_moment_bearer('c088_2025_lm_0005','c088_2025_provider').
legal_moment_action('c088_2025_lm_0005','provide_technical_support').
legal_moment_condition('c088_2025_lm_0005','none').
legal_moment_part_of_agreement('c088_2025_lm_0005','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0005','duty_to_act','c088_2025_provider','provide_technical_support').
document_unit_parent('c088_2025_norm_0006','c088_2025_et_00101').
document_unit_parent('c088_2025_norm_0006','c088_2025_et_00103').
et_provenance('c088_2025_norm_0006','et_ocs_088_2025',paragraphs([101,103])).
et_provenance_page('c088_2025_norm_0006','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_norm_0006','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0006','ET 2.4.1 / 2.4.1.2','O servico de suporte técnico (S&S) contempla os softwares da IBM: z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) e demais componentes e permite que o BNDES: 2.4.1.2. Receba atualizagdes dos softwares, contendo dentre outros, as corregdes de bugs, corregdes de seguranga e novas funcionalidades').
clause_of('c088_2025_norm_0006','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0006','duty_to_act','c088_2025_provider','provide_software_updates_and_support','none','general').
et_action_target('c088_2025_norm_0006','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c088_2025_lm_0006','duty_to_act').
instance_of('c088_2025_lm_0006','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0006','c088_2025_norm_0006').
legal_moment_bearer('c088_2025_lm_0006','c088_2025_provider').
legal_moment_action('c088_2025_lm_0006','provide_software_updates_and_support').
legal_moment_condition('c088_2025_lm_0006','none').
legal_moment_part_of_agreement('c088_2025_lm_0006','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0006','duty_to_act','c088_2025_provider','provide_software_updates_and_support').
document_unit_parent('c088_2025_norm_0007','c088_2025_et_00062').
et_provenance('c088_2025_norm_0007','et_ocs_088_2025',paragraphs([62])).
et_provenance_page('c088_2025_norm_0007','et_ocs_088_2025',pages([29])).
et_clause_scope('c088_2025_norm_0007','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0007','ET 2.2.2.2','2.2.2.2. Os servicos de atualizagdo e correcdes de componentes de microcédigos e firmwares do Mainframe contratado, bem como o eventual acesso aos laboratorios de fabrica da IBM, de modo a manter').
clause_of('c088_2025_norm_0007','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0007','duty_to_act','c088_2025_provider','provide_and_install_firmware_updates','none','general').
et_action_target('c088_2025_norm_0007','provide_and_install_firmware_updates','customer_mainframe_firmware').
action_type('provide_and_install_firmware_updates').
action_label('provide_and_install_firmware_updates','provide and install firmware updates').
instance_of('c088_2025_lm_0007','duty_to_act').
instance_of('c088_2025_lm_0007','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0007','c088_2025_norm_0007').
legal_moment_bearer('c088_2025_lm_0007','c088_2025_provider').
legal_moment_action('c088_2025_lm_0007','provide_and_install_firmware_updates').
legal_moment_condition('c088_2025_lm_0007','none').
legal_moment_part_of_agreement('c088_2025_lm_0007','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0007','duty_to_act','c088_2025_provider','provide_and_install_firmware_updates').
document_unit_parent('c088_2025_norm_0008','c088_2025_et_00085').
et_provenance('c088_2025_norm_0008','et_ocs_088_2025',paragraphs([85])).
et_provenance_page('c088_2025_norm_0008','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_norm_0008','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0008','ET 2.2.7','O servico de manutengao deve incluir 0 acionamento automatico do suporte técnico (call-home) para os Mainframes, através da Internet, por meio de utilizagdo de canal seguro e criptografado, fazendo com que a Contratada seja contatada automaticamente em ocorréncia de falhas e providencie a solugao dos').
clause_of('c088_2025_norm_0008','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0008','duty_to_act','c088_2025_provider','provide_automatic_call_home_support','none','general').
et_action_target('c088_2025_norm_0008','provide_automatic_call_home_support','customer_mainframes').
action_type('provide_automatic_call_home_support').
action_label('provide_automatic_call_home_support','provide automatic call home support').
instance_of('c088_2025_lm_0008','duty_to_act').
instance_of('c088_2025_lm_0008','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0008','c088_2025_norm_0008').
legal_moment_bearer('c088_2025_lm_0008','c088_2025_provider').
legal_moment_action('c088_2025_lm_0008','provide_automatic_call_home_support').
legal_moment_condition('c088_2025_lm_0008','none').
legal_moment_part_of_agreement('c088_2025_lm_0008','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0008','duty_to_act','c088_2025_provider','provide_automatic_call_home_support').
document_unit_parent('c088_2025_norm_0009','c088_2025_et_00087').
et_provenance('c088_2025_norm_0009','et_ocs_088_2025',paragraphs([87])).
et_provenance_page('c088_2025_norm_0009','et_ocs_088_2025',pages([31])).
et_clause_scope('c088_2025_norm_0009','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0009','ET 2.2.8','As intervengées para manutencgao devem conservar os equipamentos em condigdes normais de funcionamento, bem como restaurar estas condigdes em caso de falhas, compreendendo: reparo e prevengdo de quebras ou defeitos, regulagens, ajustes mecanicos e eletrénicos, lubrificacées, limpeza interna, teste geral de operacdo, substituicdo de pegas defeituosas, gastas ou quebradas pelo uso normal e corre¢ao/atualizagado de microcddigos e firmwares.').
clause_of('c088_2025_norm_0009','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0009','duty_to_act','c088_2025_provider','repair_and_maintain_mainframe_hardware','none','general').
et_action_target('c088_2025_norm_0009','repair_and_maintain_mainframe_hardware','customer_mainframes').
action_type('repair_and_maintain_mainframe_hardware').
action_label('repair_and_maintain_mainframe_hardware','repair and maintain mainframe hardware').
instance_of('c088_2025_lm_0009','duty_to_act').
instance_of('c088_2025_lm_0009','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0009','c088_2025_norm_0009').
legal_moment_bearer('c088_2025_lm_0009','c088_2025_provider').
legal_moment_action('c088_2025_lm_0009','repair_and_maintain_mainframe_hardware').
legal_moment_condition('c088_2025_lm_0009','none').
legal_moment_part_of_agreement('c088_2025_lm_0009','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0009','duty_to_act','c088_2025_provider','repair_and_maintain_mainframe_hardware').
document_unit_parent('c088_2025_norm_0010','c088_2025_et_00103').
et_provenance('c088_2025_norm_0010','et_ocs_088_2025',paragraphs([103])).
et_provenance_page('c088_2025_norm_0010','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_norm_0010','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0010','ET 2.4.1.2','2.4.1.2. Receba atualizagdes dos softwares, contendo dentre outros, as corregdes de bugs, corregdes de seguranga e novas funcionalidades').
clause_of('c088_2025_norm_0010','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0010','duty_to_act','c088_2025_provider','make_software_patches_and_releases_available','none','general').
et_action_target('c088_2025_norm_0010','make_software_patches_and_releases_available','customer_mainframe_software').
action_type('make_software_patches_and_releases_available').
action_label('make_software_patches_and_releases_available','make software patches and releases available').
instance_of('c088_2025_lm_0010','duty_to_act').
instance_of('c088_2025_lm_0010','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0010','c088_2025_norm_0010').
legal_moment_bearer('c088_2025_lm_0010','c088_2025_provider').
legal_moment_action('c088_2025_lm_0010','make_software_patches_and_releases_available').
legal_moment_condition('c088_2025_lm_0010','none').
legal_moment_part_of_agreement('c088_2025_lm_0010','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0010','duty_to_act','c088_2025_provider','make_software_patches_and_releases_available').
document_unit_parent('c088_2025_norm_0011','c088_2025_et_00108').
et_provenance('c088_2025_norm_0011','et_ocs_088_2025',paragraphs([108])).
et_provenance_page('c088_2025_norm_0011','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_norm_0011','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0011','ET 2.4.2.1','2.4.2.1. Auxilio na investigacdo de causa raiz de problemas ocorridos (através,').
clause_of('c088_2025_norm_0011','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0011','duty_to_act','c088_2025_provider','assist_root_cause_analysis_of_software_problems','none','general').
et_action_target('c088_2025_norm_0011','assist_root_cause_analysis_of_software_problems','customer_mainframe_software').
action_type('assist_root_cause_analysis_of_software_problems').
action_label('assist_root_cause_analysis_of_software_problems','assist root cause analysis of software problems').
instance_of('c088_2025_lm_0011','duty_to_act').
instance_of('c088_2025_lm_0011','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0011','c088_2025_norm_0011').
legal_moment_bearer('c088_2025_lm_0011','c088_2025_provider').
legal_moment_action('c088_2025_lm_0011','assist_root_cause_analysis_of_software_problems').
legal_moment_condition('c088_2025_lm_0011','none').
legal_moment_part_of_agreement('c088_2025_lm_0011','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0011','duty_to_act','c088_2025_provider','assist_root_cause_analysis_of_software_problems').
document_unit_parent('c088_2025_norm_0012','c088_2025_et_00110').
et_provenance('c088_2025_norm_0012','et_ocs_088_2025',paragraphs([110])).
et_provenance_page('c088_2025_norm_0012','et_ocs_088_2025',pages([32])).
et_clause_scope('c088_2025_norm_0012','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0012','ET 2.4.2.2','2.4.2.2. Orientagdéo a respeito de instalacgdo, atualizagdo e configuracgao de').
clause_of('c088_2025_norm_0012','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0012','duty_to_act','c088_2025_provider','guide_installation_updates_and_configuration','none','general').
et_action_target('c088_2025_norm_0012','guide_installation_updates_and_configuration','customer_mainframe_software').
action_type('guide_installation_updates_and_configuration').
action_label('guide_installation_updates_and_configuration','guide installation updates and configuration').
instance_of('c088_2025_lm_0012','duty_to_act').
instance_of('c088_2025_lm_0012','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0012','c088_2025_norm_0012').
legal_moment_bearer('c088_2025_lm_0012','c088_2025_provider').
legal_moment_action('c088_2025_lm_0012','guide_installation_updates_and_configuration').
legal_moment_condition('c088_2025_lm_0012','none').
legal_moment_part_of_agreement('c088_2025_lm_0012','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0012','duty_to_act','c088_2025_provider','guide_installation_updates_and_configuration').
document_unit_parent('c088_2025_norm_0013','c088_2025_et_00139').
et_provenance('c088_2025_norm_0013','et_ocs_088_2025',paragraphs([139])).
et_provenance_page('c088_2025_norm_0013','et_ocs_088_2025',pages([34])).
et_clause_scope('c088_2025_norm_0013','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0013','ET 4.3','Os servigos de manutengdo dos Mainframes, cessGo de uso de licenga de software e o suporte técnico para o software IBM Workload Scheduler (IWS) devem ser prestados nos enderecos descritos nos itens 4.1 e 4.2. O telessuporte dos softwares z/OS, COBOL, DITTO, IBM Workload Scheduler (IWS) devem ser prestados remotamente.').
clause_of('c088_2025_norm_0013','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0013','duty_to_act','c088_2025_provider','perform_on_site_service','none','general').
et_action_target('c088_2025_norm_0013','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c088_2025_lm_0013','duty_to_act').
instance_of('c088_2025_lm_0013','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0013','c088_2025_norm_0013').
legal_moment_bearer('c088_2025_lm_0013','c088_2025_provider').
legal_moment_action('c088_2025_lm_0013','perform_on_site_service').
legal_moment_condition('c088_2025_lm_0013','none').
legal_moment_part_of_agreement('c088_2025_lm_0013','contrato_ocs_088_2025').
legal_relation_instance('c088_2025_norm_0013','duty_to_act','c088_2025_provider','perform_on_site_service').
document_unit_parent('c088_2025_norm_0014','c088_2025_et_00215').
et_provenance('c088_2025_norm_0014','et_ocs_088_2025',paragraphs([215])).
et_provenance_page('c088_2025_norm_0014','et_ocs_088_2025',pages([38])).
et_clause_scope('c088_2025_norm_0014','general').
contract_clause('contrato_ocs_088_2025','c088_2025_norm_0014','ET 6.6.1','O atendimento dos chamados técnicos com severidade Critica ou Alta deve ser obrigatoriamente presencial (on-site) e o inicio do atendimento é considerado no momento de chegada do técnico da CONTRATADA ao BNDES.').
clause_of('c088_2025_norm_0014','contrato_ocs_088_2025').
et_legal_relation('c088_2025_norm_0014','duty_to_act','c088_2025_provider','make_technician_available_for_on_site_support','if_ticket_high_or_critical_severity','general').
et_action_target('c088_2025_norm_0014','make_technician_available_for_on_site_support','customer_facilities').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
instance_of('c088_2025_lm_0014','duty_to_act').
instance_of('c088_2025_lm_0014','hsp_burden_or_lack').
legal_moment_source('c088_2025_lm_0014','c088_2025_norm_0014').
legal_moment_bearer('c088_2025_lm_0014','c088_2025_provider').
legal_moment_action('c088_2025_lm_0014','make_technician_available_for_on_site_support').
legal_moment_condition('c088_2025_lm_0014','if_ticket_high_or_critical_severity').
legal_moment_part_of_agreement('c088_2025_lm_0014','contrato_ocs_088_2025').
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','01. Níveis mínimos de serviços estabelecidos e previsão de ajustes de pagamento e penalidades em caso de atrasos. 02. Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_088_2025_001','doc_ocs_088_2025',93,102).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de assistência técnica.','01. Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_088_2025_002','doc_ocs_088_2025',93,103).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de assistência técnica.','01. Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_088_2025_003','doc_ocs_088_2025',93,202).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','01. Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_088_2025_004','doc_ocs_088_2025',93,203).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','01. Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_088_2025_005','doc_ocs_088_2025',94,102).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_006','Risco da Atividade Empresarial','Variação da inflação.','Aumento do custo do produto e/ou do serviço.','01. Reajuste pelo ICTI.','Contratada').
contract_risk_allocation_source('risk_088_2025_006','doc_ocs_088_2025',94,103).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_007','Risco da Atividade Empresarial','Variação da inflação.','Aumento do custo do produto e/ou do serviço.','01. Planejamento orçamentário.','BNDES').
contract_risk_allocation_source('risk_088_2025_007','doc_ocs_088_2025',94,202).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_008','Risco da Atividade Empresarial','Aumento de preços pelo fornecedor exclusivo.','Aumento do custo do produto e/ou do serviço.','01. Pesquisa de Contratos no processo de contratação.','BNDES').
contract_risk_allocation_source('risk_088_2025_008','doc_ocs_088_2025',94,203).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_009','Risco Técnico e/ou Operacional','Impossibilidade de instalação de atualização e/ou correção fornecida nos termos dos serviços de assistência técnica, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço.','Problemas na operação da solução.','01. Mapeamento de customizações e planejamento das ações de implementação.','BNDES').
contract_risk_allocation_source('risk_088_2025_009','doc_ocs_088_2025',94,302).
contract_risk_allocation('contrato_ocs_088_2025','risk_088_2025_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','01. Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_088_2025_010','doc_ocs_088_2025',95,102).
