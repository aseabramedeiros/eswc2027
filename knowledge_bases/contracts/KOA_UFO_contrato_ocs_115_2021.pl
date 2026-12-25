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

% === ABox: OCS 115/2021 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_115_2021','Contrato_OCS_115_2021.pdf','1ee378626d8503edef279a7ee2a9506b627ba5f55a46ddb535e85aca1cbbfc05',44).
fkm_document_for_contract('doc_ocs_115_2021','contrato_ocs_115_2021').
source_page('doc_ocs_115_2021',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 CONTRATO SAP Nº 4400004655 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., com sede em Setor Hoteleiro Sul, QUADRA 06, CONJUNTO A, BLOCO A, SALA 102, ASA SUL, BRASÍLIA/DF– CEP 70.322-915, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.535.902/0001-10, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 027/2021 - BNDES, autorizado em 27/05/2021, por intermédio da IP ATI/DESET nº 011/2021, de 26/05/2021, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para a solução de comutadores SAN (storage) do BNDES, compreendendo as atividades de atualização de software e manutenção de hardware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 27/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. Contrato OCS nº 115/2021 1 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 46 (quarenta e seis) meses, a contar da data de sua assinatura. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 479.998,96 (quatrocentos e setenta nove mil, novecentos e noventa oito reais e noventa seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Contrato OCS nº 115/2021 2 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Contrato OCS nº 115/2021 3 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Contrato OCS nº 115/2021 4 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Contrato OCS nº 115/2021 5 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/06/2021, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do índice ICTI (Índice de Custo de Tecnologia da Informação) acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de Contrato OCS nº 115/2021 6 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 23.999,94 (vinte e três mil, novecentos e noventa e nove reais e noventa e quatro centavos), Contrato OCS nº 115/2021 7 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Contrato OCS nº 115/2021 8 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; Contrato OCS nº 115/2021 9 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; XV. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). XVI. manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). XVII. informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). XVIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; XIX. manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; Contrato OCS nº 115/2021 10 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XX. adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; XXI. não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; XXII. devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; XXIII. indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); XXIV. notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. XXV. além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política Contrato OCS nº 115/2021 11 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: Contrato OCS nº 115/2021 12 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante Edital (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Edital (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que: I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; Contrato OCS nº 115/2021 13 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação; V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da lLei Geral de Proteçãode Dados Pessoais; X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. Contrato OCS nº 115/2021 14 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato. Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. Contrato OCS nº 115/2021 15 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Renato Soffiatti, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: Contrato OCS nº 115/2021 16 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Contrato OCS nº 115/2021 17 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo Contrato OCS nº 115/2021 18 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; IV. quando for decretada a falência do CONTRATADO; V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; X. em razão da dissolução do CONTRATADO; XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Contrato OCS nº 115/2021 19 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 27/2021 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA PRIMEIRA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. E por estarem justos e contratados, firmam o presente para um só efeito. A assinatura dos representantes do BNDES e dos representantes do CONTRATADO se dará de forma digital. As folhas deste Contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, apenas para a verificação de sua redação, por autorização do representante legal que o assina. Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES. Contrato OCS nº 115/2021 20 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 FOLHA DE ASSINATURA DO CONTRATO OCS N. 115/2021 HERILMAR Assinado de forma digital FERNANDO Assinado de forma digital por HERILMAR POMPERMAYER POMPERMAYER PASSERI por FERNANDO PASSERI LAVRADO:00486757765 FREIRE:001812577 FREIRE:00181257785 LAVRADO:00486 Dados: 2021.06.25 Dados: 2021.06.25 16:20:10 85 -03''00'' 757765 16:30:46 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA. Testemunhas: _________________________________ _________________________________ Contrato OCS nº 115/2021 21 Contratante: BNDES Ana Paula Soeiro de Britto Contratado: DECISION Gerente Substituta AJ1/JULIC/GLIC3').
source_page('doc_ocs_115_2021',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 – BNDES ANEXO I - ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1 Contratação dos serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 46 (quarenta e seis) meses. 2. UNIDADES FUNCIONAIS DO BNDES 2.1 Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Avenida Pasteur 138/146 Botafogo - CEP: 22290-903 - Rio de Janeiro - RJ 2.2 Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA. 2.3 Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES. 3. COMPONENTES DA SOLUÇÃO DE COMUTADORES SAN 3.1 Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica: 3.1.1 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES; 3.1.2 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES; 22').
source_page('doc_ocs_115_2021',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 3.1.3 Cada um dos comutadores SAN descritos anteriormente possui os seguintes módulos em cada um dos slots; Slot Descrição Código 1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE CP8 5 CP BLADE CP8 6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48 3.1.4 Cada um dos comutadores SAN descritos anteriormente possui 192 módulos SFP de 16 Gbps; 3.1.5 Os números de série dos comutadores SAN são: ANN2527L004, ANN2527L007, ANN2535L01D e ANN2536L00F. 4. VISTORIA: 4.1 As empresas licitantes poderão optar pela realização de vistoria nas instalações do BNDES, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados. 4.2 A licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas. 4.3 Durante a vistoria, as Licitantes serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e- mail licitacoes.infra@bndes.gov.br. 4.4 Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas. 4.5 A vistoria é opção a ser utilizada pelas Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições dos datacenters, configurações dos comutadores SAN e demais informações necessárias para a correta definição do serviço a ser ofertado. 5. REQUISITOS PARA HABILITAÇÃO: 5.1 Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento: 23').
source_page('doc_ocs_115_2021',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 5.1.1 Atestado de Capacidade Técnica, emitido por cliente no Brasil, que comprove que o Licitante executou ou executa serviços da mesma natureza ou similares ao da presente Licitação. 5.1.2 Consideram-se serviços da mesma natureza ou similares ao da presente Licitação a prestação do serviço de suporte técnico por, pelo menos, 6 (seis) meses, para, no mínimo, dois comutadores SAN com no mínimo 192 (cento e noventa e duas) portas cada. 6. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO 6.1 O serviço de suporte técnico deverá iniciar-se a partir de 12/05/2021, ou da data de assinatura do Contrato, o que ocorrer por último. 6.2 O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 7. 6.2.1 Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto. 6.3 A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados. 6.4 O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação. 6.5 A contratada arcará com todas as despesas com seus técnicos. 6.6 O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução: 6.6.1 Manutenção preventiva e corretiva dos componentes da solução; 6.6.2 Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.; 6.6.3 Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados para a solução, bem como a aplicação 24').
source_page('doc_ocs_115_2021',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES. 6.6.4 Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução; 6.6.5 Resolução de problemas relativos ao desempenho dos componentes da solução. 6.7 O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução. 6.7.1 O procedimento de movimentação não está abrangido pelo objeto desta licitação. 6.7.2 O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade. 6.7.3 Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação. 6.8 Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução. 6.9 A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão. 6.10 A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante parceiro OEM Brocade da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante parceiro OEM Brocade e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico. 6.11 Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores; 25').
source_page('doc_ocs_115_2021',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.12 O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído; 6.13 A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição; 6.14 Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo: 6.14.1 Número do chamado; 6.14.2 Data e hora do chamado; 6.14.3 Data e hora do início e do término do atendimento; 6.14.4 Identificação do defeito; 6.14.5 Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou; 6.14.6 Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento. 6.15 A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. 6.16 A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. 6.17 O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7. 6.18 O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call-home, conforme detalhado nos itens a seguir. 6.19 Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada. 26').
source_page('doc_ocs_115_2021',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 6.20 Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 7. 7. NÍVEIS DE SERVIÇO (NS) 7.1 Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento. 7.2 Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico. 7.3 Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resposta do chamado. 7.4 Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo para Severidade Descrição resposta Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, com 30 minutos risco a ambientes de produção, tais como: Presencial 1.Crítica Redução de performance, indisponibilidade 4 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, sem 2 horas risco a ambientes de produção, tais como: Presencial 2.Alta Redução de performance, indisponibilidade 12 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha não-crítica (ou risco iminente) que Telefone/web comprometa os comutadores SAN, tais 3 horas como: 3.Média Presencial Redução de performance, falha de 16 horas componente sem criação de ponto único de falha, etc. (horário comercial) 4.Baixa Serviços de configuração, informações, Telefone/web 27').
source_page('doc_ocs_115_2021',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 dúvidas, etc. 27 horas Presencial 45 horas (horário comercial) 7.5 A tabela acima prevê tempo de resposta para atendimento via telefone/web (chamados relacionados a software ou hardware) e tempo de resposta para atendimento presencial (chamados relacionados a hardware). Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. Caso haja necessidade de atualização do software embarcado (firmware) que compõe a solução de comutadores SAN, este procedimento deverá ser realizado presencialmente. 7.6 Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Desta forma, por exemplo, um chamado de severidade 3, não dependente de atendimento presencial, aberto às 16h30 de uma segunda-feira, deverá ter seu atendimento iniciado até as 10h30 do dia seguinte. 7.7 Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente à faixa de prioridade determinada. 7.7.1 A contagem do tempo de resposta de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. 7.7.2 A extensão do tempo de resposta de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. 7.7.3 O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. 7.8 Na hipótese do não atendimento dos prazos estabelecidos no subitem 7.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 7.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: 28').
source_page('doc_ocs_115_2021',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 30% (trinta por cento) do pagamento CRÍTICA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 20% (vinte por cento) do pagamento ALTA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 10% (dez por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. 7.9 O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: 7.9.1 Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; 7.9.2 A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. 7.10 Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 8. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO 8.1 Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos: 8.1.1 Que continua autorizada a prestar o serviço de suporte técnico e atualização junto ao fabricante parceiro OEM Brocade dos 29').
source_page('doc_ocs_115_2021',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 comutadores SAN listados no item 3, caso a CONTRATADA não seja um dos fabricantes parceiros OEM Brocade. 8.1.2 Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA; 8.1.3 O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e 8.1.4 Que foram contratados junto ao fabricante parceiro OEM Brocade o suporte dos equipamentos listados no item 3 pelo período do Contrato. 8.2 Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários. 8.3 Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte. 9. PROPOSTA DE PREÇOS 9.1 O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução, de acordo com as exigências do edital e seus anexos. 9.2 Os preços deverão ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante. 9.3 As descrições constantes na planilha estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados. 9.4 O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução por até 46 (quarenta e seis) meses, conforme a planilha de formação de preços. 9.5 As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços. 30').
source_page('doc_ocs_115_2021',31,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 9.6 Serão exigidos, para aceitação da proposta, os seguintes requisitos: 9.6.1 Planilha de preços, conforme modelo de planilha fornecido; 9.6.2 Caso a LICITANTE não seja um dos fabricantes parceiros OEM Brocade, deverá apresentar declaração de que os serviços de suporte técnico serão contratados pela Licitante junto ao fabricante parceiro OEM Brocade, para todos os hardwares e softwares da solução, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante parceiro OEM Brocade para comercialização dos serviços ofertados, conforme modelo definido no item 18 destas Especificações Técnicas. 9.6.3 Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa. 9.7 É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados. 10. PAGAMENTOS 10.1 Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado: 10.1.1 O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.8 e 7.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; 10.1.1.1 A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. 10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis 31').
source_page('doc_ocs_115_2021',32,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 10.1..3 A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. 11. PENALIDADES 11.1 Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades: 11.1.1 Advertência; 11.1.2 Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificações Técnicas; 11.1.3 Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas. 11.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração. 11.2 O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO. 11.3 Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa. 11.4 A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado. 12. GARANTIA CONTRATUAL 12.1 A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. 13. VIGÊNCIA CONTRATUAL 32').
source_page('doc_ocs_115_2021',33,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 13.1 Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 12/05/2021 ou a contar da assinatura do Contrato, o que ocorrer por último, e se encerrará em 46 (quarenta e seis) meses. 14. REAJUSTE 14.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI. 15. OBRIGAÇÕES DA CONTRATADA 15.1 Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). 15.2 Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). 15.3 Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). 15.4 Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; 15.5 Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 15.6 Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; 33').
source_page('doc_ocs_115_2021',34,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 15.7 Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais; 15.8 Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; 15.9 Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; 15.10 Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; 15.11 Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4); 15.12 Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. 15.13 Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 16. VALOR ESTIMADO DA LICITAÇÃO 16.1 O valor global estimado para o objeto em tela é de R$ 945.674,44 (novecentos e quarenta e cinco mil, seiscentos e setenta e quatro reais e quarenta e quatro centavos). 34').
source_page('doc_ocs_115_2021',35,'PREGÃO ELETRÔNICO Nº 27/2021 - BNDES ANEXO II – PROPOSTA PREGÃO ELETRÔNICO Nº 27/2021 – BNDES LICITANTE: DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA. CNPJ: 03.535.902/0001-10 ENDEREÇO: Q SHS QUADRA 6 BLOCOS A AO F LOTE 1 - SETOR SHS QUADRA 06 CONJ A BLOCO A SALA 102 - ASA SUL – BRASÍLIA / DF – CEP: 70.322-915 TELEFONE: (21) 99467-1070 E-MAIL: marcelo.rosembrach@decision-tec.com.br REPRESENTANTE LEGAL: MARCELO ROSEMBRACH NACIONALIDADE: BRASILEIRA ESTADO CIVIL: CASADO PROFISSÃO: Gerente Executivo de Vendas - RJ FUNÇÃO NA SOCIEDADE: Funcionário - Gerente de Contas RG: 12815921 / 18-10-2000 / DETRANRJ CPF: 095.199.897-81 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA CNPJ: 03.535.902/0001-10 ENDEREÇO: Q SHS QUADRA 6 BLOCOS A AO F LOTE 1 - SETOR SHS QUADRA 06 CONJ A BLOCO A SALA 102 - ASA SUL – BRASÍLIA / DF – CEP: 70.322-915 DESCRIÇÃO DO OBJETO: Contratação de serviços de suporte técnico para a solução de comutadores SAN (storage) do BNDES, compreendendo as atividades de atualização de software e manutenção de hardware.').
source_page('doc_ocs_115_2021',36,'O Licitante DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 479.998,96 (Quatrocentos e setenta nove mil, novecentos e noventa oito reais e noventa seis centavos), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro, 10 de junho de 2021. . Representante Legal da Sociedade: ______________________________ Nome: MARCELO ROSEMBRACH | Cargo: Gerente Executivo de Vendas - RJ CPF: 095.199.897-81 | Telefone: 21 99467-1070 | E-mail: marcelo.rosembrach@decision- tec.com.br | ID: 12815921 / 18-10-2000 / DETRANRJ').
source_page('doc_ocs_115_2021',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 - BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocaçãodo Risco Mitigadoras Risco Risco Atinente Atraso na execução do objeto contratual por Período sem Diligência da Contratada Ao Tempo da culpa da Contratada. cobertura dos Contratada na Execução serviços de execução suporte e contratual. aplicação de penalidades. Fatos retardadores ou impeditivos da execução Período sem Planejamento Contratada do Contrato próprios do risco ordinário da cobertura dos empresarial. atividade empresarial ou da execução. serviços de suporte. Atraso na execução do objeto contratual por Período sem Cumprimento BNDES culpa do BNDES cobertura dos pelo BNDES das serviços de atividades suporte. necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução Aumento do custo Revisão de BNDES do Contrato que não estejam na sua álea do produto e/ou do preço. ordinária, tais como fatos do príncipe, caso serviço. fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Risco da Alteração de enquadramento tributário, em Aumento ou Planejamento Contratada Atividade razão do resultado ou de mudança da atividade diminuição do tributário. Empresarial empresarial, bem como por erro da Contratada lucro da na avaliação da hipótese de incidência Contratada. tributária. Variação da taxa de câmbio Aumento do custo Instrumentos Contratada do produto e/ou do financeiros serviço. de proteção cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual BNDES desenvolvimento da atividade empresarial em do produto e/ou do de preço. geral e para a execução do objeto em serviço. particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na Planejamento Contratado linha anterior, quando superior ao índice de empresarial. reajuste previsto na Cláusula de Equilíbrio Aumento do custo Econômico- Financeiro do Contrato. do produto e/ou do serviço. 37').
source_page('doc_ocs_115_2021',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Riscos Responsabilização do BNDES por verbas Geração de custos Ressarcimento, Contratada Trabalhista e trabalhistas e previdenciárias dos profissionais trabalhistas e/ou pela Contratada, Previdenciário da Contratada alocados na execução do objeto previdenciários ou retenção de contratual. para o BNDES, pagamento e além de eventuais compensação honorários com valores a advocatícios, esta devidos, da multas e verbas quantia sucumbenciais. despendida pelo BNDES. Risco Responsabilização do BNDES por Débito ou Ressarcimento, Contratada Tributário recolhimento indevido em valor menor ou maior crédito tributário pela Contratada, e Fiscal (não que o necessário, ou ainda de ausência de ou fiscal (não ou retenção de tributário). recolhimento, quando devido, sem que haja tributário). pagamento e culpa do BNDES. compensação com valores a esta devidos, da quantia despendida pelo BNDES. 38').
source_page('doc_ocs_115_2021',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 - BNDES ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 115/2021 - SRM 4400004655, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 39').
source_page('doc_ocs_115_2021',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 115/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 115/2021, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 115/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 115/2021, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 40').
source_page('doc_ocs_115_2021',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete, no âmbito do CONTRATO objeto do presente Termo, a apresentar às EMPRESAS DO SISTEMA BNDES declaração individual de adesão e aceitação das Cláusulas do TERMO DE CONFIDENCIALIDADE para Profissionais, de cada integrante ou participante da Equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 115/2021. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Contratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 41').
source_page('doc_ocs_115_2021',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 - BNDES ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS _____, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 115/2021 - SRM 4400004655, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por sociedade que preste serviço às EMPRESAS DO SISTEMA BNDES; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos e serviços, desenvolvidas pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 42').
source_page('doc_ocs_115_2021',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 115/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 115/2021, a tratá-la diferentemente. Em hipótese alguma, a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 115/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 43').
source_page('doc_ocs_115_2021',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 115/2021, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 44').
instance_of('contrato_ocs_115_2021','legal_service_agreement').
instance_of('c115_2021_provider','agent').
instance_of('c115_2021_customer','agent').
contract('contrato_ocs_115_2021').
plays_role('c115_2021_provider','hired_service_provider_role','contrato_ocs_115_2021').
plays_role('c115_2021_customer','service_customer_role','contrato_ocs_115_2021').
contract_metadata('contrato_ocs_115_2021','numero_ocs','115/2021').
contract_metadata_source('contrato_ocs_115_2021','numero_ocs','doc_ocs_115_2021',1).
contract_metadata('contrato_ocs_115_2021','numero_sap','4400004655').
contract_metadata_source('contrato_ocs_115_2021','numero_sap','doc_ocs_115_2021',1).
contract_metadata('contrato_ocs_115_2021','contratado','DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA.').
contract_metadata_source('contrato_ocs_115_2021','contratado','doc_ocs_115_2021',1).
contract_metadata('contrato_ocs_115_2021','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_115_2021','contratante','doc_ocs_115_2021',1).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00001','Preambulo','CONTRATO SAP Nº 4400004655').
clause_of('c115_2021_main_00001','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',1,'Preambulo','CONTRATO SAP Nº 4400004655').
contract_source_location('doc_ocs_115_2021',1,pages([1])).
contract_provenance('c115_2021_main_00001','doc_ocs_115_2021',paragraphs([1])).
contract_provenance_page('c115_2021_main_00001','doc_ocs_115_2021',pages([1])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., NA FORMA ABAIXO:').
clause_of('c115_2021_main_00002','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_115_2021',2,pages([1])).
contract_provenance('c115_2021_main_00002','doc_ocs_115_2021',paragraphs([2])).
contract_provenance_page('c115_2021_main_00002','doc_ocs_115_2021',pages([1])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., com sede em Setor Hoteleiro Sul, QUADRA 06, CONJUNTO A, BLOCO A, SALA 102, ASA SUL, BRASÍLIA/DF– CEP 70.322-915, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.535.902/0001-10, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 027/2021 - BNDES, autorizado em 27/05/2021, por intermédio da IP ATI/DESET nº 011/2021, de 26/05/2021, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c115_2021_main_00003','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., com sede em Setor Hoteleiro Sul, QUADRA 06, CONJUNTO A, BLOCO A, SALA 102, ASA SUL, BRASÍLIA/DF– CEP 70.322-915, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.535.902/0001-10, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 027/2021 - BNDES, autorizado em 27/05/2021, por intermédio da IP ATI/DESET nº 011/2021, de 26/05/2021, conforme previsão orçamentária sob rubrica n° 3101700010, centro de custo nº BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_115_2021',3,pages([1])).
contract_provenance('c115_2021_main_00003','doc_ocs_115_2021',paragraphs([3])).
contract_provenance_page('c115_2021_main_00003','doc_ocs_115_2021',pages([1])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para a solução de comutadores SAN (storage) do BNDES, compreendendo as atividades de atualização de software e manutenção de hardware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 27/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c115_2021_main_00004','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para a solução de comutadores SAN (storage) do BNDES, compreendendo as atividades de atualização de software e manutenção de hardware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 27/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_115_2021',4,pages([1])).
contract_provenance('c115_2021_main_00004','doc_ocs_115_2021',paragraphs([4])).
contract_provenance_page('c115_2021_main_00004','doc_ocs_115_2021',pages([1])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00005','CLÁUSULA PRIMEIRA – OBJETO','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00005','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',5,'CLÁUSULA PRIMEIRA – OBJETO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',5,pages([1])).
contract_provenance('c115_2021_main_00005','doc_ocs_115_2021',paragraphs([5])).
contract_provenance_page('c115_2021_main_00005','doc_ocs_115_2021',pages([1])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00006','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 46 (quarenta e seis) meses, a contar da data de sua assinatura.').
clause_of('c115_2021_main_00006','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',6,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 46 (quarenta e seis) meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_115_2021',6,pages([2])).
contract_provenance('c115_2021_main_00006','doc_ocs_115_2021',paragraphs([6])).
contract_provenance_page('c115_2021_main_00006','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00007','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c115_2021_main_00007','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',7,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO','A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_115_2021',7,pages([2])).
contract_provenance('c115_2021_main_00007','doc_ocs_115_2021',paragraphs([7])).
contract_provenance_page('c115_2021_main_00007','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c115_2021_main_00008','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_115_2021',8,pages([2])).
contract_provenance('c115_2021_main_00008','doc_ocs_115_2021',paragraphs([8])).
contract_provenance_page('c115_2021_main_00008','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00009','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c115_2021_main_00009','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',9,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_115_2021',9,pages([2])).
contract_provenance('c115_2021_main_00009','doc_ocs_115_2021',paragraphs([9])).
contract_provenance_page('c115_2021_main_00009','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00010','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c115_2021_main_00010','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',10,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através da Comissão de Recebimento, com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_115_2021',10,pages([2])).
contract_provenance('c115_2021_main_00010','doc_ocs_115_2021',paragraphs([10])).
contract_provenance_page('c115_2021_main_00010','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00011','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 479.998,96 (quatrocentos e setenta nove mil, novecentos e noventa oito reais e noventa seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c115_2021_main_00011','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',11,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de até R$ 479.998,96 (quatrocentos e setenta nove mil, novecentos e noventa oito reais e noventa seis centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_115_2021',11,pages([2])).
contract_provenance('c115_2021_main_00011','doc_ocs_115_2021',paragraphs([11])).
contract_provenance_page('c115_2021_main_00011','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00012','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c115_2021_main_00012','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',12,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_115_2021',12,pages([2])).
contract_provenance('c115_2021_main_00012','doc_ocs_115_2021',paragraphs([12])).
contract_provenance_page('c115_2021_main_00012','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00013','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c115_2021_main_00013','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',13,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_115_2021',13,pages([2])).
contract_provenance('c115_2021_main_00013','doc_ocs_115_2021',paragraphs([13])).
contract_provenance_page('c115_2021_main_00013','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00014','CLÁUSULA SEXTA – PREÇO','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00014','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',14,'CLÁUSULA SEXTA – PREÇO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',14,pages([2])).
contract_provenance('c115_2021_main_00014','doc_ocs_115_2021',paragraphs([14])).
contract_provenance_page('c115_2021_main_00014','doc_ocs_115_2021',pages([2])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00015','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c115_2021_main_00015','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',15,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_115_2021',15,pages([3])).
contract_provenance('c115_2021_main_00015','doc_ocs_115_2021',paragraphs([15])).
contract_provenance_page('c115_2021_main_00015','doc_ocs_115_2021',pages([3])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00016','CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c115_2021_main_00016','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',16,'CLÁUSULA SEXTA – PREÇO','Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_115_2021',16,pages([3])).
contract_provenance('c115_2021_main_00016','doc_ocs_115_2021',paragraphs([16])).
contract_provenance_page('c115_2021_main_00016','doc_ocs_115_2021',pages([3])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00017','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c115_2021_main_00017','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',17,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, mensalmente, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_115_2021',17,pages([3])).
contract_provenance('c115_2021_main_00017','doc_ocs_115_2021',paragraphs([17])).
contract_provenance_page('c115_2021_main_00017','doc_ocs_115_2021',pages([3])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00018','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c115_2021_main_00018','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',18,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_115_2021',18,pages([3])).
contract_provenance('c115_2021_main_00018','doc_ocs_115_2021',paragraphs([18])).
contract_provenance_page('c115_2021_main_00018','doc_ocs_115_2021',pages([3])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c115_2021_main_00019','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',19,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_115_2021',19,pages([3])).
contract_provenance('c115_2021_main_00019','doc_ocs_115_2021',paragraphs([19])).
contract_provenance_page('c115_2021_main_00019','doc_ocs_115_2021',pages([3])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c115_2021_main_00020','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',20,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_115_2021',20,pages([3])).
contract_provenance('c115_2021_main_00020','doc_ocs_115_2021',paragraphs([20])).
contract_provenance_page('c115_2021_main_00020','doc_ocs_115_2021',pages([3])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00021','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',21,'CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',21,pages([3])).
contract_provenance('c115_2021_main_00021','doc_ocs_115_2021',paragraphs([21])).
contract_provenance_page('c115_2021_main_00021','doc_ocs_115_2021',pages([3])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c115_2021_main_00022','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',22,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_115_2021',22,pages([4])).
contract_provenance('c115_2021_main_00022','doc_ocs_115_2021',paragraphs([22])).
contract_provenance_page('c115_2021_main_00022','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c115_2021_main_00023','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',23,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_115_2021',23,pages([4])).
contract_provenance('c115_2021_main_00023','doc_ocs_115_2021',paragraphs([23])).
contract_provenance_page('c115_2021_main_00023','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c115_2021_main_00024','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',24,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_115_2021',24,pages([4])).
contract_provenance('c115_2021_main_00024','doc_ocs_115_2021',paragraphs([24])).
contract_provenance_page('c115_2021_main_00024','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
clause_of('c115_2021_main_00025','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',25,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número SAP do Contrato;').
contract_source_location('doc_ocs_115_2021',25,pages([4])).
contract_provenance('c115_2021_main_00025','doc_ocs_115_2021',paragraphs([25])).
contract_provenance_page('c115_2021_main_00025','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c115_2021_main_00026','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',26,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_115_2021',26,pages([4])).
contract_provenance('c115_2021_main_00026','doc_ocs_115_2021',paragraphs([26])).
contract_provenance_page('c115_2021_main_00026','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c115_2021_main_00027','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',27,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_115_2021',27,pages([4])).
contract_provenance('c115_2021_main_00027','doc_ocs_115_2021',paragraphs([27])).
contract_provenance_page('c115_2021_main_00027','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c115_2021_main_00028','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',28,'CLÁUSULA SÉTIMA – PAGAMENTO','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_115_2021',28,pages([4])).
contract_provenance('c115_2021_main_00028','doc_ocs_115_2021',paragraphs([28])).
contract_provenance_page('c115_2021_main_00028','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
clause_of('c115_2021_main_00029','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',29,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_115_2021',29,pages([4])).
contract_provenance('c115_2021_main_00029','doc_ocs_115_2021',paragraphs([29])).
contract_provenance_page('c115_2021_main_00029','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c115_2021_main_00030','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',30,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_115_2021',30,pages([4])).
contract_provenance('c115_2021_main_00030','doc_ocs_115_2021',paragraphs([30])).
contract_provenance_page('c115_2021_main_00030','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c115_2021_main_00031','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',31,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_115_2021',31,pages([4])).
contract_provenance('c115_2021_main_00031','doc_ocs_115_2021',paragraphs([31])).
contract_provenance_page('c115_2021_main_00031','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c115_2021_main_00032','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',32,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_115_2021',32,pages([4])).
contract_provenance('c115_2021_main_00032','doc_ocs_115_2021',paragraphs([32])).
contract_provenance_page('c115_2021_main_00032','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c115_2021_main_00033','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',33,'CLÁUSULA SÉTIMA – PAGAMENTO','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_115_2021',33,pages([4])).
contract_provenance('c115_2021_main_00033','doc_ocs_115_2021',paragraphs([33])).
contract_provenance_page('c115_2021_main_00033','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c115_2021_main_00034','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',34,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_115_2021',34,pages([4])).
contract_provenance('c115_2021_main_00034','doc_ocs_115_2021',paragraphs([34])).
contract_provenance_page('c115_2021_main_00034','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c115_2021_main_00035','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',35,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_115_2021',35,pages([4])).
contract_provenance('c115_2021_main_00035','doc_ocs_115_2021',paragraphs([35])).
contract_provenance_page('c115_2021_main_00035','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c115_2021_main_00036','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',36,'CLÁUSULA SÉTIMA – PAGAMENTO','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_115_2021',36,pages([4])).
contract_provenance('c115_2021_main_00036','doc_ocs_115_2021',paragraphs([36])).
contract_provenance_page('c115_2021_main_00036','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c115_2021_main_00037','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',37,'CLÁUSULA SÉTIMA – PAGAMENTO','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_115_2021',37,pages([4])).
contract_provenance('c115_2021_main_00037','doc_ocs_115_2021',paragraphs([37])).
contract_provenance_page('c115_2021_main_00037','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c115_2021_main_00038','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',38,'CLÁUSULA SÉTIMA – PAGAMENTO','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_115_2021',38,pages([4])).
contract_provenance('c115_2021_main_00038','doc_ocs_115_2021',paragraphs([38])).
contract_provenance_page('c115_2021_main_00038','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c115_2021_main_00039','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',39,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_115_2021',39,pages([4])).
contract_provenance('c115_2021_main_00039','doc_ocs_115_2021',paragraphs([39])).
contract_provenance_page('c115_2021_main_00039','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00040','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',40,'CLÁUSULA SÉTIMA – PAGAMENTO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',40,pages([4])).
contract_provenance('c115_2021_main_00040','doc_ocs_115_2021',paragraphs([40])).
contract_provenance_page('c115_2021_main_00040','doc_ocs_115_2021',pages([4])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c115_2021_main_00041','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_115_2021',41,pages([5])).
contract_provenance('c115_2021_main_00041','doc_ocs_115_2021',paragraphs([41])).
contract_provenance_page('c115_2021_main_00041','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00042','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c115_2021_main_00042','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',42,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecida, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_115_2021',42,pages([5])).
contract_provenance('c115_2021_main_00042','doc_ocs_115_2021',paragraphs([42])).
contract_provenance_page('c115_2021_main_00042','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00043','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c115_2021_main_00043','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',43,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_115_2021',43,pages([5])).
contract_provenance('c115_2021_main_00043','doc_ocs_115_2021',paragraphs([43])).
contract_provenance_page('c115_2021_main_00043','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00044','CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c115_2021_main_00044','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',44,'CLÁUSULA SÉTIMA – PAGAMENTO','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_115_2021',44,pages([5])).
contract_provenance('c115_2021_main_00044','doc_ocs_115_2021',paragraphs([44])).
contract_provenance_page('c115_2021_main_00044','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00045','CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c115_2021_main_00045','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',45,'CLÁUSULA SÉTIMA – PAGAMENTO','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_115_2021',45,pages([5])).
contract_provenance('c115_2021_main_00045','doc_ocs_115_2021',paragraphs([45])).
contract_provenance_page('c115_2021_main_00045','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00046','CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c115_2021_main_00046','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',46,'CLÁUSULA SÉTIMA – PAGAMENTO','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_115_2021',46,pages([5])).
contract_provenance('c115_2021_main_00046','doc_ocs_115_2021',paragraphs([46])).
contract_provenance_page('c115_2021_main_00046','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00047','CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c115_2021_main_00047','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',47,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_115_2021',47,pages([5])).
contract_provenance('c115_2021_main_00047','doc_ocs_115_2021',paragraphs([47])).
contract_provenance_page('c115_2021_main_00047','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00048','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c115_2021_main_00048','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',48,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_115_2021',48,pages([5])).
contract_provenance('c115_2021_main_00048','doc_ocs_115_2021',paragraphs([48])).
contract_provenance_page('c115_2021_main_00048','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00049','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c115_2021_main_00049','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',49,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_115_2021',49,pages([5])).
contract_provenance('c115_2021_main_00049','doc_ocs_115_2021',paragraphs([49])).
contract_provenance_page('c115_2021_main_00049','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00050','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00050','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',50,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',50,pages([5])).
contract_provenance('c115_2021_main_00050','doc_ocs_115_2021',paragraphs([50])).
contract_provenance_page('c115_2021_main_00050','doc_ocs_115_2021',pages([5])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00051','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c115_2021_main_00051','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',51,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Terceiro Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_115_2021',51,pages([6])).
contract_provenance('c115_2021_main_00051','doc_ocs_115_2021',paragraphs([51])).
contract_provenance_page('c115_2021_main_00051','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c115_2021_main_00052','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_115_2021',52,pages([6])).
contract_provenance('c115_2021_main_00052','doc_ocs_115_2021',paragraphs([52])).
contract_provenance_page('c115_2021_main_00052','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/06/2021, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do índice ICTI (Índice de Custo de Tecnologia da Informação) acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c115_2021_main_00053','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 10/06/2021, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do índice ICTI (Índice de Custo de Tecnologia da Informação) acumulado, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_115_2021',53,pages([6])).
contract_provenance('c115_2021_main_00053','doc_ocs_115_2021',paragraphs([53])).
contract_provenance_page('c115_2021_main_00053','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c115_2021_main_00054','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_115_2021',54,pages([6])).
contract_provenance('c115_2021_main_00054','doc_ocs_115_2021',paragraphs([54])).
contract_provenance_page('c115_2021_main_00054','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c115_2021_main_00055','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_115_2021',55,pages([6])).
contract_provenance('c115_2021_main_00055','doc_ocs_115_2021',paragraphs([55])).
contract_provenance_page('c115_2021_main_00055','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c115_2021_main_00056','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_115_2021',56,pages([6])).
contract_provenance('c115_2021_main_00056','doc_ocs_115_2021',paragraphs([56])).
contract_provenance_page('c115_2021_main_00056','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c115_2021_main_00057','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_115_2021',57,pages([6])).
contract_provenance('c115_2021_main_00057','doc_ocs_115_2021',paragraphs([57])).
contract_provenance_page('c115_2021_main_00057','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de').
clause_of('c115_2021_main_00058','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de').
contract_source_location('doc_ocs_115_2021',58,pages([6])).
contract_provenance('c115_2021_main_00058','doc_ocs_115_2021',paragraphs([58])).
contract_provenance_page('c115_2021_main_00058','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00059','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',59,pages([6])).
contract_provenance('c115_2021_main_00059','doc_ocs_115_2021',paragraphs([59])).
contract_provenance_page('c115_2021_main_00059','doc_ocs_115_2021',pages([6])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c115_2021_main_00060','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_115_2021',60,pages([7])).
contract_provenance('c115_2021_main_00060','doc_ocs_115_2021',paragraphs([60])).
contract_provenance_page('c115_2021_main_00060','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c115_2021_main_00061','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_115_2021',61,pages([7])).
contract_provenance('c115_2021_main_00061','doc_ocs_115_2021',paragraphs([61])).
contract_provenance_page('c115_2021_main_00061','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00062','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c115_2021_main_00062','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',62,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_115_2021',62,pages([7])).
contract_provenance('c115_2021_main_00062','doc_ocs_115_2021',paragraphs([62])).
contract_provenance_page('c115_2021_main_00062','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00063','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c115_2021_main_00063','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',63,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_115_2021',63,pages([7])).
contract_provenance('c115_2021_main_00063','doc_ocs_115_2021',paragraphs([63])).
contract_provenance_page('c115_2021_main_00063','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00064','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c115_2021_main_00064','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',64,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_115_2021',64,pages([7])).
contract_provenance('c115_2021_main_00064','doc_ocs_115_2021',paragraphs([64])).
contract_provenance_page('c115_2021_main_00064','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00065','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c115_2021_main_00065','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',65,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_115_2021',65,pages([7])).
contract_provenance('c115_2021_main_00065','doc_ocs_115_2021',paragraphs([65])).
contract_provenance_page('c115_2021_main_00065','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00066','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c115_2021_main_00066','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',66,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_115_2021',66,pages([7])).
contract_provenance('c115_2021_main_00066','doc_ocs_115_2021',paragraphs([66])).
contract_provenance_page('c115_2021_main_00066','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00067','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c115_2021_main_00067','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',67,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_115_2021',67,pages([7])).
contract_provenance('c115_2021_main_00067','doc_ocs_115_2021',paragraphs([67])).
contract_provenance_page('c115_2021_main_00067','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00068','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c115_2021_main_00068','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',68,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_115_2021',68,pages([7])).
contract_provenance('c115_2021_main_00068','doc_ocs_115_2021',paragraphs([68])).
contract_provenance_page('c115_2021_main_00068','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 23.999,94 (vinte e três mil, novecentos e noventa e nove reais e noventa e quatro centavos), AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00069','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',69,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 23.999,94 (vinte e três mil, novecentos e noventa e nove reais e noventa e quatro centavos), AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',69,pages([7])).
contract_provenance('c115_2021_main_00069','doc_ocs_115_2021',paragraphs([69])).
contract_provenance_page('c115_2021_main_00069','doc_ocs_115_2021',pages([7])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c115_2021_main_00070','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_115_2021',70,pages([8])).
contract_provenance('c115_2021_main_00070','doc_ocs_115_2021',paragraphs([70])).
contract_provenance_page('c115_2021_main_00070','doc_ocs_115_2021',pages([8])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c115_2021_main_00071','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_115_2021',71,pages([8])).
contract_provenance('c115_2021_main_00071','doc_ocs_115_2021',paragraphs([71])).
contract_provenance_page('c115_2021_main_00071','doc_ocs_115_2021',pages([8])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c115_2021_main_00072','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_115_2021',72,pages([8])).
contract_provenance('c115_2021_main_00072','doc_ocs_115_2021',paragraphs([72])).
contract_provenance_page('c115_2021_main_00072','doc_ocs_115_2021',pages([8])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c115_2021_main_00073','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_115_2021',73,pages([8])).
contract_provenance('c115_2021_main_00073','doc_ocs_115_2021',paragraphs([73])).
contract_provenance_page('c115_2021_main_00073','doc_ocs_115_2021',pages([8])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c115_2021_main_00074','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_115_2021',74,pages([8])).
contract_provenance('c115_2021_main_00074','doc_ocs_115_2021',paragraphs([74])).
contract_provenance_page('c115_2021_main_00074','doc_ocs_115_2021',pages([8])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c115_2021_main_00075','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_115_2021',75,pages([8])).
contract_provenance('c115_2021_main_00075','doc_ocs_115_2021',paragraphs([75])).
contract_provenance_page('c115_2021_main_00075','doc_ocs_115_2021',pages([8])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00076','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',76,pages([8])).
contract_provenance('c115_2021_main_00076','doc_ocs_115_2021',paragraphs([76])).
contract_provenance_page('c115_2021_main_00076','doc_ocs_115_2021',pages([8])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c115_2021_main_00077','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_115_2021',77,pages([9])).
contract_provenance('c115_2021_main_00077','doc_ocs_115_2021',paragraphs([77])).
contract_provenance_page('c115_2021_main_00077','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c115_2021_main_00078','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_115_2021',78,pages([9])).
contract_provenance('c115_2021_main_00078','doc_ocs_115_2021',paragraphs([78])).
contract_provenance_page('c115_2021_main_00078','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00079','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c115_2021_main_00079','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',79,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_115_2021',79,pages([9])).
contract_provenance('c115_2021_main_00079','doc_ocs_115_2021',paragraphs([79])).
contract_provenance_page('c115_2021_main_00079','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00080','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c115_2021_main_00080','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',80,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_115_2021',80,pages([9])).
contract_provenance('c115_2021_main_00080','doc_ocs_115_2021',paragraphs([80])).
contract_provenance_page('c115_2021_main_00080','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00081','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c115_2021_main_00081','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',81,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_115_2021',81,pages([9])).
contract_provenance('c115_2021_main_00081','doc_ocs_115_2021',paragraphs([81])).
contract_provenance_page('c115_2021_main_00081','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00082','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c115_2021_main_00082','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',82,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_115_2021',82,pages([9])).
contract_provenance('c115_2021_main_00082','doc_ocs_115_2021',paragraphs([82])).
contract_provenance_page('c115_2021_main_00082','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00083','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c115_2021_main_00083','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',83,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_115_2021',83,pages([9])).
contract_provenance('c115_2021_main_00083','doc_ocs_115_2021',paragraphs([83])).
contract_provenance_page('c115_2021_main_00083','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c115_2021_main_00084','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',84,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_115_2021',84,pages([9])).
contract_provenance('c115_2021_main_00084','doc_ocs_115_2021',paragraphs([84])).
contract_provenance_page('c115_2021_main_00084','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c115_2021_main_00085','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_115_2021',85,pages([9])).
contract_provenance('c115_2021_main_00085','doc_ocs_115_2021',paragraphs([85])).
contract_provenance_page('c115_2021_main_00085','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00086','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',86,pages([9])).
contract_provenance('c115_2021_main_00086','doc_ocs_115_2021',paragraphs([86])).
contract_provenance_page('c115_2021_main_00086','doc_ocs_115_2021',pages([9])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c115_2021_main_00087','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_115_2021',87,pages([10])).
contract_provenance('c115_2021_main_00087','doc_ocs_115_2021',paragraphs([87])).
contract_provenance_page('c115_2021_main_00087','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c115_2021_main_00088','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_115_2021',88,pages([10])).
contract_provenance('c115_2021_main_00088','doc_ocs_115_2021',paragraphs([88])).
contract_provenance_page('c115_2021_main_00088','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c115_2021_main_00089','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_115_2021',89,pages([10])).
contract_provenance('c115_2021_main_00089','doc_ocs_115_2021',paragraphs([89])).
contract_provenance_page('c115_2021_main_00089','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c115_2021_main_00090','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. apresentar, em até 10 dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_115_2021',90,pages([10])).
contract_provenance('c115_2021_main_00090','doc_ocs_115_2021',paragraphs([90])).
contract_provenance_page('c115_2021_main_00090','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c115_2021_main_00091','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusive honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_115_2021',91,pages([10])).
contract_provenance('c115_2021_main_00091','doc_ocs_115_2021',paragraphs([91])).
contract_provenance_page('c115_2021_main_00091','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c115_2021_main_00092','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_115_2021',92,pages([10])).
contract_provenance('c115_2021_main_00092','doc_ocs_115_2021',paragraphs([92])).
contract_provenance_page('c115_2021_main_00092','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c115_2021_main_00093','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_115_2021',93,pages([10])).
contract_provenance('c115_2021_main_00093','doc_ocs_115_2021',paragraphs([93])).
contract_provenance_page('c115_2021_main_00093','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
clause_of('c115_2021_main_00094','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
contract_source_location('doc_ocs_115_2021',94,pages([10])).
contract_provenance('c115_2021_main_00094','doc_ocs_115_2021',paragraphs([94])).
contract_provenance_page('c115_2021_main_00094','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
clause_of('c115_2021_main_00095','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVI. manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
contract_source_location('doc_ocs_115_2021',95,pages([10])).
contract_provenance('c115_2021_main_00095','doc_ocs_115_2021',paragraphs([95])).
contract_provenance_page('c115_2021_main_00095','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
clause_of('c115_2021_main_00096','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVII. informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
contract_source_location('doc_ocs_115_2021',96,pages([10])).
contract_provenance('c115_2021_main_00096','doc_ocs_115_2021',paragraphs([96])).
contract_provenance_page('c115_2021_main_00096','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c115_2021_main_00097','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XVIII. assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_source_location('doc_ocs_115_2021',97,pages([10])).
contract_provenance('c115_2021_main_00097','doc_ocs_115_2021',paragraphs([97])).
contract_provenance_page('c115_2021_main_00097','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00098','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIX. manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',98,pages([10])).
contract_provenance('c115_2021_main_00098','doc_ocs_115_2021',paragraphs([98])).
contract_provenance_page('c115_2021_main_00098','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c115_2021_main_00099','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XX. adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
contract_source_location('doc_ocs_115_2021',99,pages([11])).
contract_provenance('c115_2021_main_00099','doc_ocs_115_2021',paragraphs([99])).
contract_provenance_page('c115_2021_main_00099','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c115_2021_main_00100','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXI. não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_115_2021',100,pages([11])).
contract_provenance('c115_2021_main_00100','doc_ocs_115_2021',paragraphs([100])).
contract_provenance_page('c115_2021_main_00100','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c115_2021_main_00101','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXII. devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
contract_source_location('doc_ocs_115_2021',101,pages([11])).
contract_provenance('c115_2021_main_00101','doc_ocs_115_2021',paragraphs([101])).
contract_provenance_page('c115_2021_main_00101','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
clause_of('c115_2021_main_00102','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIII. indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo- os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
contract_source_location('doc_ocs_115_2021',102,pages([11])).
contract_provenance('c115_2021_main_00102','doc_ocs_115_2021',paragraphs([102])).
contract_provenance_page('c115_2021_main_00102','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIV. notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c115_2021_main_00103','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXIV. notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
contract_source_location('doc_ocs_115_2021',103,pages([11])).
contract_provenance('c115_2021_main_00103','doc_ocs_115_2021',paragraphs([103])).
contract_provenance_page('c115_2021_main_00103','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXV. além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c115_2021_main_00104','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XXV. além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_source_location('doc_ocs_115_2021',104,pages([11])).
contract_provenance('c115_2021_main_00104','doc_ocs_115_2021',paragraphs([104])).
contract_provenance_page('c115_2021_main_00104','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c115_2021_main_00105','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',105,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_115_2021',105,pages([11])).
contract_provenance('c115_2021_main_00105','doc_ocs_115_2021',paragraphs([105])).
contract_provenance_page('c115_2021_main_00105','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c115_2021_main_00106','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',106,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_115_2021',106,pages([11])).
contract_provenance('c115_2021_main_00106','doc_ocs_115_2021',paragraphs([106])).
contract_provenance_page('c115_2021_main_00106','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c115_2021_main_00107','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',107,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_115_2021',107,pages([11])).
contract_provenance('c115_2021_main_00107','doc_ocs_115_2021',paragraphs([107])).
contract_provenance_page('c115_2021_main_00107','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c115_2021_main_00108','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',108,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_115_2021',108,pages([11])).
contract_provenance('c115_2021_main_00108','doc_ocs_115_2021',paragraphs([108])).
contract_provenance_page('c115_2021_main_00108','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c115_2021_main_00109','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',109,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_115_2021',109,pages([11])).
contract_provenance('c115_2021_main_00109','doc_ocs_115_2021',paragraphs([109])).
contract_provenance_page('c115_2021_main_00109','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00110','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',110,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e a Política AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',110,pages([11])).
contract_provenance('c115_2021_main_00110','doc_ocs_115_2021',paragraphs([110])).
contract_provenance_page('c115_2021_main_00110','doc_ocs_115_2021',pages([11])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
clause_of('c115_2021_main_00111','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',111,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Corporativa Anticorrupção do Sistema BNDES, assegurando-se de que seus representantes, administradores e todos os profissionais envolvidos na execução do objeto pautem seu comportamento e sua atuação pelos princípios neles constantes; e').
contract_source_location('doc_ocs_115_2021',111,pages([12])).
contract_provenance('c115_2021_main_00111','doc_ocs_115_2021',paragraphs([111])).
contract_provenance_page('c115_2021_main_00111','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00112','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
clause_of('c115_2021_main_00112','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',112,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição.').
contract_source_location('doc_ocs_115_2021',112,pages([12])).
contract_provenance('c115_2021_main_00112','doc_ocs_115_2021',paragraphs([112])).
contract_provenance_page('c115_2021_main_00112','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c115_2021_main_00113','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_115_2021',113,pages([12])).
contract_provenance('c115_2021_main_00113','doc_ocs_115_2021',paragraphs([113])).
contract_provenance_page('c115_2021_main_00113','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c115_2021_main_00114','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_115_2021',114,pages([12])).
contract_provenance('c115_2021_main_00114','doc_ocs_115_2021',paragraphs([114])).
contract_provenance_page('c115_2021_main_00114','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c115_2021_main_00115','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES e da Política Corporativa Anticorrupção do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_115_2021',115,pages([12])).
contract_provenance('c115_2021_main_00115','doc_ocs_115_2021',paragraphs([115])).
contract_provenance_page('c115_2021_main_00115','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c115_2021_main_00116','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_115_2021',116,pages([12])).
contract_provenance('c115_2021_main_00116','doc_ocs_115_2021',paragraphs([116])).
contract_provenance_page('c115_2021_main_00116','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00117','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c115_2021_main_00117','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',117,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_115_2021',117,pages([12])).
contract_provenance('c115_2021_main_00117','doc_ocs_115_2021',paragraphs([117])).
contract_provenance_page('c115_2021_main_00117','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00118','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c115_2021_main_00118','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',118,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_115_2021',118,pages([12])).
contract_provenance('c115_2021_main_00118','doc_ocs_115_2021',paragraphs([118])).
contract_provenance_page('c115_2021_main_00118','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c115_2021_main_00119','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',119,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_115_2021',119,pages([12])).
contract_provenance('c115_2021_main_00119','doc_ocs_115_2021',paragraphs([119])).
contract_provenance_page('c115_2021_main_00119','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c115_2021_main_00120','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',120,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_115_2021',120,pages([12])).
contract_provenance('c115_2021_main_00120','doc_ocs_115_2021',paragraphs([120])).
contract_provenance_page('c115_2021_main_00120','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00121','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',121,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',121,pages([12])).
contract_provenance('c115_2021_main_00121','doc_ocs_115_2021',paragraphs([121])).
contract_provenance_page('c115_2021_main_00121','doc_ocs_115_2021',pages([12])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00122','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c115_2021_main_00122','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',122,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê-las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_115_2021',122,pages([13])).
contract_provenance('c115_2021_main_00122','doc_ocs_115_2021',paragraphs([122])).
contract_provenance_page('c115_2021_main_00122','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00123','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c115_2021_main_00123','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',123,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_115_2021',123,pages([13])).
contract_provenance('c115_2021_main_00123','doc_ocs_115_2021',paragraphs([123])).
contract_provenance_page('c115_2021_main_00123','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00124','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante Edital (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c115_2021_main_00124','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',124,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante Edital (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_115_2021',124,pages([13])).
contract_provenance('c115_2021_main_00124','doc_ocs_115_2021',paragraphs([124])).
contract_provenance_page('c115_2021_main_00124','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00125','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Edital (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c115_2021_main_00125','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',125,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Edital (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_115_2021',125,pages([13])).
contract_provenance('c115_2021_main_00125','doc_ocs_115_2021',paragraphs([125])).
contract_provenance_page('c115_2021_main_00125','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
clause_of('c115_2021_main_00126','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',126,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas corretas de segurança sob o aspecto técnico, jurídico e administrativo, e observar que:').
contract_source_location('doc_ocs_115_2021',126,pages([13])).
contract_provenance('c115_2021_main_00126','doc_ocs_115_2021',paragraphs([126])).
contract_provenance_page('c115_2021_main_00126','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c115_2021_main_00127','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',127,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I. Eventual tratamento de dados em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_115_2021',127,pages([13])).
contract_provenance('c115_2021_main_00127','doc_ocs_115_2021',paragraphs([127])).
contract_provenance_page('c115_2021_main_00127','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00128','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II. O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',128,pages([13])).
contract_provenance('c115_2021_main_00128','doc_ocs_115_2021',paragraphs([128])).
contract_provenance_page('c115_2021_main_00128','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c115_2021_main_00129','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III. O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_115_2021',129,pages([14])).
contract_provenance('c115_2021_main_00129','doc_ocs_115_2021',paragraphs([129])).
contract_provenance_page('c115_2021_main_00129','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
clause_of('c115_2021_main_00130','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV. O CONTRATADO se responsabilizará como “Controlador de dados” no caso do tratamento de dados para o cumprimento de suas obrigações legais ou regulatórias, devendo obedecer aos parâmetros previstos na legislação;').
contract_source_location('doc_ocs_115_2021',130,pages([14])).
contract_provenance('c115_2021_main_00130','doc_ocs_115_2021',paragraphs([130])).
contract_provenance_page('c115_2021_main_00130','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c115_2021_main_00131','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V. Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_115_2021',131,pages([14])).
contract_provenance('c115_2021_main_00131','doc_ocs_115_2021',paragraphs([131])).
contract_provenance_page('c115_2021_main_00131','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c115_2021_main_00132','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI. O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_115_2021',132,pages([14])).
contract_provenance('c115_2021_main_00132','doc_ocs_115_2021',paragraphs([132])).
contract_provenance_page('c115_2021_main_00132','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c115_2021_main_00133','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII. Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_115_2021',133,pages([14])).
contract_provenance('c115_2021_main_00133','doc_ocs_115_2021',paragraphs([133])).
contract_provenance_page('c115_2021_main_00133','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c115_2021_main_00134','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII. O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_115_2021',134,pages([14])).
contract_provenance('c115_2021_main_00134','doc_ocs_115_2021',paragraphs([134])).
contract_provenance_page('c115_2021_main_00134','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da lLei Geral de Proteçãode Dados Pessoais;').
clause_of('c115_2021_main_00135','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',135,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX. O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da lLei Geral de Proteçãode Dados Pessoais;').
contract_source_location('doc_ocs_115_2021',135,pages([14])).
contract_provenance('c115_2021_main_00135','doc_ocs_115_2021',paragraphs([135])).
contract_provenance_page('c115_2021_main_00135','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c115_2021_main_00136','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X. O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_115_2021',136,pages([14])).
contract_provenance('c115_2021_main_00136','doc_ocs_115_2021',paragraphs([136])).
contract_provenance_page('c115_2021_main_00136','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c115_2021_main_00137','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI. O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_115_2021',137,pages([14])).
contract_provenance('c115_2021_main_00137','doc_ocs_115_2021',paragraphs([137])).
contract_provenance_page('c115_2021_main_00137','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00138','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',138,pages([14])).
contract_provenance('c115_2021_main_00138','doc_ocs_115_2021',paragraphs([138])).
contract_provenance_page('c115_2021_main_00138','doc_ocs_115_2021',pages([14])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c115_2021_main_00139','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII. O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_115_2021',139,pages([15])).
contract_provenance('c115_2021_main_00139','doc_ocs_115_2021',paragraphs([139])).
contract_provenance_page('c115_2021_main_00139','doc_ocs_115_2021',pages([15])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c115_2021_main_00140','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII. Qualquer incidente que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_115_2021',140,pages([15])).
contract_provenance('c115_2021_main_00140','doc_ocs_115_2021',paragraphs([140])).
contract_provenance_page('c115_2021_main_00140','doc_ocs_115_2021',pages([15])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c115_2021_main_00141','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV. Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_115_2021',141,pages([15])).
contract_provenance('c115_2021_main_00141','doc_ocs_115_2021',paragraphs([141])).
contract_provenance_page('c115_2021_main_00141','doc_ocs_115_2021',pages([15])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c115_2021_main_00142','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_115_2021',142,pages([15])).
contract_provenance('c115_2021_main_00142','doc_ocs_115_2021',paragraphs([142])).
contract_provenance_page('c115_2021_main_00142','doc_ocs_115_2021',pages([15])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
clause_of('c115_2021_main_00143','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste contrato.').
contract_source_location('doc_ocs_115_2021',143,pages([15])).
contract_provenance('c115_2021_main_00143','doc_ocs_115_2021',paragraphs([143])).
contract_provenance_page('c115_2021_main_00143','doc_ocs_115_2021',pages([15])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c115_2021_main_00144','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_115_2021',144,pages([15])).
contract_provenance('c115_2021_main_00144','doc_ocs_115_2021',paragraphs([144])).
contract_provenance_page('c115_2021_main_00144','doc_ocs_115_2021',pages([15])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00145','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',145,pages([15])).
contract_provenance('c115_2021_main_00145','doc_ocs_115_2021',paragraphs([145])).
contract_provenance_page('c115_2021_main_00145','doc_ocs_115_2021',pages([15])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c115_2021_main_00146','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',146,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_115_2021',146,pages([16])).
contract_provenance('c115_2021_main_00146','doc_ocs_115_2021',paragraphs([146])).
contract_provenance_page('c115_2021_main_00146','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00147','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c115_2021_main_00147','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',147,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_115_2021',147,pages([16])).
contract_provenance('c115_2021_main_00147','doc_ocs_115_2021',paragraphs([147])).
contract_provenance_page('c115_2021_main_00147','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00148','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Renato Soffiatti, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c115_2021_main_00148','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',148,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Renato Soffiatti, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_115_2021',148,pages([16])).
contract_provenance('c115_2021_main_00148','doc_ocs_115_2021',paragraphs([148])).
contract_provenance_page('c115_2021_main_00148','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00149','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
clause_of('c115_2021_main_00149','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',149,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
contract_source_location('doc_ocs_115_2021',149,pages([16])).
contract_provenance('c115_2021_main_00149','doc_ocs_115_2021',paragraphs([149])).
contract_provenance_page('c115_2021_main_00149','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c115_2021_main_00150','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',150,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_115_2021',150,pages([16])).
contract_provenance('c115_2021_main_00150','doc_ocs_115_2021',paragraphs([150])).
contract_provenance_page('c115_2021_main_00150','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c115_2021_main_00151','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',151,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_115_2021',151,pages([16])).
contract_provenance('c115_2021_main_00151','doc_ocs_115_2021',paragraphs([151])).
contract_provenance_page('c115_2021_main_00151','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c115_2021_main_00152','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',152,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_115_2021',152,pages([16])).
contract_provenance('c115_2021_main_00152','doc_ocs_115_2021',paragraphs([152])).
contract_provenance_page('c115_2021_main_00152','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c115_2021_main_00153','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',153,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, cópia do Código de Ética do Sistema BNDES, da Política de Conduta e de Integridade das Licitações e Contratos Administrativos do Sistema BNDES, da Política Corporativa Anticorrupção do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_115_2021',153,pages([16])).
contract_provenance('c115_2021_main_00153','doc_ocs_115_2021',paragraphs([153])).
contract_provenance_page('c115_2021_main_00153','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c115_2021_main_00154','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',154,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_115_2021',154,pages([16])).
contract_provenance('c115_2021_main_00154','doc_ocs_115_2021',paragraphs([154])).
contract_provenance_page('c115_2021_main_00154','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c115_2021_main_00155','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',155,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_115_2021',155,pages([16])).
contract_provenance('c115_2021_main_00155','doc_ocs_115_2021',paragraphs([155])).
contract_provenance_page('c115_2021_main_00155','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00156','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c115_2021_main_00156','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',156,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_115_2021',156,pages([16])).
contract_provenance('c115_2021_main_00156','doc_ocs_115_2021',paragraphs([156])).
contract_provenance_page('c115_2021_main_00156','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00157','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00157','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',157,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',157,pages([16])).
contract_provenance('c115_2021_main_00157','doc_ocs_115_2021',paragraphs([157])).
contract_provenance_page('c115_2021_main_00157','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00158','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c115_2021_main_00158','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',158,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_115_2021',158,pages([17])).
contract_provenance('c115_2021_main_00158','doc_ocs_115_2021',paragraphs([158])).
contract_provenance_page('c115_2021_main_00158','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00159','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c115_2021_main_00159','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',159,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_115_2021',159,pages([17])).
contract_provenance('c115_2021_main_00159','doc_ocs_115_2021',paragraphs([159])).
contract_provenance_page('c115_2021_main_00159','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00160','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c115_2021_main_00160','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',160,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_115_2021',160,pages([17])).
contract_provenance('c115_2021_main_00160','doc_ocs_115_2021',paragraphs([160])).
contract_provenance_page('c115_2021_main_00160','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00161','CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c115_2021_main_00161','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',161,'CLÁUSULA DÉCIMA SEXTA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_115_2021',161,pages([17])).
contract_provenance('c115_2021_main_00161','doc_ocs_115_2021',paragraphs([161])).
contract_provenance_page('c115_2021_main_00161','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00162','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c115_2021_main_00162','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',162,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_115_2021',162,pages([17])).
contract_provenance('c115_2021_main_00162','doc_ocs_115_2021',paragraphs([162])).
contract_provenance_page('c115_2021_main_00162','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00163','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
clause_of('c115_2021_main_00163','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',163,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_115_2021',163,pages([17])).
contract_provenance('c115_2021_main_00163','doc_ocs_115_2021',paragraphs([163])).
contract_provenance_page('c115_2021_main_00163','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00164','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c115_2021_main_00164','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',164,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_115_2021',164,pages([17])).
contract_provenance('c115_2021_main_00164','doc_ocs_115_2021',paragraphs([164])).
contract_provenance_page('c115_2021_main_00164','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00165','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c115_2021_main_00165','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',165,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_115_2021',165,pages([17])).
contract_provenance('c115_2021_main_00165','doc_ocs_115_2021',paragraphs([165])).
contract_provenance_page('c115_2021_main_00165','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00166','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c115_2021_main_00166','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',166,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_115_2021',166,pages([17])).
contract_provenance('c115_2021_main_00166','doc_ocs_115_2021',paragraphs([166])).
contract_provenance_page('c115_2021_main_00166','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00167','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c115_2021_main_00167','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',167,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_115_2021',167,pages([17])).
contract_provenance('c115_2021_main_00167','doc_ocs_115_2021',paragraphs([167])).
contract_provenance_page('c115_2021_main_00167','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00168','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c115_2021_main_00168','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',168,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_115_2021',168,pages([17])).
contract_provenance('c115_2021_main_00168','doc_ocs_115_2021',paragraphs([168])).
contract_provenance_page('c115_2021_main_00168','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00169','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c115_2021_main_00169','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',169,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_115_2021',169,pages([17])).
contract_provenance('c115_2021_main_00169','doc_ocs_115_2021',paragraphs([169])).
contract_provenance_page('c115_2021_main_00169','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00170','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00170','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',170,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',170,pages([17])).
contract_provenance('c115_2021_main_00170','doc_ocs_115_2021',paragraphs([170])).
contract_provenance_page('c115_2021_main_00170','doc_ocs_115_2021',pages([17])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00171','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c115_2021_main_00171','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',171,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_115_2021',171,pages([18])).
contract_provenance('c115_2021_main_00171','doc_ocs_115_2021',paragraphs([171])).
contract_provenance_page('c115_2021_main_00171','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00172','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
clause_of('c115_2021_main_00172','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',172,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se-ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_115_2021',172,pages([18])).
contract_provenance('c115_2021_main_00172','doc_ocs_115_2021',paragraphs([172])).
contract_provenance_page('c115_2021_main_00172','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00173','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c115_2021_main_00173','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',173,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_115_2021',173,pages([18])).
contract_provenance('c115_2021_main_00173','doc_ocs_115_2021',paragraphs([173])).
contract_provenance_page('c115_2021_main_00173','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00174','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c115_2021_main_00174','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',174,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_115_2021',174,pages([18])).
contract_provenance('c115_2021_main_00174','doc_ocs_115_2021',paragraphs([174])).
contract_provenance_page('c115_2021_main_00174','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00175','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c115_2021_main_00175','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',175,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_115_2021',175,pages([18])).
contract_provenance('c115_2021_main_00175','doc_ocs_115_2021',paragraphs([175])).
contract_provenance_page('c115_2021_main_00175','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00176','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c115_2021_main_00176','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',176,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_115_2021',176,pages([18])).
contract_provenance('c115_2021_main_00176','doc_ocs_115_2021',paragraphs([176])).
contract_provenance_page('c115_2021_main_00176','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00177','CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c115_2021_main_00177','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',177,'CLÁUSULA DÉCIMA SÉTIMA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_115_2021',177,pages([18])).
contract_provenance('c115_2021_main_00177','doc_ocs_115_2021',paragraphs([177])).
contract_provenance_page('c115_2021_main_00177','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00178','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c115_2021_main_00178','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',178,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_115_2021',178,pages([18])).
contract_provenance('c115_2021_main_00178','doc_ocs_115_2021',paragraphs([178])).
contract_provenance_page('c115_2021_main_00178','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00179','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c115_2021_main_00179','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',179,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_115_2021',179,pages([18])).
contract_provenance('c115_2021_main_00179','doc_ocs_115_2021',paragraphs([179])).
contract_provenance_page('c115_2021_main_00179','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00180','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c115_2021_main_00180','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',180,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_115_2021',180,pages([18])).
contract_provenance('c115_2021_main_00180','doc_ocs_115_2021',paragraphs([180])).
contract_provenance_page('c115_2021_main_00180','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00181','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c115_2021_main_00181','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',181,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_115_2021',181,pages([18])).
contract_provenance('c115_2021_main_00181','doc_ocs_115_2021',paragraphs([181])).
contract_provenance_page('c115_2021_main_00181','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00182','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
clause_of('c115_2021_main_00182','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',182,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no').
contract_source_location('doc_ocs_115_2021',182,pages([18])).
contract_provenance('c115_2021_main_00182','doc_ocs_115_2021',paragraphs([182])).
contract_provenance_page('c115_2021_main_00182','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00183','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00183','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',183,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',183,pages([18])).
contract_provenance('c115_2021_main_00183','doc_ocs_115_2021',paragraphs([183])).
contract_provenance_page('c115_2021_main_00183','doc_ocs_115_2021',pages([18])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00184','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c115_2021_main_00184','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',184,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_115_2021',184,pages([19])).
contract_provenance('c115_2021_main_00184','doc_ocs_115_2021',paragraphs([184])).
contract_provenance_page('c115_2021_main_00184','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00185','CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c115_2021_main_00185','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',185,'CLÁUSULA DÉCIMA OITAVA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_115_2021',185,pages([19])).
contract_provenance('c115_2021_main_00185','doc_ocs_115_2021',paragraphs([185])).
contract_provenance_page('c115_2021_main_00185','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00186','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c115_2021_main_00186','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',186,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_115_2021',186,pages([19])).
contract_provenance('c115_2021_main_00186','doc_ocs_115_2021',paragraphs([186])).
contract_provenance_page('c115_2021_main_00186','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00187','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c115_2021_main_00187','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',187,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','I. Consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_115_2021',187,pages([19])).
contract_provenance('c115_2021_main_00187','doc_ocs_115_2021',paragraphs([187])).
contract_provenance_page('c115_2021_main_00187','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00188','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c115_2021_main_00188','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',188,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_115_2021',188,pages([19])).
contract_provenance('c115_2021_main_00188','doc_ocs_115_2021',paragraphs([188])).
contract_provenance_page('c115_2021_main_00188','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00189','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c115_2021_main_00189','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',189,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','II. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_115_2021',189,pages([19])).
contract_provenance('c115_2021_main_00189','doc_ocs_115_2021',paragraphs([189])).
contract_provenance_page('c115_2021_main_00189','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00190','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c115_2021_main_00190','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',190,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','III. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_115_2021',190,pages([19])).
contract_provenance('c115_2021_main_00190','doc_ocs_115_2021',paragraphs([190])).
contract_provenance_page('c115_2021_main_00190','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00191','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
clause_of('c115_2021_main_00191','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',191,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IV. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_115_2021',191,pages([19])).
contract_provenance('c115_2021_main_00191','doc_ocs_115_2021',paragraphs([191])).
contract_provenance_page('c115_2021_main_00191','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00192','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c115_2021_main_00192','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',192,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','V. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_115_2021',192,pages([19])).
contract_provenance('c115_2021_main_00192','doc_ocs_115_2021',paragraphs([192])).
contract_provenance_page('c115_2021_main_00192','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00193','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c115_2021_main_00193','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',193,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VI. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_115_2021',193,pages([19])).
contract_provenance('c115_2021_main_00193','doc_ocs_115_2021',paragraphs([193])).
contract_provenance_page('c115_2021_main_00193','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00194','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c115_2021_main_00194','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',194,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_115_2021',194,pages([19])).
contract_provenance('c115_2021_main_00194','doc_ocs_115_2021',paragraphs([194])).
contract_provenance_page('c115_2021_main_00194','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00195','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c115_2021_main_00195','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',195,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','VIII. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_115_2021',195,pages([19])).
contract_provenance('c115_2021_main_00195','doc_ocs_115_2021',paragraphs([195])).
contract_provenance_page('c115_2021_main_00195','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00196','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c115_2021_main_00196','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',196,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','IX. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_115_2021',196,pages([19])).
contract_provenance('c115_2021_main_00196','doc_ocs_115_2021',paragraphs([196])).
contract_provenance_page('c115_2021_main_00196','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00197','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
clause_of('c115_2021_main_00197','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',197,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','X. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_115_2021',197,pages([19])).
contract_provenance('c115_2021_main_00197','doc_ocs_115_2021',paragraphs([197])).
contract_provenance_page('c115_2021_main_00197','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00198','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00198','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',198,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','XI. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',198,pages([19])).
contract_provenance('c115_2021_main_00198','doc_ocs_115_2021',paragraphs([198])).
contract_provenance_page('c115_2021_main_00198','doc_ocs_115_2021',pages([19])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00199','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c115_2021_main_00199','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',199,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_115_2021',199,pages([20])).
contract_provenance('c115_2021_main_00199','doc_ocs_115_2021',paragraphs([199])).
contract_provenance_page('c115_2021_main_00199','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00200','CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c115_2021_main_00200','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',200,'CLÁUSULA DÉCIMA NONA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_115_2021',200,pages([20])).
contract_provenance('c115_2021_main_00200','doc_ocs_115_2021',paragraphs([200])).
contract_provenance_page('c115_2021_main_00200','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00201','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c115_2021_main_00201','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',201,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_115_2021',201,pages([20])).
contract_provenance('c115_2021_main_00201','doc_ocs_115_2021',paragraphs([201])).
contract_provenance_page('c115_2021_main_00201','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00202','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 27/2021 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c115_2021_main_00202','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',202,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 27/2021 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_115_2021',202,pages([20])).
contract_provenance('c115_2021_main_00202','doc_ocs_115_2021',paragraphs([202])).
contract_provenance_page('c115_2021_main_00202','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00203','CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c115_2021_main_00203','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',203,'CLÁUSULA VIGÉSIMA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_115_2021',203,pages([20])).
contract_provenance('c115_2021_main_00203','doc_ocs_115_2021',paragraphs([203])).
contract_provenance_page('c115_2021_main_00203','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00204','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c115_2021_main_00204','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',204,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_115_2021',204,pages([20])).
contract_provenance('c115_2021_main_00204','doc_ocs_115_2021',paragraphs([204])).
contract_provenance_page('c115_2021_main_00204','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00205','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E por estarem justos e contratados, firmam o presente para um só efeito. A assinatura dos representantes do BNDES e dos representantes do CONTRATADO se dará de forma digital.').
clause_of('c115_2021_main_00205','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',205,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','E por estarem justos e contratados, firmam o presente para um só efeito. A assinatura dos representantes do BNDES e dos representantes do CONTRATADO se dará de forma digital.').
contract_source_location('doc_ocs_115_2021',205,pages([20])).
contract_provenance('c115_2021_main_00205','doc_ocs_115_2021',paragraphs([205])).
contract_provenance_page('c115_2021_main_00205','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00206','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste Contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, apenas para a verificação de sua redação, por autorização do representante legal que o assina.').
clause_of('c115_2021_main_00206','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',206,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','As folhas deste Contrato foram conferidas por Ana Paula Soeiro de Britto, advogada do BNDES, apenas para a verificação de sua redação, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_115_2021',206,pages([20])).
contract_provenance('c115_2021_main_00206','doc_ocs_115_2021',paragraphs([206])).
contract_provenance_page('c115_2021_main_00206','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00207','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
clause_of('c115_2021_main_00207','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',207,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Reputa-se celebrado o presente contrato na data em que for registrada a última assinatura dos representantes do BNDES.').
contract_source_location('doc_ocs_115_2021',207,pages([20])).
contract_provenance('c115_2021_main_00207','doc_ocs_115_2021',paragraphs([207])).
contract_provenance_page('c115_2021_main_00207','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00208','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00208','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',208,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',208,pages([20])).
contract_provenance('c115_2021_main_00208','doc_ocs_115_2021',paragraphs([208])).
contract_provenance_page('c115_2021_main_00208','doc_ocs_115_2021',pages([20])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00209','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','FOLHA DE ASSINATURA DO CONTRATO OCS N. 115/2021').
clause_of('c115_2021_main_00209','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',209,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','FOLHA DE ASSINATURA DO CONTRATO OCS N. 115/2021').
contract_source_location('doc_ocs_115_2021',209,pages([21])).
contract_provenance('c115_2021_main_00209','doc_ocs_115_2021',paragraphs([209])).
contract_provenance_page('c115_2021_main_00209','doc_ocs_115_2021',pages([21])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00210','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','HERILMAR Assinado de forma digital FERNANDO Assinado de forma digital por HERILMAR POMPERMAYER POMPERMAYER PASSERI por FERNANDO PASSERI LAVRADO:00486757765 FREIRE:001812577 FREIRE:00181257785 LAVRADO:00486 Dados: 2021.06.25 Dados: 2021.06.25 16:20:10 85 -03''00'' 757765 16:30:46 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c115_2021_main_00210','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',210,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','HERILMAR Assinado de forma digital FERNANDO Assinado de forma digital por HERILMAR POMPERMAYER POMPERMAYER PASSERI por FERNANDO PASSERI LAVRADO:00486757765 FREIRE:001812577 FREIRE:00181257785 LAVRADO:00486 Dados: 2021.06.25 Dados: 2021.06.25 16:20:10 85 -03''00'' 757765 16:30:46 -03''00'' _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_115_2021',210,pages([21])).
contract_provenance('c115_2021_main_00210','doc_ocs_115_2021',paragraphs([210])).
contract_provenance_page('c115_2021_main_00210','doc_ocs_115_2021',pages([21])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00211','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA.').
clause_of('c115_2021_main_00211','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',211,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_____________________________________________________________________ DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA.').
contract_source_location('doc_ocs_115_2021',211,pages([21])).
contract_provenance('c115_2021_main_00211','doc_ocs_115_2021',paragraphs([211])).
contract_provenance_page('c115_2021_main_00211','doc_ocs_115_2021',pages([21])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00212','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
clause_of('c115_2021_main_00212','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',212,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','Testemunhas:').
contract_source_location('doc_ocs_115_2021',212,pages([21])).
contract_provenance('c115_2021_main_00212','doc_ocs_115_2021',paragraphs([212])).
contract_provenance_page('c115_2021_main_00212','doc_ocs_115_2021',pages([21])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00213','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ _________________________________').
clause_of('c115_2021_main_00213','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',213,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','_________________________________ _________________________________').
contract_source_location('doc_ocs_115_2021',213,pages([21])).
contract_provenance('c115_2021_main_00213','doc_ocs_115_2021',paragraphs([213])).
contract_provenance_page('c115_2021_main_00213','doc_ocs_115_2021',pages([21])).
contract_clause('contrato_ocs_115_2021','c115_2021_main_00214','CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
clause_of('c115_2021_main_00214','contrato_ocs_115_2021').
contract_source_unit('doc_ocs_115_2021',214,'CLÁUSULA VIGÉSIMA PRIMEIRA – FORO','AJ1/JULIC/GLIC3').
contract_source_location('doc_ocs_115_2021',214,pages([21])).
contract_provenance('c115_2021_main_00214','doc_ocs_115_2021',paragraphs([214])).
contract_provenance_page('c115_2021_main_00214','doc_ocs_115_2021',pages([21])).
contract_clause('contrato_ocs_115_2021','c115_2021_et_00001','Preambulo','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
clause_of('c115_2021_et_00001','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',1,'ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_115_2021',1,'pagina_22').
et_source_location('et_ocs_115_2021',1,pages([22])).
et_specification('et_ocs_115_2021',1,'san_switch_technical_support_and_updates','documented_item','ANEXO I - ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c115_2021_et_00001','et_ocs_115_2021',paragraphs([1])).
et_provenance_page('c115_2021_et_00001','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00001','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00002','ET 1','1. OBJETO').
clause_of('c115_2021_et_00002','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',2,'1. OBJETO').
et_source_item('et_ocs_115_2021',2,'1').
et_source_location('et_ocs_115_2021',2,pages([22])).
et_specification('et_ocs_115_2021',2,'san_switch_technical_support_and_updates','documented_item','1. OBJETO').
et_provenance('c115_2021_et_00002','et_ocs_115_2021',paragraphs([2])).
et_provenance_page('c115_2021_et_00002','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00002','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00003','ET 1.1','1.1 Contratação dos serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 46 (quarenta e seis) meses.').
clause_of('c115_2021_et_00003','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',3,'1.1 Contratação dos serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 46 (quarenta e seis) meses.').
et_source_item('et_ocs_115_2021',3,'1.1').
et_source_location('et_ocs_115_2021',3,pages([22])).
et_specification('et_ocs_115_2021',3,'san_switch_technical_support_and_updates','documented_item','1.1 Contratação dos serviços de suporte técnico para a solução de comutadores SAN, da marca “IBM”, compreendendo as atividades de atualização de software e manutenção de hardware para todos os componentes da solução, pelo período de 46 (quarenta e seis) meses.').
et_provenance('c115_2021_et_00003','et_ocs_115_2021',paragraphs([3])).
et_provenance_page('c115_2021_et_00003','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00003','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00004','ET 2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c115_2021_et_00004','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',4,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_115_2021',4,'2').
et_source_location('et_ocs_115_2021',4,pages([22])).
et_specification('et_ocs_115_2021',4,'san_switch_technical_support_and_updates','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
et_provenance('c115_2021_et_00004','et_ocs_115_2021',paragraphs([4])).
et_provenance_page('c115_2021_et_00004','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00004','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00005','ET 2.1','2.1 Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Avenida Pasteur 138/146 Botafogo - CEP: 22290-903 - Rio de Janeiro - RJ').
clause_of('c115_2021_et_00005','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',5,'2.1 Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Avenida Pasteur 138/146 Botafogo - CEP: 22290-903 - Rio de Janeiro - RJ').
et_source_item('et_ocs_115_2021',5,'2.1').
et_source_location('et_ocs_115_2021',5,pages([22])).
et_specification('et_ocs_115_2021',5,'san_switch_technical_support_and_updates','documented_item','2.1 Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal e prédio administrativo) DC1 – Datacenter principal do BNDES EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 Centro - CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo e sala de operações) DC2 – Datacenter alternativo do BNDES Avenida Pasteur 138/146 Botafogo - CEP: 22290-903 - Rio de Janeiro - RJ').
et_provenance('c115_2021_et_00005','et_ocs_115_2021',paragraphs([5])).
et_provenance_page('c115_2021_et_00005','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00005','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00006','ET 2.2','2.2 Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
clause_of('c115_2021_et_00006','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',6,'2.2 Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_source_item('et_ocs_115_2021',6,'2.2').
et_source_location('et_ocs_115_2021',6,pages([22])).
et_specification('et_ocs_115_2021',6,'san_switch_technical_support_and_updates','documented_item','2.2 Durante a vigência do CONTRATO o BNDES poderá mover os componentes da solução entre as suas unidades sem prejuízo ao serviço de suporte técnico prestado pela CONTRATADA.').
et_provenance('c115_2021_et_00006','et_ocs_115_2021',paragraphs([6])).
et_provenance_page('c115_2021_et_00006','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00006','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00007','ET 2.3','2.3 Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
clause_of('c115_2021_et_00007','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',7,'2.3 Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_115_2021',7,'2.3').
et_source_location('et_ocs_115_2021',7,pages([22])).
et_specification('et_ocs_115_2021',7,'san_switch_technical_support_and_updates','documented_item','2.3 Em relação às localidades listadas no item 2.1, poderá haver alteração de endereço dentro do mesmo município na vigência do CONTRATO, devendo ser mantidas as obrigações da CONTRATADA listadas nestas especificações técnicas, sem custos adicionais para o BNDES.').
et_provenance('c115_2021_et_00007','et_ocs_115_2021',paragraphs([7])).
et_provenance_page('c115_2021_et_00007','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00007','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00008','ET 3','3. COMPONENTES DA SOLUÇÃO DE COMUTADORES SAN').
clause_of('c115_2021_et_00008','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',8,'3. COMPONENTES DA SOLUÇÃO DE COMUTADORES SAN').
et_source_item('et_ocs_115_2021',8,'3').
et_source_location('et_ocs_115_2021',8,pages([22])).
et_specification('et_ocs_115_2021',8,'san_switch_technical_support_and_updates','documented_item','3. COMPONENTES DA SOLUÇÃO DE COMUTADORES SAN').
et_provenance('c115_2021_et_00008','et_ocs_115_2021',paragraphs([8])).
et_provenance_page('c115_2021_et_00008','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00008','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00009','ET 3.1','3.1 Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
clause_of('c115_2021_et_00009','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',9,'3.1 Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
et_source_item('et_ocs_115_2021',9,'3.1').
et_source_location('et_ocs_115_2021',9,pages([22])).
et_specification('et_ocs_115_2021',9,'san_switch_technical_support_and_updates','documented_item','3.1 Descrição dos componentes que deverão estar contemplados pelo serviço de suporte objeto desta Especificação Técnica:').
et_provenance('c115_2021_et_00009','et_ocs_115_2021',paragraphs([9])).
et_provenance_page('c115_2021_et_00009','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00009','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00010','ET 3.1.1','3.1.1 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES;').
clause_of('c115_2021_et_00010','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',10,'3.1.1 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES;').
et_source_item('et_ocs_115_2021',10,'3.1.1').
et_source_location('et_ocs_115_2021',10,pages([22])).
et_specification('et_ocs_115_2021',10,'san_switch_technical_support_and_updates','documented_item','3.1.1 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter principal do BNDES;').
et_provenance('c115_2021_et_00010','et_ocs_115_2021',paragraphs([10])).
et_provenance_page('c115_2021_et_00010','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00010','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00011','ET 3.1.2','3.1.2 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES;').
clause_of('c115_2021_et_00011','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',11,'3.1.2 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES;').
et_source_item('et_ocs_115_2021',11,'3.1.2').
et_source_location('et_ocs_115_2021',11,pages([22])).
et_specification('et_ocs_115_2021',11,'san_switch_technical_support_and_updates','documented_item','3.1.2 2 (dois) comutadores SAN do fabricante IBM modelo SAN384B-2 versão OEM do fabricante Brocade modelo DCX8510-4 no datacenter alternativo do BNDES;').
et_provenance('c115_2021_et_00011','et_ocs_115_2021',paragraphs([11])).
et_provenance_page('c115_2021_et_00011','et_ocs_115_2021',pages([22])).
et_clause_scope('c115_2021_et_00011','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00012','ET 3.1.3','3.1.3 Cada um dos comutadores SAN descritos anteriormente possui os seguintes módulos em cada um dos slots; Slot Descrição Código 1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE CP8 5 CP BLADE CP8 6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48').
clause_of('c115_2021_et_00012','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',12,'3.1.3 Cada um dos comutadores SAN descritos anteriormente possui os seguintes módulos em cada um dos slots; Slot Descrição Código 1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE CP8 5 CP BLADE CP8 6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48').
et_source_item('et_ocs_115_2021',12,'3.1.3').
et_source_location('et_ocs_115_2021',12,pages([23])).
et_specification('et_ocs_115_2021',12,'san_switch_technical_support_and_updates','documented_item','3.1.3 Cada um dos comutadores SAN descritos anteriormente possui os seguintes módulos em cada um dos slots; Slot Descrição Código 1 SW BLADE FC16-48 2 SW BLADE FC16-48 3 CORE BLADE CR16-4 4 CP BLADE CP8 5 CP BLADE CP8 6 CORE BLADE CR16-4 7 SW BLADE FC16-48 8 SW BLADE FC16-48').
et_provenance('c115_2021_et_00012','et_ocs_115_2021',paragraphs([12])).
et_provenance_page('c115_2021_et_00012','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00012','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00013','ET 3.1.4','3.1.4 Cada um dos comutadores SAN descritos anteriormente possui 192 módulos SFP de 16 Gbps;').
clause_of('c115_2021_et_00013','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',13,'3.1.4 Cada um dos comutadores SAN descritos anteriormente possui 192 módulos SFP de 16 Gbps;').
et_source_item('et_ocs_115_2021',13,'3.1.4').
et_source_location('et_ocs_115_2021',13,pages([23])).
et_specification('et_ocs_115_2021',13,'san_switch_technical_support_and_updates','documented_item','3.1.4 Cada um dos comutadores SAN descritos anteriormente possui 192 módulos SFP de 16 Gbps;').
et_provenance('c115_2021_et_00013','et_ocs_115_2021',paragraphs([13])).
et_provenance_page('c115_2021_et_00013','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00013','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00014','ET 3.1.5','3.1.5 Os números de série dos comutadores SAN são: ANN2527L004, ANN2527L007, ANN2535L01D e ANN2536L00F.').
clause_of('c115_2021_et_00014','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',14,'3.1.5 Os números de série dos comutadores SAN são: ANN2527L004, ANN2527L007, ANN2535L01D e ANN2536L00F.').
et_source_item('et_ocs_115_2021',14,'3.1.5').
et_source_location('et_ocs_115_2021',14,pages([23])).
et_specification('et_ocs_115_2021',14,'san_switch_technical_support_and_updates','documented_item','3.1.5 Os números de série dos comutadores SAN são: ANN2527L004, ANN2527L007, ANN2535L01D e ANN2536L00F.').
et_provenance('c115_2021_et_00014','et_ocs_115_2021',paragraphs([14])).
et_provenance_page('c115_2021_et_00014','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00014','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00015','ET 4','4. VISTORIA:').
clause_of('c115_2021_et_00015','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',15,'4. VISTORIA:').
et_source_item('et_ocs_115_2021',15,'4').
et_source_location('et_ocs_115_2021',15,pages([23])).
et_specification('et_ocs_115_2021',15,'san_switch_technical_support_and_updates','documented_item','4. VISTORIA:').
et_provenance('c115_2021_et_00015','et_ocs_115_2021',paragraphs([15])).
et_provenance_page('c115_2021_et_00015','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00015','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00016','ET 4.1','4.1 As empresas licitantes poderão optar pela realização de vistoria nas instalações do BNDES, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
clause_of('c115_2021_et_00016','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',16,'4.1 As empresas licitantes poderão optar pela realização de vistoria nas instalações do BNDES, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_source_item('et_ocs_115_2021',16,'4.1').
et_source_location('et_ocs_115_2021',16,pages([23])).
et_specification('et_ocs_115_2021',16,'san_switch_technical_support_and_updates','documented_item','4.1 As empresas licitantes poderão optar pela realização de vistoria nas instalações do BNDES, com o objetivo de avaliar as condições dos serviços a serem realizados, em dias e horários previamente acordados.').
et_provenance('c115_2021_et_00016','et_ocs_115_2021',paragraphs([16])).
et_provenance_page('c115_2021_et_00016','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00016','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00017','ET 4.2','4.2 A licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
clause_of('c115_2021_et_00017','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',17,'4.2 A licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_source_item('et_ocs_115_2021',17,'4.2').
et_source_location('et_ocs_115_2021',17,pages([23])).
et_specification('et_ocs_115_2021',17,'san_switch_technical_support_and_updates','documented_item','4.2 A licitante que não realizar a vistoria não poderá alegar qualquer desconhecimento das condições para a perfeita compreensão do objeto e integral execução contratual nos termos previstos nas Especificações Técnicas.').
et_provenance('c115_2021_et_00017','et_ocs_115_2021',paragraphs([17])).
et_provenance_page('c115_2021_et_00017','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00017','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00018','ET 4.3','4.3 Durante a vistoria, as Licitantes serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e- mail licitacoes.infra@bndes.gov.br.').
clause_of('c115_2021_et_00018','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',18,'4.3 Durante a vistoria, as Licitantes serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e- mail licitacoes.infra@bndes.gov.br.').
et_source_item('et_ocs_115_2021',18,'4.3').
et_source_location('et_ocs_115_2021',18,pages([23])).
et_specification('et_ocs_115_2021',18,'san_switch_technical_support_and_updates','documented_item','4.3 Durante a vistoria, as Licitantes serão acompanhadas por um representante do BNDES, devendo marcar previamente a visita pelo e- mail licitacoes.infra@bndes.gov.br.').
et_provenance('c115_2021_et_00018','et_ocs_115_2021',paragraphs([18])).
et_provenance_page('c115_2021_et_00018','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00018','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00019','ET 4.4','4.4 Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas.').
clause_of('c115_2021_et_00019','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',19,'4.4 Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas.').
et_source_item('et_ocs_115_2021',19,'4.4').
et_source_location('et_ocs_115_2021',19,pages([23])).
et_specification('et_ocs_115_2021',19,'san_switch_technical_support_and_updates','documented_item','4.4 Todas as vistorias deverão ocorrer em até 2 (dois) dias úteis antes da data de abertura das propostas.').
et_provenance('c115_2021_et_00019','et_ocs_115_2021',paragraphs([19])).
et_provenance_page('c115_2021_et_00019','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00019','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00020','ET 4.5','4.5 A vistoria é opção a ser utilizada pelas Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições dos datacenters, configurações dos comutadores SAN e demais informações necessárias para a correta definição do serviço a ser ofertado.').
clause_of('c115_2021_et_00020','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',20,'4.5 A vistoria é opção a ser utilizada pelas Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições dos datacenters, configurações dos comutadores SAN e demais informações necessárias para a correta definição do serviço a ser ofertado.').
et_source_item('et_ocs_115_2021',20,'4.5').
et_source_location('et_ocs_115_2021',20,pages([23])).
et_specification('et_ocs_115_2021',20,'san_switch_technical_support_and_updates','documented_item','4.5 A vistoria é opção a ser utilizada pelas Licitantes para aferir as condições gerais dos serviços a serem executados, tais como: locais de entrega de materiais, características e condições dos datacenters, configurações dos comutadores SAN e demais informações necessárias para a correta definição do serviço a ser ofertado.').
et_provenance('c115_2021_et_00020','et_ocs_115_2021',paragraphs([20])).
et_provenance_page('c115_2021_et_00020','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00020','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00021','ET 5','5. REQUISITOS PARA HABILITAÇÃO:').
clause_of('c115_2021_et_00021','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',21,'5. REQUISITOS PARA HABILITAÇÃO:').
et_source_item('et_ocs_115_2021',21,'5').
et_source_location('et_ocs_115_2021',21,pages([23])).
et_specification('et_ocs_115_2021',21,'san_switch_technical_support_and_updates','documented_item','5. REQUISITOS PARA HABILITAÇÃO:').
et_provenance('c115_2021_et_00021','et_ocs_115_2021',paragraphs([21])).
et_provenance_page('c115_2021_et_00021','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00021','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00022','ET 5.1','5.1 Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
clause_of('c115_2021_et_00022','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',22,'5.1 Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
et_source_item('et_ocs_115_2021',22,'5.1').
et_source_location('et_ocs_115_2021',22,pages([23])).
et_specification('et_ocs_115_2021',22,'san_switch_technical_support_and_updates','documented_item','5.1 Serão exigidos os requisitos usualmente fixados nos Editais do BNDES, com destaque para o seguinte documento:').
et_provenance('c115_2021_et_00022','et_ocs_115_2021',paragraphs([22])).
et_provenance_page('c115_2021_et_00022','et_ocs_115_2021',pages([23])).
et_clause_scope('c115_2021_et_00022','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00023','ET 5.1.1','5.1.1 Atestado de Capacidade Técnica, emitido por cliente no Brasil, que comprove que o Licitante executou ou executa serviços da mesma natureza ou similares ao da presente Licitação.').
clause_of('c115_2021_et_00023','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',23,'5.1.1 Atestado de Capacidade Técnica, emitido por cliente no Brasil, que comprove que o Licitante executou ou executa serviços da mesma natureza ou similares ao da presente Licitação.').
et_source_item('et_ocs_115_2021',23,'5.1.1').
et_source_location('et_ocs_115_2021',23,pages([24])).
et_specification('et_ocs_115_2021',23,'san_switch_technical_support_and_updates','documented_item','5.1.1 Atestado de Capacidade Técnica, emitido por cliente no Brasil, que comprove que o Licitante executou ou executa serviços da mesma natureza ou similares ao da presente Licitação.').
et_provenance('c115_2021_et_00023','et_ocs_115_2021',paragraphs([23])).
et_provenance_page('c115_2021_et_00023','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00023','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00024','ET 5.1.2','5.1.2 Consideram-se serviços da mesma natureza ou similares ao da presente Licitação a prestação do serviço de suporte técnico por, pelo menos, 6 (seis) meses, para, no mínimo, dois comutadores SAN com no mínimo 192 (cento e noventa e duas) portas cada.').
clause_of('c115_2021_et_00024','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',24,'5.1.2 Consideram-se serviços da mesma natureza ou similares ao da presente Licitação a prestação do serviço de suporte técnico por, pelo menos, 6 (seis) meses, para, no mínimo, dois comutadores SAN com no mínimo 192 (cento e noventa e duas) portas cada.').
et_source_item('et_ocs_115_2021',24,'5.1.2').
et_source_location('et_ocs_115_2021',24,pages([24])).
et_specification('et_ocs_115_2021',24,'san_switch_technical_support_and_updates','documented_item','5.1.2 Consideram-se serviços da mesma natureza ou similares ao da presente Licitação a prestação do serviço de suporte técnico por, pelo menos, 6 (seis) meses, para, no mínimo, dois comutadores SAN com no mínimo 192 (cento e noventa e duas) portas cada.').
et_provenance('c115_2021_et_00024','et_ocs_115_2021',paragraphs([24])).
et_provenance_page('c115_2021_et_00024','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00024','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00025','ET 6','6. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
clause_of('c115_2021_et_00025','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',25,'6. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
et_source_item('et_ocs_115_2021',25,'6').
et_source_location('et_ocs_115_2021',25,pages([24])).
et_specification('et_ocs_115_2021',25,'san_switch_technical_support_and_updates','documented_item','6. SERVIÇO DE SUPORTE TÉCNICO E ATUALIZAÇÃO').
et_provenance('c115_2021_et_00025','et_ocs_115_2021',paragraphs([25])).
et_provenance_page('c115_2021_et_00025','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00025','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00026','ET 6.1','6.1 O serviço de suporte técnico deverá iniciar-se a partir de 12/05/2021, ou da data de assinatura do Contrato, o que ocorrer por último.').
clause_of('c115_2021_et_00026','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',26,'6.1 O serviço de suporte técnico deverá iniciar-se a partir de 12/05/2021, ou da data de assinatura do Contrato, o que ocorrer por último.').
et_source_item('et_ocs_115_2021',26,'6.1').
et_source_location('et_ocs_115_2021',26,pages([24])).
et_specification('et_ocs_115_2021',26,'san_switch_technical_support_and_updates','documented_item','6.1 O serviço de suporte técnico deverá iniciar-se a partir de 12/05/2021, ou da data de assinatura do Contrato, o que ocorrer por último.').
et_provenance('c115_2021_et_00026','et_ocs_115_2021',paragraphs([26])).
et_provenance_page('c115_2021_et_00026','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00026','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00027','ET 6.2','6.2 O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 7.').
clause_of('c115_2021_et_00027','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',27,'6.2 O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 7.').
et_source_item('et_ocs_115_2021',27,'6.2').
et_source_location('et_ocs_115_2021',27,pages([24])).
et_specification('et_ocs_115_2021',27,'san_switch_technical_support_and_updates','documented_item','6.2 O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 7.').
et_provenance('c115_2021_et_00027','et_ocs_115_2021',paragraphs([27])).
et_provenance_page('c115_2021_et_00027','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00027','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00028','ET 6.2.1','6.2.1 Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c115_2021_et_00028','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',28,'6.2.1 Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
et_source_item('et_ocs_115_2021',28,'6.2.1').
et_source_location('et_ocs_115_2021',28,pages([24])).
et_specification('et_ocs_115_2021',28,'san_switch_technical_support_and_updates','documented_item','6.2.1 Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
et_provenance('c115_2021_et_00028','et_ocs_115_2021',paragraphs([28])).
et_provenance_page('c115_2021_et_00028','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00028','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00029','ET 6.3','6.3 A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
clause_of('c115_2021_et_00029','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',29,'6.3 A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_source_item('et_ocs_115_2021',29,'6.3').
et_source_location('et_ocs_115_2021',29,pages([24])).
et_specification('et_ocs_115_2021',29,'san_switch_technical_support_and_updates','documented_item','6.3 A CONTRATADA deverá disponibilizar, número telefônico e endereço de correio eletrônico (e-mail) para acionamento do serviço de suporte técnico, que deverá estar disponível 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana, inclusive feriados.').
et_provenance('c115_2021_et_00029','et_ocs_115_2021',paragraphs([29])).
et_provenance_page('c115_2021_et_00029','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00029','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00030','ET 6.4','6.4 O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
clause_of('c115_2021_et_00030','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',30,'6.4 O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
et_source_item('et_ocs_115_2021',30,'6.4').
et_source_location('et_ocs_115_2021',30,pages([24])).
et_specification('et_ocs_115_2021',30,'san_switch_technical_support_and_updates','documented_item','6.4 O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer componente da solução afetado retorne ao seu estado normal de operação.').
et_provenance('c115_2021_et_00030','et_ocs_115_2021',paragraphs([30])).
et_provenance_page('c115_2021_et_00030','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00030','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00031','ET 6.5','6.5 A contratada arcará com todas as despesas com seus técnicos.').
clause_of('c115_2021_et_00031','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',31,'6.5 A contratada arcará com todas as despesas com seus técnicos.').
et_source_item('et_ocs_115_2021',31,'6.5').
et_source_location('et_ocs_115_2021',31,pages([24])).
et_specification('et_ocs_115_2021',31,'san_switch_technical_support_and_updates','documented_item','6.5 A contratada arcará com todas as despesas com seus técnicos.').
et_provenance('c115_2021_et_00031','et_ocs_115_2021',paragraphs([31])).
et_provenance_page('c115_2021_et_00031','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00031','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00032','ET 6.6','6.6 O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
clause_of('c115_2021_et_00032','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',32,'6.6 O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_source_item('et_ocs_115_2021',32,'6.6').
et_source_location('et_ocs_115_2021',32,pages([24])).
et_specification('et_ocs_115_2021',32,'san_switch_technical_support_and_updates','documented_item','6.6 O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_provenance('c115_2021_et_00032','et_ocs_115_2021',paragraphs([32])).
et_provenance_page('c115_2021_et_00032','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00032','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00033','ET 6.6.1','6.6.1 Manutenção preventiva e corretiva dos componentes da solução;').
clause_of('c115_2021_et_00033','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',33,'6.6.1 Manutenção preventiva e corretiva dos componentes da solução;').
et_source_item('et_ocs_115_2021',33,'6.6.1').
et_source_location('et_ocs_115_2021',33,pages([24])).
et_specification('et_ocs_115_2021',33,'san_switch_technical_support_and_updates','documented_item','6.6.1 Manutenção preventiva e corretiva dos componentes da solução;').
et_provenance('c115_2021_et_00033','et_ocs_115_2021',paragraphs([33])).
et_provenance_page('c115_2021_et_00033','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00033','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00034','ET 6.6.2','6.6.2 Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
clause_of('c115_2021_et_00034','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',34,'6.6.2 Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
et_source_item('et_ocs_115_2021',34,'6.6.2').
et_source_location('et_ocs_115_2021',34,pages([24])).
et_specification('et_ocs_115_2021',34,'san_switch_technical_support_and_updates','documented_item','6.6.2 Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
et_provenance('c115_2021_et_00034','et_ocs_115_2021',paragraphs([34])).
et_provenance_page('c115_2021_et_00034','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00034','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00035','ET 6.6.3','6.6.3 Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados para a solução, bem como a aplicação').
clause_of('c115_2021_et_00035','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',35,'6.6.3 Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados para a solução, bem como a aplicação').
et_source_item('et_ocs_115_2021',35,'6.6.3').
et_source_location('et_ocs_115_2021',35,pages([24])).
et_specification('et_ocs_115_2021',35,'san_switch_technical_support_and_updates','documented_item','6.6.3 Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados para a solução, bem como a aplicação').
et_provenance('c115_2021_et_00035','et_ocs_115_2021',paragraphs([35])).
et_provenance_page('c115_2021_et_00035','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_et_00035','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00036','ET 6.6.3','de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES.').
clause_of('c115_2021_et_00036','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',36,'de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES.').
et_source_item('et_ocs_115_2021',36,'pagina_25').
et_source_location('et_ocs_115_2021',36,pages([25])).
et_specification('et_ocs_115_2021',36,'san_switch_technical_support_and_updates','documented_item','de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES.').
et_provenance('c115_2021_et_00036','et_ocs_115_2021',paragraphs([36])).
et_provenance_page('c115_2021_et_00036','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00036','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00037','ET 6.6.4','6.6.4 Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução;').
clause_of('c115_2021_et_00037','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',37,'6.6.4 Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução;').
et_source_item('et_ocs_115_2021',37,'6.6.4').
et_source_location('et_ocs_115_2021',37,pages([25])).
et_specification('et_ocs_115_2021',37,'san_switch_technical_support_and_updates','documented_item','6.6.4 Resolução de dúvidas e fornecimento de esclarecimentos relativos à Utilização e configuração das funcionalidades dos componentes da solução;').
et_provenance('c115_2021_et_00037','et_ocs_115_2021',paragraphs([37])).
et_provenance_page('c115_2021_et_00037','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00037','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00038','ET 6.6.5','6.6.5 Resolução de problemas relativos ao desempenho dos componentes da solução.').
clause_of('c115_2021_et_00038','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',38,'6.6.5 Resolução de problemas relativos ao desempenho dos componentes da solução.').
et_source_item('et_ocs_115_2021',38,'6.6.5').
et_source_location('et_ocs_115_2021',38,pages([25])).
et_specification('et_ocs_115_2021',38,'san_switch_technical_support_and_updates','documented_item','6.6.5 Resolução de problemas relativos ao desempenho dos componentes da solução.').
et_provenance('c115_2021_et_00038','et_ocs_115_2021',paragraphs([38])).
et_provenance_page('c115_2021_et_00038','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00038','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00039','ET 6.7','6.7 O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
clause_of('c115_2021_et_00039','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',39,'6.7 O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
et_source_item('et_ocs_115_2021',39,'6.7').
et_source_location('et_ocs_115_2021',39,pages([25])).
et_specification('et_ocs_115_2021',39,'san_switch_technical_support_and_updates','documented_item','6.7 O BNDES poderá, durante a vigência do contrato, realizar a movimentação dos comutadores, parcialmente ou em sua totalidade, para outra localidade no Rio de Janeiro, sem que com isso haja qualquer descontinuidade dos serviços de suporte da solução.').
et_provenance('c115_2021_et_00039','et_ocs_115_2021',paragraphs([39])).
et_provenance_page('c115_2021_et_00039','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00039','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00040','ET 6.7.1','6.7.1 O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
clause_of('c115_2021_et_00040','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',40,'6.7.1 O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
et_source_item('et_ocs_115_2021',40,'6.7.1').
et_source_location('et_ocs_115_2021',40,pages([25])).
et_specification('et_ocs_115_2021',40,'san_switch_technical_support_and_updates','documented_item','6.7.1 O procedimento de movimentação não está abrangido pelo objeto desta licitação.').
et_provenance('c115_2021_et_00040','et_ocs_115_2021',paragraphs([40])).
et_provenance_page('c115_2021_et_00040','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00040','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00041','ET 6.7.2','6.7.2 O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade.').
clause_of('c115_2021_et_00041','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',41,'6.7.2 O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade.').
et_source_item('et_ocs_115_2021',41,'6.7.2').
et_source_location('et_ocs_115_2021',41,pages([25])).
et_specification('et_ocs_115_2021',41,'san_switch_technical_support_and_updates','documented_item','6.7.2 O BNDES irá comunicar a movimentação em questão à CONTRATADA com antecedência mínima de 48 (quarenta e oito) horas, a qual deverá executar uma lista de verificação das condições do equipamento antes e após a movimentação, de forma a certificar sua integridade.').
et_provenance('c115_2021_et_00041','et_ocs_115_2021',paragraphs([41])).
et_provenance_page('c115_2021_et_00041','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00041','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00042','ET 6.7.3','6.7.3 Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
clause_of('c115_2021_et_00042','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',42,'6.7.3 Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_source_item('et_ocs_115_2021',42,'6.7.3').
et_source_location('et_ocs_115_2021',42,pages([25])).
et_specification('et_ocs_115_2021',42,'san_switch_technical_support_and_updates','documented_item','6.7.3 Eventuais falhas apuradas na lista de verificação, decorrentes da movimentação do equipamento, serão tratadas pela empresa responsável pelo processo de movimentação.').
et_provenance('c115_2021_et_00042','et_ocs_115_2021',paragraphs([42])).
et_provenance_page('c115_2021_et_00042','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00042','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00043','ET 6.8','6.8 Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
clause_of('c115_2021_et_00043','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',43,'6.8 Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
et_source_item('et_ocs_115_2021',43,'6.8').
et_source_location('et_ocs_115_2021',43,pages([25])).
et_specification('et_ocs_115_2021',43,'san_switch_technical_support_and_updates','documented_item','6.8 Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
et_provenance('c115_2021_et_00043','et_ocs_115_2021',paragraphs([43])).
et_provenance_page('c115_2021_et_00043','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00043','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00044','ET 6.9','6.9 A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
clause_of('c115_2021_et_00044','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',44,'6.9 A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
et_source_item('et_ocs_115_2021',44,'6.9').
et_source_location('et_ocs_115_2021',44,pages([25])).
et_specification('et_ocs_115_2021',44,'san_switch_technical_support_and_updates','documented_item','6.9 A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos softwares e firmwares para os componentes da solução, com a descrição de todas as modificações. Deverá ser encaminhado também todo o material necessário à atualização dos componentes da solução e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
et_provenance('c115_2021_et_00044','et_ocs_115_2021',paragraphs([44])).
et_provenance_page('c115_2021_et_00044','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00044','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00045','ET 6.10','6.10 A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante parceiro OEM Brocade da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante parceiro OEM Brocade e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico.').
clause_of('c115_2021_et_00045','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',45,'6.10 A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante parceiro OEM Brocade da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante parceiro OEM Brocade e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico.').
et_source_item('et_ocs_115_2021',45,'6.10').
et_source_location('et_ocs_115_2021',45,pages([25])).
et_specification('et_ocs_115_2021',45,'san_switch_technical_support_and_updates','documented_item','6.10 A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante parceiro OEM Brocade da solução para a abertura de chamados, para o acompanhamento de chamados encaminhados para o fabricante parceiro OEM Brocade e para o download de novas versões, releases e correções para os componentes da solução, durante o prazo de vigência do serviço de suporte técnico.').
et_provenance('c115_2021_et_00045','et_ocs_115_2021',paragraphs([45])).
et_provenance_page('c115_2021_et_00045','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00045','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00046','ET 6.11','6.11 Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores;').
clause_of('c115_2021_et_00046','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',46,'6.11 Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores;').
et_source_item('et_ocs_115_2021',46,'6.11').
et_source_location('et_ocs_115_2021',46,pages([25])).
et_specification('et_ocs_115_2021',46,'san_switch_technical_support_and_updates','documented_item','6.11 Caso seja necessária a troca de algum equipamento ou peça defeituosa, deverá ser entregue ao BNDES, em caráter definitivo, equipamento ou peça nova com características iguais ou superiores;').
et_provenance('c115_2021_et_00046','et_ocs_115_2021',paragraphs([46])).
et_provenance_page('c115_2021_et_00046','et_ocs_115_2021',pages([25])).
et_clause_scope('c115_2021_et_00046','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00047','ET 6.12','6.12 O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído;').
clause_of('c115_2021_et_00047','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',47,'6.12 O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído;').
et_source_item('et_ocs_115_2021',47,'6.12').
et_source_location('et_ocs_115_2021',47,pages([26])).
et_specification('et_ocs_115_2021',47,'san_switch_technical_support_and_updates','documented_item','6.12 O equipamento ou peça que vier a substituir um equipamento ou peça do BNDES estará sob as mesmas condições de assistência técnica especificada neste documento para o equipamento ou peça que foi substituído;').
et_provenance('c115_2021_et_00047','et_ocs_115_2021',paragraphs([47])).
et_provenance_page('c115_2021_et_00047','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00047','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00048','ET 6.13','6.13 A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição;').
clause_of('c115_2021_et_00048','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',48,'6.13 A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição;').
et_source_item('et_ocs_115_2021',48,'6.13').
et_source_location('et_ocs_115_2021',48,pages([26])).
et_specification('et_ocs_115_2021',48,'san_switch_technical_support_and_updates','documented_item','6.13 A Contratada será responsável pelos serviços de transporte e remessa necessários, seja na remoção de equipamentos ou peças defeituosas ou no envio de equipamentos ou peças novas para substituição;').
et_provenance('c115_2021_et_00048','et_ocs_115_2021',paragraphs([48])).
et_provenance_page('c115_2021_et_00048','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00048','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00049','ET 6.14','6.14 Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
clause_of('c115_2021_et_00049','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',49,'6.14 Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
et_source_item('et_ocs_115_2021',49,'6.14').
et_source_location('et_ocs_115_2021',49,pages([26])).
et_specification('et_ocs_115_2021',49,'san_switch_technical_support_and_updates','documented_item','6.14 Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
et_provenance('c115_2021_et_00049','et_ocs_115_2021',paragraphs([49])).
et_provenance_page('c115_2021_et_00049','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00049','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00050','ET 6.14.1','6.14.1 Número do chamado;').
clause_of('c115_2021_et_00050','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',50,'6.14.1 Número do chamado;').
et_source_item('et_ocs_115_2021',50,'6.14.1').
et_source_location('et_ocs_115_2021',50,pages([26])).
et_specification('et_ocs_115_2021',50,'san_switch_technical_support_and_updates','documented_item','6.14.1 Número do chamado;').
et_provenance('c115_2021_et_00050','et_ocs_115_2021',paragraphs([50])).
et_provenance_page('c115_2021_et_00050','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00050','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00051','ET 6.14.2','6.14.2 Data e hora do chamado;').
clause_of('c115_2021_et_00051','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',51,'6.14.2 Data e hora do chamado;').
et_source_item('et_ocs_115_2021',51,'6.14.2').
et_source_location('et_ocs_115_2021',51,pages([26])).
et_specification('et_ocs_115_2021',51,'san_switch_technical_support_and_updates','documented_item','6.14.2 Data e hora do chamado;').
et_provenance('c115_2021_et_00051','et_ocs_115_2021',paragraphs([51])).
et_provenance_page('c115_2021_et_00051','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00051','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00052','ET 6.14.3','6.14.3 Data e hora do início e do término do atendimento;').
clause_of('c115_2021_et_00052','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',52,'6.14.3 Data e hora do início e do término do atendimento;').
et_source_item('et_ocs_115_2021',52,'6.14.3').
et_source_location('et_ocs_115_2021',52,pages([26])).
et_specification('et_ocs_115_2021',52,'san_switch_technical_support_and_updates','documented_item','6.14.3 Data e hora do início e do término do atendimento;').
et_provenance('c115_2021_et_00052','et_ocs_115_2021',paragraphs([52])).
et_provenance_page('c115_2021_et_00052','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00052','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00053','ET 6.14.4','6.14.4 Identificação do defeito;').
clause_of('c115_2021_et_00053','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',53,'6.14.4 Identificação do defeito;').
et_source_item('et_ocs_115_2021',53,'6.14.4').
et_source_location('et_ocs_115_2021',53,pages([26])).
et_specification('et_ocs_115_2021',53,'san_switch_technical_support_and_updates','documented_item','6.14.4 Identificação do defeito;').
et_provenance('c115_2021_et_00053','et_ocs_115_2021',paragraphs([53])).
et_provenance_page('c115_2021_et_00053','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00053','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00054','ET 6.14.5','6.14.5 Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
clause_of('c115_2021_et_00054','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',54,'6.14.5 Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
et_source_item('et_ocs_115_2021',54,'6.14.5').
et_source_location('et_ocs_115_2021',54,pages([26])).
et_specification('et_ocs_115_2021',54,'san_switch_technical_support_and_updates','documented_item','6.14.5 Identificação unívoca do(s) componente(s) onde a CONTRATADA atuou;').
et_provenance('c115_2021_et_00054','et_ocs_115_2021',paragraphs([54])).
et_provenance_page('c115_2021_et_00054','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00054','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00055','ET 6.14.6','6.14.6 Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
clause_of('c115_2021_et_00055','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',55,'6.14.6 Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_source_item('et_ocs_115_2021',55,'6.14.6').
et_source_location('et_ocs_115_2021',55,pages([26])).
et_specification('et_ocs_115_2021',55,'san_switch_technical_support_and_updates','documented_item','6.14.6 Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_provenance('c115_2021_et_00055','et_ocs_115_2021',paragraphs([55])).
et_provenance_page('c115_2021_et_00055','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00055','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00056','ET 6.15','6.15 A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
clause_of('c115_2021_et_00056','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',56,'6.15 A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_source_item('et_ocs_115_2021',56,'6.15').
et_source_location('et_ocs_115_2021',56,pages([26])).
et_specification('et_ocs_115_2021',56,'san_switch_technical_support_and_updates','documented_item','6.15 A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_provenance('c115_2021_et_00056','et_ocs_115_2021',paragraphs([56])).
et_provenance_page('c115_2021_et_00056','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00056','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00057','ET 6.16','6.16 A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c115_2021_et_00057','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',57,'6.16 A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_source_item('et_ocs_115_2021',57,'6.16').
et_source_location('et_ocs_115_2021',57,pages([26])).
et_specification('et_ocs_115_2021',57,'san_switch_technical_support_and_updates','documented_item','6.16 A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_provenance('c115_2021_et_00057','et_ocs_115_2021',paragraphs([57])).
et_provenance_page('c115_2021_et_00057','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00057','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00058','ET 6.17','6.17 O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7.').
clause_of('c115_2021_et_00058','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',58,'6.17 O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7.').
et_source_item('et_ocs_115_2021',58,'6.17').
et_source_location('et_ocs_115_2021',58,pages([26])).
et_specification('et_ocs_115_2021',58,'san_switch_technical_support_and_updates','documented_item','6.17 O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7.').
et_provenance('c115_2021_et_00058','et_ocs_115_2021',paragraphs([58])).
et_provenance_page('c115_2021_et_00058','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00058','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00059','ET 6.18','6.18 O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call-home, conforme detalhado nos itens a seguir.').
clause_of('c115_2021_et_00059','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',59,'6.18 O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call-home, conforme detalhado nos itens a seguir.').
et_source_item('et_ocs_115_2021',59,'6.18').
et_source_location('et_ocs_115_2021',59,pages([26])).
et_specification('et_ocs_115_2021',59,'san_switch_technical_support_and_updates','documented_item','6.18 O serviço de suporte técnico também será utilizado de forma automatizada nos equipamentos que possuírem recurso de call-home, conforme detalhado nos itens a seguir.').
et_provenance('c115_2021_et_00059','et_ocs_115_2021',paragraphs([59])).
et_provenance_page('c115_2021_et_00059','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00059','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00060','ET 6.19','6.19 Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
clause_of('c115_2021_et_00060','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',60,'6.19 Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
et_source_item('et_ocs_115_2021',60,'6.19').
et_source_location('et_ocs_115_2021',60,pages([26])).
et_specification('et_ocs_115_2021',60,'san_switch_technical_support_and_updates','documented_item','6.19 Deverá ser configurada em conjunto com o BNDES a funcionalidade de acionamento automático do suporte técnico (call home). Entende-se por solução de call home a atuação pró-ativa da equipe de assistência técnica em caso de falhas nos subsistemas de armazenamento. Esta atuação engloba o envio de alertas de forma automática e o tratamento dos problemas que ocasionaram estes alertas, incluindo a notificação da assistência técnica para que a solução seja providenciada.').
et_provenance('c115_2021_et_00060','et_ocs_115_2021',paragraphs([60])).
et_provenance_page('c115_2021_et_00060','et_ocs_115_2021',pages([26])).
et_clause_scope('c115_2021_et_00060','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00061','ET 6.20','6.20 Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 7.').
clause_of('c115_2021_et_00061','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',61,'6.20 Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 7.').
et_source_item('et_ocs_115_2021',61,'6.20').
et_source_location('et_ocs_115_2021',61,pages([27])).
et_specification('et_ocs_115_2021',61,'san_switch_technical_support_and_updates','documented_item','6.20 Os chamados técnicos oriundos de acionamento automático da assistência técnica deverão possuir um tempo de resposta que garanta os níveis de serviço detalhados no item 7.').
et_provenance('c115_2021_et_00061','et_ocs_115_2021',paragraphs([61])).
et_provenance_page('c115_2021_et_00061','et_ocs_115_2021',pages([27])).
et_clause_scope('c115_2021_et_00061','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00062','ET 7','7. NÍVEIS DE SERVIÇO (NS)').
clause_of('c115_2021_et_00062','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',62,'7. NÍVEIS DE SERVIÇO (NS)').
et_source_item('et_ocs_115_2021',62,'7').
et_source_location('et_ocs_115_2021',62,pages([27])).
et_specification('et_ocs_115_2021',62,'san_switch_technical_support_and_updates','documented_item','7. NÍVEIS DE SERVIÇO (NS)').
et_provenance('c115_2021_et_00062','et_ocs_115_2021',paragraphs([62])).
et_provenance_page('c115_2021_et_00062','et_ocs_115_2021',pages([27])).
et_clause_scope('c115_2021_et_00062','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00063','ET 7.1','7.1 Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
clause_of('c115_2021_et_00063','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',63,'7.1 Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_source_item('et_ocs_115_2021',63,'7.1').
et_source_location('et_ocs_115_2021',63,pages([27])).
et_specification('et_ocs_115_2021',63,'san_switch_technical_support_and_updates','documented_item','7.1 Os Níveis de Serviço consistem em bases compreensíveis, tangíveis, objetivamente observáveis e comprováveis de níveis esperados de qualidade da prestação do serviço, parâmetros para os respectivos ajustes e adequações de pagamento.').
et_provenance('c115_2021_et_00063','et_ocs_115_2021',paragraphs([63])).
et_provenance_page('c115_2021_et_00063','et_ocs_115_2021',pages([27])).
et_clause_scope('c115_2021_et_00063','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00064','ET 7.2','7.2 Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
clause_of('c115_2021_et_00064','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',64,'7.2 Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
et_source_item('et_ocs_115_2021',64,'7.2').
et_source_location('et_ocs_115_2021',64,pages([27])).
et_specification('et_ocs_115_2021',64,'san_switch_technical_support_and_updates','documented_item','7.2 Os Níveis de Serviço ora estabelecidos serão exigidos para a conclusão dos serviços e demandas previstos nestas Especificações Técnicas para o serviço de suporte técnico.').
et_provenance('c115_2021_et_00064','et_ocs_115_2021',paragraphs([64])).
et_provenance_page('c115_2021_et_00064','et_ocs_115_2021',pages([27])).
et_clause_scope('c115_2021_et_00064','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00065','ET 7.3','7.3 Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resposta do chamado.').
clause_of('c115_2021_et_00065','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',65,'7.3 Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resposta do chamado.').
et_source_item('et_ocs_115_2021',65,'7.3').
et_source_location('et_ocs_115_2021',65,pages([27])).
et_specification('et_ocs_115_2021',65,'san_switch_technical_support_and_updates','documented_item','7.3 Os Níveis de Serviço para o serviço de suporte técnico e demais demandas apresentam faixas com referência à prioridade e ao tempo de resposta do chamado.').
et_provenance('c115_2021_et_00065','et_ocs_115_2021',paragraphs([65])).
et_provenance_page('c115_2021_et_00065','et_ocs_115_2021',pages([27])).
et_clause_scope('c115_2021_et_00065','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00066','ET 7.4','7.4 Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo para Severidade Descrição resposta Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, com 30 minutos risco a ambientes de produção, tais como: Presencial 1.Crítica Redução de performance, indisponibilidade 4 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, sem 2 horas risco a ambientes de produção, tais como: Presencial 2.Alta Redução de performance, indisponibilidade 12 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha não-crítica (ou risco iminente) que Telefone/web comprometa os comutadores SAN, tais 3 horas como: 3.Média Presencial Redução de performance, falha de 16 horas componente sem criação de ponto único de falha, etc. (horário comercial) 4.Baixa Serviços de configuração, informações, Telefone/web').
clause_of('c115_2021_et_00066','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',66,'7.4 Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo para Severidade Descrição resposta Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, com 30 minutos risco a ambientes de produção, tais como: Presencial 1.Crítica Redução de performance, indisponibilidade 4 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, sem 2 horas risco a ambientes de produção, tais como: Presencial 2.Alta Redução de performance, indisponibilidade 12 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha não-crítica (ou risco iminente) que Telefone/web comprometa os comutadores SAN, tais 3 horas como: 3.Média Presencial Redução de performance, falha de 16 horas componente sem criação de ponto único de falha, etc. (horário comercial) 4.Baixa Serviços de configuração, informações, Telefone/web').
et_source_item('et_ocs_115_2021',66,'7.4').
et_source_location('et_ocs_115_2021',66,pages([27])).
et_specification('et_ocs_115_2021',66,'san_switch_technical_support_and_updates','documented_item','7.4 Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Tempo para Severidade Descrição resposta Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, com 30 minutos risco a ambientes de produção, tais como: Presencial 1.Crítica Redução de performance, indisponibilidade 4 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha crítica ou risco iminente, que Telefone/web comprometa os comutadores SAN, sem 2 horas risco a ambientes de produção, tais como: Presencial 2.Alta Redução de performance, indisponibilidade 12 horas (total ou parcial), falha de módulo (blade), inacessibilidade a serviço ou servidor, (com disponibilidade criação de ponto único de falha, 24x7, inclusive em indisponibilidade de monitoramento, etc. feriados) Falha não-crítica (ou risco iminente) que Telefone/web comprometa os comutadores SAN, tais 3 horas como: 3.Média Presencial Redução de performance, falha de 16 horas componente sem criação de ponto único de falha, etc. (horário comercial) 4.Baixa Serviços de configuração, informações, Telefone/web').
et_provenance('c115_2021_et_00066','et_ocs_115_2021',paragraphs([66])).
et_provenance_page('c115_2021_et_00066','et_ocs_115_2021',pages([27])).
et_clause_scope('c115_2021_et_00066','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00067','ET 7.4','dúvidas, etc. 27 horas').
clause_of('c115_2021_et_00067','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',67,'dúvidas, etc. 27 horas').
et_source_item('et_ocs_115_2021',67,'pagina_28').
et_source_location('et_ocs_115_2021',67,pages([28])).
et_specification('et_ocs_115_2021',67,'san_switch_technical_support_and_updates','documented_item','dúvidas, etc. 27 horas').
et_provenance('c115_2021_et_00067','et_ocs_115_2021',paragraphs([67])).
et_provenance_page('c115_2021_et_00067','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00067','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00068','ET 7.4','Presencial 45 horas').
clause_of('c115_2021_et_00068','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',68,'Presencial 45 horas').
et_source_item('et_ocs_115_2021',68,'pagina_28').
et_source_location('et_ocs_115_2021',68,pages([28])).
et_specification('et_ocs_115_2021',68,'san_switch_technical_support_and_updates','documented_item','Presencial 45 horas').
et_provenance('c115_2021_et_00068','et_ocs_115_2021',paragraphs([68])).
et_provenance_page('c115_2021_et_00068','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00068','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00069','ET 7.4','(horário comercial)').
clause_of('c115_2021_et_00069','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',69,'(horário comercial)').
et_source_item('et_ocs_115_2021',69,'pagina_28').
et_source_location('et_ocs_115_2021',69,pages([28])).
et_specification('et_ocs_115_2021',69,'san_switch_technical_support_and_updates','documented_item','(horário comercial)').
et_provenance('c115_2021_et_00069','et_ocs_115_2021',paragraphs([69])).
et_provenance_page('c115_2021_et_00069','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00069','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00070','ET 7.5','7.5 A tabela acima prevê tempo de resposta para atendimento via telefone/web (chamados relacionados a software ou hardware) e tempo de resposta para atendimento presencial (chamados relacionados a hardware). Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. Caso haja necessidade de atualização do software embarcado (firmware) que compõe a solução de comutadores SAN, este procedimento deverá ser realizado presencialmente.').
clause_of('c115_2021_et_00070','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',70,'7.5 A tabela acima prevê tempo de resposta para atendimento via telefone/web (chamados relacionados a software ou hardware) e tempo de resposta para atendimento presencial (chamados relacionados a hardware). Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. Caso haja necessidade de atualização do software embarcado (firmware) que compõe a solução de comutadores SAN, este procedimento deverá ser realizado presencialmente.').
et_source_item('et_ocs_115_2021',70,'7.5').
et_source_location('et_ocs_115_2021',70,pages([28])).
et_specification('et_ocs_115_2021',70,'san_switch_technical_support_and_updates','documented_item','7.5 A tabela acima prevê tempo de resposta para atendimento via telefone/web (chamados relacionados a software ou hardware) e tempo de resposta para atendimento presencial (chamados relacionados a hardware). Caso o tratamento do incidente só seja possível presencialmente, tais como troca de peças, o tempo total de atendimento será sempre calculado a partir do momento da abertura do chamado, ainda que tenha sido iniciado por telefone/web. Caso haja necessidade de atualização do software embarcado (firmware) que compõe a solução de comutadores SAN, este procedimento deverá ser realizado presencialmente.').
et_provenance('c115_2021_et_00070','et_ocs_115_2021',paragraphs([70])).
et_provenance_page('c115_2021_et_00070','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00070','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00071','ET 7.6','7.6 Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Desta forma, por exemplo, um chamado de severidade 3, não dependente de atendimento presencial, aberto às 16h30 de uma segunda-feira, deverá ter seu atendimento iniciado até as 10h30 do dia seguinte.').
clause_of('c115_2021_et_00071','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',71,'7.6 Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Desta forma, por exemplo, um chamado de severidade 3, não dependente de atendimento presencial, aberto às 16h30 de uma segunda-feira, deverá ter seu atendimento iniciado até as 10h30 do dia seguinte.').
et_source_item('et_ocs_115_2021',71,'7.6').
et_source_location('et_ocs_115_2021',71,pages([28])).
et_specification('et_ocs_115_2021',71,'san_switch_technical_support_and_updates','documented_item','7.6 Considera-se horário comercial aquele compreendido nos dias úteis entre 8h30 e 17h30, no horário de Brasília. Desta forma, por exemplo, um chamado de severidade 3, não dependente de atendimento presencial, aberto às 16h30 de uma segunda-feira, deverá ter seu atendimento iniciado até as 10h30 do dia seguinte.').
et_provenance('c115_2021_et_00071','et_ocs_115_2021',paragraphs([71])).
et_provenance_page('c115_2021_et_00071','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00071','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00072','ET 7.7','7.7 Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente à faixa de prioridade determinada.').
clause_of('c115_2021_et_00072','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',72,'7.7 Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_115_2021',72,'7.7').
et_source_location('et_ocs_115_2021',72,pages([28])).
et_specification('et_ocs_115_2021',72,'san_switch_technical_support_and_updates','documented_item','7.7 Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.4, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo para resposta de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_provenance('c115_2021_et_00072','et_ocs_115_2021',paragraphs([72])).
et_provenance_page('c115_2021_et_00072','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00072','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00073','ET 7.7.1','7.7.1 A contagem do tempo de resposta de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c115_2021_et_00073','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',73,'7.7.1 A contagem do tempo de resposta de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_115_2021',73,'7.7.1').
et_source_location('et_ocs_115_2021',73,pages([28])).
et_specification('et_ocs_115_2021',73,'san_switch_technical_support_and_updates','documented_item','7.7.1 A contagem do tempo de resposta de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_provenance('c115_2021_et_00073','et_ocs_115_2021',paragraphs([73])).
et_provenance_page('c115_2021_et_00073','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00073','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00074','ET 7.7.2','7.7.2 A extensão do tempo de resposta de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c115_2021_et_00074','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',74,'7.7.2 A extensão do tempo de resposta de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_115_2021',74,'7.7.2').
et_source_location('et_ocs_115_2021',74,pages([28])).
et_specification('et_ocs_115_2021',74,'san_switch_technical_support_and_updates','documented_item','7.7.2 A extensão do tempo de resposta de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_provenance('c115_2021_et_00074','et_ocs_115_2021',paragraphs([74])).
et_provenance_page('c115_2021_et_00074','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00074','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00075','ET 7.7.3','7.7.3 O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c115_2021_et_00075','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',75,'7.7.3 O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_115_2021',75,'7.7.3').
et_source_location('et_ocs_115_2021',75,pages([28])).
et_specification('et_ocs_115_2021',75,'san_switch_technical_support_and_updates','documented_item','7.7.3 O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_provenance('c115_2021_et_00075','et_ocs_115_2021',paragraphs([75])).
et_provenance_page('c115_2021_et_00075','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00075','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00076','ET 7.8','7.8 Na hipótese do não atendimento dos prazos estabelecidos no subitem 7.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 7.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico:').
clause_of('c115_2021_et_00076','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',76,'7.8 Na hipótese do não atendimento dos prazos estabelecidos no subitem 7.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 7.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico:').
et_source_item('et_ocs_115_2021',76,'7.8').
et_source_location('et_ocs_115_2021',76,pages([28])).
et_specification('et_ocs_115_2021',76,'san_switch_technical_support_and_updates','documented_item','7.8 Na hipótese do não atendimento dos prazos estabelecidos no subitem 7.5 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas no subitem 7.7, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico:').
et_provenance('c115_2021_et_00076','et_ocs_115_2021',paragraphs([76])).
et_provenance_page('c115_2021_et_00076','et_ocs_115_2021',pages([28])).
et_clause_scope('c115_2021_et_00076','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00077','ET 7.8','Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 30% (trinta por cento) do pagamento CRÍTICA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional.').
clause_of('c115_2021_et_00077','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',77,'Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 30% (trinta por cento) do pagamento CRÍTICA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional.').
et_source_item('et_ocs_115_2021',77,'pagina_29').
et_source_location('et_ocs_115_2021',77,pages([29])).
et_specification('et_ocs_115_2021',77,'san_switch_technical_support_and_updates','documented_item','Prioridade Ajuste no pagamento do serviço de suporte técnico por chamado com nível de serviço não atendido Redução de 30% (trinta por cento) do pagamento CRÍTICA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional.').
et_provenance('c115_2021_et_00077','et_ocs_115_2021',paragraphs([77])).
et_provenance_page('c115_2021_et_00077','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00077','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00078','ET 7.8','Redução de 20% (vinte por cento) do pagamento ALTA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 10% (dez por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional.').
clause_of('c115_2021_et_00078','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',78,'Redução de 20% (vinte por cento) do pagamento ALTA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 10% (dez por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional.').
et_source_item('et_ocs_115_2021',78,'pagina_29').
et_source_location('et_ocs_115_2021',78,pages([29])).
et_specification('et_ocs_115_2021',78,'san_switch_technical_support_and_updates','documented_item','Redução de 20% (vinte por cento) do pagamento ALTA referente ao valor mensal do serviço por hora corrida de atraso ou fração proporcional. Redução de 10% (dez por cento) do pagamento MÉDIA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional. Redução de 5% (cinco por cento) do pagamento BAIXA referente ao valor mensal do serviço por dia corrido de atraso ou fração proporcional.').
et_provenance('c115_2021_et_00078','et_ocs_115_2021',paragraphs([78])).
et_provenance_page('c115_2021_et_00078','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00078','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00079','ET 7.9','7.9 O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c115_2021_et_00079','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',79,'7.9 O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_115_2021',79,'7.9').
et_source_location('et_ocs_115_2021',79,pages([29])).
et_specification('et_ocs_115_2021',79,'san_switch_technical_support_and_updates','documented_item','7.9 O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 11.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_provenance('c115_2021_et_00079','et_ocs_115_2021',paragraphs([79])).
et_provenance_page('c115_2021_et_00079','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00079','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00080','ET 7.9.1','7.9.1 Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c115_2021_et_00080','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',80,'7.9.1 Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_115_2021',80,'7.9.1').
et_source_location('et_ocs_115_2021',80,pages([29])).
et_specification('et_ocs_115_2021',80,'san_switch_technical_support_and_updates','documented_item','7.9.1 Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_provenance('c115_2021_et_00080','et_ocs_115_2021',paragraphs([80])).
et_provenance_page('c115_2021_et_00080','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00080','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00081','ET 7.9.2','7.9.2 A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c115_2021_et_00081','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',81,'7.9.2 A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_115_2021',81,'7.9.2').
et_source_location('et_ocs_115_2021',81,pages([29])).
et_specification('et_ocs_115_2021',81,'san_switch_technical_support_and_updates','documented_item','7.9.2 A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_provenance('c115_2021_et_00081','et_ocs_115_2021',paragraphs([81])).
et_provenance_page('c115_2021_et_00081','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00081','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00082','ET 7.10','7.10 Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c115_2021_et_00082','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',82,'7.10 Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_115_2021',82,'7.10').
et_source_location('et_ocs_115_2021',82,pages([29])).
et_specification('et_ocs_115_2021',82,'san_switch_technical_support_and_updates','documented_item','7.10 Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_provenance('c115_2021_et_00082','et_ocs_115_2021',paragraphs([82])).
et_provenance_page('c115_2021_et_00082','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00082','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00083','ET 8','8. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
clause_of('c115_2021_et_00083','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',83,'8. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
et_source_item('et_ocs_115_2021',83,'8').
et_source_location('et_ocs_115_2021',83,pages([29])).
et_specification('et_ocs_115_2021',83,'san_switch_technical_support_and_updates','documented_item','8. PRAZOS E CONDIÇÕES DE RECEBIMENTO DO SERVIÇO').
et_provenance('c115_2021_et_00083','et_ocs_115_2021',paragraphs([83])).
et_provenance_page('c115_2021_et_00083','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00083','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00084','ET 8.1','8.1 Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
clause_of('c115_2021_et_00084','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',84,'8.1 Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
et_source_item('et_ocs_115_2021',84,'8.1').
et_source_location('et_ocs_115_2021',84,pages([29])).
et_specification('et_ocs_115_2021',84,'san_switch_technical_support_and_updates','documented_item','8.1 Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 10 (dez) dias corridos:').
et_provenance('c115_2021_et_00084','et_ocs_115_2021',paragraphs([84])).
et_provenance_page('c115_2021_et_00084','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00084','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00085','ET 8.1.1','8.1.1 Que continua autorizada a prestar o serviço de suporte técnico e atualização junto ao fabricante parceiro OEM Brocade dos').
clause_of('c115_2021_et_00085','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',85,'8.1.1 Que continua autorizada a prestar o serviço de suporte técnico e atualização junto ao fabricante parceiro OEM Brocade dos').
et_source_item('et_ocs_115_2021',85,'8.1.1').
et_source_location('et_ocs_115_2021',85,pages([29])).
et_specification('et_ocs_115_2021',85,'san_switch_technical_support_and_updates','documented_item','8.1.1 Que continua autorizada a prestar o serviço de suporte técnico e atualização junto ao fabricante parceiro OEM Brocade dos').
et_provenance('c115_2021_et_00085','et_ocs_115_2021',paragraphs([85])).
et_provenance_page('c115_2021_et_00085','et_ocs_115_2021',pages([29])).
et_clause_scope('c115_2021_et_00085','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00086','ET 8.1.1','comutadores SAN listados no item 3, caso a CONTRATADA não seja um dos fabricantes parceiros OEM Brocade.').
clause_of('c115_2021_et_00086','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',86,'comutadores SAN listados no item 3, caso a CONTRATADA não seja um dos fabricantes parceiros OEM Brocade.').
et_source_item('et_ocs_115_2021',86,'pagina_30').
et_source_location('et_ocs_115_2021',86,pages([30])).
et_specification('et_ocs_115_2021',86,'san_switch_technical_support_and_updates','documented_item','comutadores SAN listados no item 3, caso a CONTRATADA não seja um dos fabricantes parceiros OEM Brocade.').
et_provenance('c115_2021_et_00086','et_ocs_115_2021',paragraphs([86])).
et_provenance_page('c115_2021_et_00086','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00086','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00087','ET 8.1.2','8.1.2 Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;').
clause_of('c115_2021_et_00087','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',87,'8.1.2 Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;').
et_source_item('et_ocs_115_2021',87,'8.1.2').
et_source_location('et_ocs_115_2021',87,pages([30])).
et_specification('et_ocs_115_2021',87,'san_switch_technical_support_and_updates','documented_item','8.1.2 Os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA;').
et_provenance('c115_2021_et_00087','et_ocs_115_2021',paragraphs([87])).
et_provenance_page('c115_2021_et_00087','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00087','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00088','ET 8.1.3','8.1.3 O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
clause_of('c115_2021_et_00088','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',88,'8.1.3 O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_source_item('et_ocs_115_2021',88,'8.1.3').
et_source_location('et_ocs_115_2021',88,pages([30])).
et_specification('et_ocs_115_2021',88,'san_switch_technical_support_and_updates','documented_item','8.1.3 O nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES; e').
et_provenance('c115_2021_et_00088','et_ocs_115_2021',paragraphs([88])).
et_provenance_page('c115_2021_et_00088','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00088','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00089','ET 8.1.4','8.1.4 Que foram contratados junto ao fabricante parceiro OEM Brocade o suporte dos equipamentos listados no item 3 pelo período do Contrato.').
clause_of('c115_2021_et_00089','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',89,'8.1.4 Que foram contratados junto ao fabricante parceiro OEM Brocade o suporte dos equipamentos listados no item 3 pelo período do Contrato.').
et_source_item('et_ocs_115_2021',89,'8.1.4').
et_source_location('et_ocs_115_2021',89,pages([30])).
et_specification('et_ocs_115_2021',89,'san_switch_technical_support_and_updates','documented_item','8.1.4 Que foram contratados junto ao fabricante parceiro OEM Brocade o suporte dos equipamentos listados no item 3 pelo período do Contrato.').
et_provenance('c115_2021_et_00089','et_ocs_115_2021',paragraphs([89])).
et_provenance_page('c115_2021_et_00089','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00089','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00090','ET 8.2','8.2 Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
clause_of('c115_2021_et_00090','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',90,'8.2 Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
et_source_item('et_ocs_115_2021',90,'8.2').
et_source_location('et_ocs_115_2021',90,pages([30])).
et_specification('et_ocs_115_2021',90,'san_switch_technical_support_and_updates','documented_item','8.2 Entregues os itens listados acima, a comissão de recebimento do BNDES verificará a sua conformidade com as especificações previstas no Contrato e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessários.').
et_provenance('c115_2021_et_00090','et_ocs_115_2021',paragraphs([90])).
et_provenance_page('c115_2021_et_00090','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00090','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00091','ET 8.3','8.3 Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
clause_of('c115_2021_et_00091','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',91,'8.3 Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
et_source_item('et_ocs_115_2021',91,'8.3').
et_source_location('et_ocs_115_2021',91,pages([30])).
et_specification('et_ocs_115_2021',91,'san_switch_technical_support_and_updates','documented_item','8.3 Verificado, pela comissão de recebimento do BNDES, o atendimento às condições supracitadas, poderão ser iniciados os pagamentos mensais do serviço de suporte.').
et_provenance('c115_2021_et_00091','et_ocs_115_2021',paragraphs([91])).
et_provenance_page('c115_2021_et_00091','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00091','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00092','ET 9','9. PROPOSTA DE PREÇOS').
clause_of('c115_2021_et_00092','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',92,'9. PROPOSTA DE PREÇOS').
et_source_item('et_ocs_115_2021',92,'9').
et_source_location('et_ocs_115_2021',92,pages([30])).
et_specification('et_ocs_115_2021',92,'san_switch_technical_support_and_updates','documented_item','9. PROPOSTA DE PREÇOS').
et_provenance('c115_2021_et_00092','et_ocs_115_2021',paragraphs([92])).
et_provenance_page('c115_2021_et_00092','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00092','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00093','ET 9.1','9.1 O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução, de acordo com as exigências do edital e seus anexos.').
clause_of('c115_2021_et_00093','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',93,'9.1 O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_115_2021',93,'9.1').
et_source_location('et_ocs_115_2021',93,pages([30])).
et_specification('et_ocs_115_2021',93,'san_switch_technical_support_and_updates','documented_item','9.1 O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico e os demais serviços do objeto da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à manutenção da operação da solução, de acordo com as exigências do edital e seus anexos.').
et_provenance('c115_2021_et_00093','et_ocs_115_2021',paragraphs([93])).
et_provenance_page('c115_2021_et_00093','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00093','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00094','ET 9.2','9.2 Os preços deverão ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
clause_of('c115_2021_et_00094','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',94,'9.2 Os preços deverão ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
et_source_item('et_ocs_115_2021',94,'9.2').
et_source_location('et_ocs_115_2021',94,pages([30])).
et_specification('et_ocs_115_2021',94,'san_switch_technical_support_and_updates','documented_item','9.2 Os preços deverão ser preenchidos conforme o respectivo modelo de planilha em formato Excel disponibilizada em conjunto com o edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
et_provenance('c115_2021_et_00094','et_ocs_115_2021',paragraphs([94])).
et_provenance_page('c115_2021_et_00094','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00094','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00095','ET 9.3','9.3 As descrições constantes na planilha estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
clause_of('c115_2021_et_00095','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',95,'9.3 As descrições constantes na planilha estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
et_source_item('et_ocs_115_2021',95,'9.3').
et_source_location('et_ocs_115_2021',95,pages([30])).
et_specification('et_ocs_115_2021',95,'san_switch_technical_support_and_updates','documented_item','9.3 As descrições constantes na planilha estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição dos serviços a serem prestados.').
et_provenance('c115_2021_et_00095','et_ocs_115_2021',paragraphs([95])).
et_provenance_page('c115_2021_et_00095','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00095','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00096','ET 9.4','9.4 O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução por até 46 (quarenta e seis) meses, conforme a planilha de formação de preços.').
clause_of('c115_2021_et_00096','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',96,'9.4 O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução por até 46 (quarenta e seis) meses, conforme a planilha de formação de preços.').
et_source_item('et_ocs_115_2021',96,'9.4').
et_source_location('et_ocs_115_2021',96,pages([30])).
et_specification('et_ocs_115_2021',96,'san_switch_technical_support_and_updates','documented_item','9.4 O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de suporte técnico para os componentes da solução por até 46 (quarenta e seis) meses, conforme a planilha de formação de preços.').
et_provenance('c115_2021_et_00096','et_ocs_115_2021',paragraphs([96])).
et_provenance_page('c115_2021_et_00096','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00096','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00097','ET 9.5','9.5 As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços.').
clause_of('c115_2021_et_00097','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',97,'9.5 As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços.').
et_source_item('et_ocs_115_2021',97,'9.5').
et_source_location('et_ocs_115_2021',97,pages([30])).
et_specification('et_ocs_115_2021',97,'san_switch_technical_support_and_updates','documented_item','9.5 As LICITANTES não poderão alterar a estrutura das planilhas de formação de preços.').
et_provenance('c115_2021_et_00097','et_ocs_115_2021',paragraphs([97])).
et_provenance_page('c115_2021_et_00097','et_ocs_115_2021',pages([30])).
et_clause_scope('c115_2021_et_00097','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00098','ET 9.6','9.6 Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c115_2021_et_00098','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',98,'9.6 Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_115_2021',98,'9.6').
et_source_location('et_ocs_115_2021',98,pages([31])).
et_specification('et_ocs_115_2021',98,'san_switch_technical_support_and_updates','documented_item','9.6 Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_provenance('c115_2021_et_00098','et_ocs_115_2021',paragraphs([98])).
et_provenance_page('c115_2021_et_00098','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00098','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00099','ET 9.6.1','9.6.1 Planilha de preços, conforme modelo de planilha fornecido;').
clause_of('c115_2021_et_00099','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',99,'9.6.1 Planilha de preços, conforme modelo de planilha fornecido;').
et_source_item('et_ocs_115_2021',99,'9.6.1').
et_source_location('et_ocs_115_2021',99,pages([31])).
et_specification('et_ocs_115_2021',99,'san_switch_technical_support_and_updates','documented_item','9.6.1 Planilha de preços, conforme modelo de planilha fornecido;').
et_provenance('c115_2021_et_00099','et_ocs_115_2021',paragraphs([99])).
et_provenance_page('c115_2021_et_00099','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00099','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00100','ET 9.6.2','9.6.2 Caso a LICITANTE não seja um dos fabricantes parceiros OEM Brocade, deverá apresentar declaração de que os serviços de suporte técnico serão contratados pela Licitante junto ao fabricante parceiro OEM Brocade, para todos os hardwares e softwares da solução, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante parceiro OEM Brocade para comercialização dos serviços ofertados, conforme modelo definido no item 18 destas Especificações Técnicas.').
clause_of('c115_2021_et_00100','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',100,'9.6.2 Caso a LICITANTE não seja um dos fabricantes parceiros OEM Brocade, deverá apresentar declaração de que os serviços de suporte técnico serão contratados pela Licitante junto ao fabricante parceiro OEM Brocade, para todos os hardwares e softwares da solução, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante parceiro OEM Brocade para comercialização dos serviços ofertados, conforme modelo definido no item 18 destas Especificações Técnicas.').
et_source_item('et_ocs_115_2021',100,'9.6.2').
et_source_location('et_ocs_115_2021',100,pages([31])).
et_specification('et_ocs_115_2021',100,'san_switch_technical_support_and_updates','documented_item','9.6.2 Caso a LICITANTE não seja um dos fabricantes parceiros OEM Brocade, deverá apresentar declaração de que os serviços de suporte técnico serão contratados pela Licitante junto ao fabricante parceiro OEM Brocade, para todos os hardwares e softwares da solução, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante parceiro OEM Brocade para comercialização dos serviços ofertados, conforme modelo definido no item 18 destas Especificações Técnicas.').
et_provenance('c115_2021_et_00100','et_ocs_115_2021',paragraphs([100])).
et_provenance_page('c115_2021_et_00100','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00100','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00101','ET 9.6.3','9.6.3 Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
clause_of('c115_2021_et_00101','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',101,'9.6.3 Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
et_source_item('et_ocs_115_2021',101,'9.6.3').
et_source_location('et_ocs_115_2021',101,pages([31])).
et_specification('et_ocs_115_2021',101,'san_switch_technical_support_and_updates','documented_item','9.6.3 Declaração, conforme disposto no Anexo I da Instrução Normativa SGD/ME nº 01/2019, baseada no Acórdão nº 2.569/2018 do Plenário do TCU, da não ocorrência de registro de oportunidade, em atenção à garantia dos princípios da isonomia e da seleção da proposta mais vantajosa.').
et_provenance('c115_2021_et_00101','et_ocs_115_2021',paragraphs([101])).
et_provenance_page('c115_2021_et_00101','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00101','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00102','ET 9.7','9.7 É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
clause_of('c115_2021_et_00102','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',102,'9.7 É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_115_2021',102,'9.7').
et_source_location('et_ocs_115_2021',102,pages([31])).
et_specification('et_ocs_115_2021',102,'san_switch_technical_support_and_updates','documented_item','9.7 É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_provenance('c115_2021_et_00102','et_ocs_115_2021',paragraphs([102])).
et_provenance_page('c115_2021_et_00102','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00102','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00103','ET 10','10. PAGAMENTOS').
clause_of('c115_2021_et_00103','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',103,'10. PAGAMENTOS').
et_source_item('et_ocs_115_2021',103,'10').
et_source_location('et_ocs_115_2021',103,pages([31])).
et_specification('et_ocs_115_2021',103,'san_switch_technical_support_and_updates','documented_item','10. PAGAMENTOS').
et_provenance('c115_2021_et_00103','et_ocs_115_2021',paragraphs([103])).
et_provenance_page('c115_2021_et_00103','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00103','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00104','ET 10.1','10.1 Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
clause_of('c115_2021_et_00104','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',104,'10.1 Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
et_source_item('et_ocs_115_2021',104,'10.1').
et_source_location('et_ocs_115_2021',104,pages([31])).
et_specification('et_ocs_115_2021',104,'san_switch_technical_support_and_updates','documented_item','10.1 Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico contratado:').
et_provenance('c115_2021_et_00104','et_ocs_115_2021',paragraphs([104])).
et_provenance_page('c115_2021_et_00104','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00104','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00105','ET 10.1.1','10.1.1 O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.8 e 7.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
clause_of('c115_2021_et_00105','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',105,'10.1.1 O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.8 e 7.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_115_2021',105,'10.1.1').
et_source_location('et_ocs_115_2021',105,pages([31])).
et_specification('et_ocs_115_2021',105,'san_switch_technical_support_and_updates','documented_item','10.1.1 O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.8 e 7.9, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_provenance('c115_2021_et_00105','et_ocs_115_2021',paragraphs([105])).
et_provenance_page('c115_2021_et_00105','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00105','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00106','ET 10.1.1.1','10.1.1.1 A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
clause_of('c115_2021_et_00106','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',106,'10.1.1.1 A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_item('et_ocs_115_2021',106,'10.1.1.1').
et_source_location('et_ocs_115_2021',106,pages([31])).
et_specification('et_ocs_115_2021',106,'san_switch_technical_support_and_updates','documented_item','10.1.1.1 A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_provenance('c115_2021_et_00106','et_ocs_115_2021',paragraphs([106])).
et_provenance_page('c115_2021_et_00106','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00106','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00107','ET 10.1.2','10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis').
clause_of('c115_2021_et_00107','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',107,'10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis').
et_source_item('et_ocs_115_2021',107,'10.1.2').
et_source_location('et_ocs_115_2021',107,pages([31])).
et_specification('et_ocs_115_2021',107,'san_switch_technical_support_and_updates','documented_item','10.1.2. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à Contratada emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis').
et_provenance('c115_2021_et_00107','et_ocs_115_2021',paragraphs([107])).
et_provenance_page('c115_2021_et_00107','et_ocs_115_2021',pages([31])).
et_clause_scope('c115_2021_et_00107','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00108','ET 10.1.2','entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c115_2021_et_00108','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',108,'entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_115_2021',108,'pagina_32').
et_source_location('et_ocs_115_2021',108,pages([32])).
et_specification('et_ocs_115_2021',108,'san_switch_technical_support_and_updates','documented_item','entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_provenance('c115_2021_et_00108','et_ocs_115_2021',paragraphs([108])).
et_provenance_page('c115_2021_et_00108','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00108','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00109','ET 10.1.2','10.1..3 A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
clause_of('c115_2021_et_00109','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',109,'10.1..3 A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
et_source_item('et_ocs_115_2021',109,'pagina_32').
et_source_location('et_ocs_115_2021',109,pages([32])).
et_specification('et_ocs_115_2021',109,'san_switch_technical_support_and_updates','documented_item','10.1..3 A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
et_provenance('c115_2021_et_00109','et_ocs_115_2021',paragraphs([109])).
et_provenance_page('c115_2021_et_00109','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00109','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00110','ET 11','11. PENALIDADES').
clause_of('c115_2021_et_00110','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',110,'11. PENALIDADES').
et_source_item('et_ocs_115_2021',110,'11').
et_source_location('et_ocs_115_2021',110,pages([32])).
et_specification('et_ocs_115_2021',110,'san_switch_technical_support_and_updates','documented_item','11. PENALIDADES').
et_provenance('c115_2021_et_00110','et_ocs_115_2021',paragraphs([110])).
et_provenance_page('c115_2021_et_00110','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00110','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00111','ET 11.1','11.1 Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c115_2021_et_00111','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',111,'11.1 Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_115_2021',111,'11.1').
et_source_location('et_ocs_115_2021',111,pages([32])).
et_specification('et_ocs_115_2021',111,'san_switch_technical_support_and_updates','documented_item','11.1 Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_provenance('c115_2021_et_00111','et_ocs_115_2021',paragraphs([111])).
et_provenance_page('c115_2021_et_00111','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00111','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00112','ET 11.1.1','11.1.1 Advertência;').
clause_of('c115_2021_et_00112','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',112,'11.1.1 Advertência;').
et_source_item('et_ocs_115_2021',112,'11.1.1').
et_source_location('et_ocs_115_2021',112,pages([32])).
et_specification('et_ocs_115_2021',112,'san_switch_technical_support_and_updates','documented_item','11.1.1 Advertência;').
et_provenance('c115_2021_et_00112','et_ocs_115_2021',paragraphs([112])).
et_provenance_page('c115_2021_et_00112','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00112','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00113','ET 11.1.2','11.1.2 Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificações Técnicas;').
clause_of('c115_2021_et_00113','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',113,'11.1.2 Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificações Técnicas;').
et_source_item('et_ocs_115_2021',113,'11.1.2').
et_source_location('et_ocs_115_2021',113,pages([32])).
et_specification('et_ocs_115_2021',113,'san_switch_technical_support_and_updates','documented_item','11.1.2 Multa de até 10% (dez por cento) do valor global do CONTRATO, caso seja ultrapassado o limite de desconto previsto no item 7.9 das Especificações Técnicas;').
et_provenance('c115_2021_et_00113','et_ocs_115_2021',paragraphs([113])).
et_provenance_page('c115_2021_et_00113','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00113','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00114','ET 11.1.3','11.1.3 Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas.').
clause_of('c115_2021_et_00114','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',114,'11.1.3 Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas.').
et_source_item('et_ocs_115_2021',114,'11.1.3').
et_source_location('et_ocs_115_2021',114,pages([32])).
et_specification('et_ocs_115_2021',114,'san_switch_technical_support_and_updates','documented_item','11.1.3 Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 11.1.2 destas Especificações Técnicas.').
et_provenance('c115_2021_et_00114','et_ocs_115_2021',paragraphs([114])).
et_provenance_page('c115_2021_et_00114','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00114','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00115','ET 11.1.4','11.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
clause_of('c115_2021_et_00115','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',115,'11.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_115_2021',115,'11.1.4').
et_source_location('et_ocs_115_2021',115,pages([32])).
et_specification('et_ocs_115_2021',115,'san_switch_technical_support_and_updates','documented_item','11.1.4 Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_provenance('c115_2021_et_00115','et_ocs_115_2021',paragraphs([115])).
et_provenance_page('c115_2021_et_00115','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00115','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00116','ET 11.2','11.2 O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
clause_of('c115_2021_et_00116','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',116,'11.2 O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
et_source_item('et_ocs_115_2021',116,'11.2').
et_source_location('et_ocs_115_2021',116,pages([32])).
et_specification('et_ocs_115_2021',116,'san_switch_technical_support_and_updates','documented_item','11.2 O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
et_provenance('c115_2021_et_00116','et_ocs_115_2021',paragraphs([116])).
et_provenance_page('c115_2021_et_00116','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00116','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00117','ET 11.3','11.3 Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
clause_of('c115_2021_et_00117','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',117,'11.3 Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_source_item('et_ocs_115_2021',117,'11.3').
et_source_location('et_ocs_115_2021',117,pages([32])).
et_specification('et_ocs_115_2021',117,'san_switch_technical_support_and_updates','documented_item','11.3 Em qualquer hipótese de aplicação de penalidades serão assegurados à CONTRATADA o contraditório e a ampla defesa.').
et_provenance('c115_2021_et_00117','et_ocs_115_2021',paragraphs([117])).
et_provenance_page('c115_2021_et_00117','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00117','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00118','ET 11.4','11.4 A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado.').
clause_of('c115_2021_et_00118','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',118,'11.4 A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado.').
et_source_item('et_ocs_115_2021',118,'11.4').
et_source_location('et_ocs_115_2021',118,pages([32])).
et_specification('et_ocs_115_2021',118,'san_switch_technical_support_and_updates','documented_item','11.4 A aplicação das sanções previstas não impede a rescisão do CONTRATO por iniciativa do BNDES, nas hipóteses previstas na legislação e no contrato a ser celebrado.').
et_provenance('c115_2021_et_00118','et_ocs_115_2021',paragraphs([118])).
et_provenance_page('c115_2021_et_00118','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00118','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00119','ET 12','12. GARANTIA CONTRATUAL').
clause_of('c115_2021_et_00119','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',119,'12. GARANTIA CONTRATUAL').
et_source_item('et_ocs_115_2021',119,'12').
et_source_location('et_ocs_115_2021',119,pages([32])).
et_specification('et_ocs_115_2021',119,'san_switch_technical_support_and_updates','documented_item','12. GARANTIA CONTRATUAL').
et_provenance('c115_2021_et_00119','et_ocs_115_2021',paragraphs([119])).
et_provenance_page('c115_2021_et_00119','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00119','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00120','ET 12.1','12.1 A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
clause_of('c115_2021_et_00120','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',120,'12.1 A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_source_item('et_ocs_115_2021',120,'12.1').
et_source_location('et_ocs_115_2021',120,pages([32])).
et_specification('et_ocs_115_2021',120,'san_switch_technical_support_and_updates','documented_item','12.1 A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do Contrato, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_provenance('c115_2021_et_00120','et_ocs_115_2021',paragraphs([120])).
et_provenance_page('c115_2021_et_00120','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00120','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00121','ET 13','13. VIGÊNCIA CONTRATUAL').
clause_of('c115_2021_et_00121','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',121,'13. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_115_2021',121,'13').
et_source_location('et_ocs_115_2021',121,pages([32])).
et_specification('et_ocs_115_2021',121,'san_switch_technical_support_and_updates','documented_item','13. VIGÊNCIA CONTRATUAL').
et_provenance('c115_2021_et_00121','et_ocs_115_2021',paragraphs([121])).
et_provenance_page('c115_2021_et_00121','et_ocs_115_2021',pages([32])).
et_clause_scope('c115_2021_et_00121','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00122','ET 13.1','13.1 Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 12/05/2021 ou a contar da assinatura do Contrato, o que ocorrer por último, e se encerrará em 46 (quarenta e seis) meses.').
clause_of('c115_2021_et_00122','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',122,'13.1 Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 12/05/2021 ou a contar da assinatura do Contrato, o que ocorrer por último, e se encerrará em 46 (quarenta e seis) meses.').
et_source_item('et_ocs_115_2021',122,'13.1').
et_source_location('et_ocs_115_2021',122,pages([33])).
et_specification('et_ocs_115_2021',122,'san_switch_technical_support_and_updates','documented_item','13.1 Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO se iniciará em 12/05/2021 ou a contar da assinatura do Contrato, o que ocorrer por último, e se encerrará em 46 (quarenta e seis) meses.').
et_provenance('c115_2021_et_00122','et_ocs_115_2021',paragraphs([122])).
et_provenance_page('c115_2021_et_00122','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00122','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00123','ET 14','14. REAJUSTE').
clause_of('c115_2021_et_00123','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',123,'14. REAJUSTE').
et_source_item('et_ocs_115_2021',123,'14').
et_source_location('et_ocs_115_2021',123,pages([33])).
et_specification('et_ocs_115_2021',123,'san_switch_technical_support_and_updates','documented_item','14. REAJUSTE').
et_provenance('c115_2021_et_00123','et_ocs_115_2021',paragraphs([123])).
et_provenance_page('c115_2021_et_00123','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00123','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00124','ET 14.1','14.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
clause_of('c115_2021_et_00124','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',124,'14.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_source_item('et_ocs_115_2021',124,'14.1').
et_source_location('et_ocs_115_2021',124,pages([33])).
et_specification('et_ocs_115_2021',124,'san_switch_technical_support_and_updates','documented_item','14.1 O equilíbrio econômico-financeiro do contrato será mantido, conforme o caso, pela revisão ou pelo reajuste, observados os limites e condições constantes da minuta de Contrato aprovada pelo BNDES. O reajuste estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo. Ressalte-se que este índice vem sendo utilizado nos contratos cujo objeto compreenda bens e serviços de TI.').
et_provenance('c115_2021_et_00124','et_ocs_115_2021',paragraphs([124])).
et_provenance_page('c115_2021_et_00124','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00124','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00125','ET 15','15. OBRIGAÇÕES DA CONTRATADA').
clause_of('c115_2021_et_00125','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',125,'15. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_115_2021',125,'15').
et_source_location('et_ocs_115_2021',125,pages([33])).
et_specification('et_ocs_115_2021',125,'san_switch_technical_support_and_updates','documented_item','15. OBRIGAÇÕES DA CONTRATADA').
et_provenance('c115_2021_et_00125','et_ocs_115_2021',paragraphs([125])).
et_provenance_page('c115_2021_et_00125','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00125','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00126','ET 15.1','15.1 Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
clause_of('c115_2021_et_00126','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',126,'15.1 Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
et_source_item('et_ocs_115_2021',126,'15.1').
et_source_location('et_ocs_115_2021',126,pages([33])).
et_specification('et_ocs_115_2021',126,'san_switch_technical_support_and_updates','documented_item','15.1 Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
et_provenance('c115_2021_et_00126','et_ocs_115_2021',paragraphs([126])).
et_provenance_page('c115_2021_et_00126','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00126','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00127','ET 15.2','15.2 Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
clause_of('c115_2021_et_00127','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',127,'15.2 Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
et_source_item('et_ocs_115_2021',127,'15.2').
et_source_location('et_ocs_115_2021',127,pages([33])).
et_specification('et_ocs_115_2021',127,'san_switch_technical_support_and_updates','documented_item','15.2 Manter, durante toda a vigência do Contrato, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
et_provenance('c115_2021_et_00127','et_ocs_115_2021',paragraphs([127])).
et_provenance_page('c115_2021_et_00127','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00127','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00128','ET 15.3','15.3 Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
clause_of('c115_2021_et_00128','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',128,'15.3 Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
et_source_item('et_ocs_115_2021',128,'15.3').
et_source_location('et_ocs_115_2021',128,pages([33])).
et_specification('et_ocs_115_2021',128,'san_switch_technical_support_and_updates','documented_item','15.3 Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do Contrato (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4).').
et_provenance('c115_2021_et_00128','et_ocs_115_2021',paragraphs([128])).
et_provenance_page('c115_2021_et_00128','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00128','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00129','ET 15.4','15.4 Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c115_2021_et_00129','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',129,'15.4 Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_115_2021',129,'15.4').
et_source_location('et_ocs_115_2021',129,pages([33])).
et_specification('et_ocs_115_2021',129,'san_switch_technical_support_and_updates','documented_item','15.4 Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_provenance('c115_2021_et_00129','et_ocs_115_2021',paragraphs([129])).
et_provenance_page('c115_2021_et_00129','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00129','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00130','ET 15.5','15.5 Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c115_2021_et_00130','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',130,'15.5 Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_115_2021',130,'15.5').
et_source_location('et_ocs_115_2021',130,pages([33])).
et_specification('et_ocs_115_2021',130,'san_switch_technical_support_and_updates','documented_item','15.5 Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_provenance('c115_2021_et_00130','et_ocs_115_2021',paragraphs([130])).
et_provenance_page('c115_2021_et_00130','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00130','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00131','ET 15.6','15.6 Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c115_2021_et_00131','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',131,'15.6 Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_115_2021',131,'15.6').
et_source_location('et_ocs_115_2021',131,pages([33])).
et_specification('et_ocs_115_2021',131,'san_switch_technical_support_and_updates','documented_item','15.6 Apresentar, quando da assinatura do Contrato, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_provenance('c115_2021_et_00131','et_ocs_115_2021',paragraphs([131])).
et_provenance_page('c115_2021_et_00131','et_ocs_115_2021',pages([33])).
et_clause_scope('c115_2021_et_00131','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00132','ET 15.7','15.7 Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
clause_of('c115_2021_et_00132','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',132,'15.7 Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
et_source_item('et_ocs_115_2021',132,'15.7').
et_source_location('et_ocs_115_2021',132,pages([34])).
et_specification('et_ocs_115_2021',132,'san_switch_technical_support_and_updates','documented_item','15.7 Apresentar, antes do início da prestação dos serviços e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade – Modelo B (Profissionais), conforme minuta constante do Edital, assinado pelos profissionais;').
et_provenance('c115_2021_et_00132','et_ocs_115_2021',paragraphs([132])).
et_provenance_page('c115_2021_et_00132','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00132','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00133','ET 15.8','15.8 Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c115_2021_et_00133','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',133,'15.8 Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_item('et_ocs_115_2021',133,'15.8').
et_source_location('et_ocs_115_2021',133,pages([34])).
et_specification('et_ocs_115_2021',133,'san_switch_technical_support_and_updates','documented_item','15.8 Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_provenance('c115_2021_et_00133','et_ocs_115_2021',paragraphs([133])).
et_provenance_page('c115_2021_et_00133','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00133','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00134','ET 15.9','15.9 Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c115_2021_et_00134','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',134,'15.9 Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_115_2021',134,'15.9').
et_source_location('et_ocs_115_2021',134,pages([34])).
et_specification('et_ocs_115_2021',134,'san_switch_technical_support_and_updates','documented_item','15.9 Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_provenance('c115_2021_et_00134','et_ocs_115_2021',paragraphs([134])).
et_provenance_page('c115_2021_et_00134','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00134','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00135','ET 15.10','15.10 Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c115_2021_et_00135','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',135,'15.10 Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_115_2021',135,'15.10').
et_source_location('et_ocs_115_2021',135,pages([34])).
et_specification('et_ocs_115_2021',135,'san_switch_technical_support_and_updates','documented_item','15.10 Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_provenance('c115_2021_et_00135','et_ocs_115_2021',paragraphs([135])).
et_provenance_page('c115_2021_et_00135','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00135','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00136','ET 15.11','15.11 Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
clause_of('c115_2021_et_00136','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',136,'15.11 Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
et_source_item('et_ocs_115_2021',136,'15.11').
et_source_location('et_ocs_115_2021',136,pages([34])).
et_specification('et_ocs_115_2021',136,'san_switch_technical_support_and_updates','documented_item','15.11 Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.4);').
et_provenance('c115_2021_et_00136','et_ocs_115_2021',paragraphs([136])).
et_provenance_page('c115_2021_et_00136','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00136','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00137','ET 15.12','15.12 Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c115_2021_et_00137','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',137,'15.12 Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_source_item('et_ocs_115_2021',137,'15.12').
et_source_location('et_ocs_115_2021',137,pages([34])).
et_specification('et_ocs_115_2021',137,'san_switch_technical_support_and_updates','documented_item','15.12 Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_provenance('c115_2021_et_00137','et_ocs_115_2021',paragraphs([137])).
et_provenance_page('c115_2021_et_00137','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00137','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00138','ET 15.13','15.13 Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c115_2021_et_00138','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',138,'15.13 Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_source_item('et_ocs_115_2021',138,'15.13').
et_source_location('et_ocs_115_2021',138,pages([34])).
et_specification('et_ocs_115_2021',138,'san_switch_technical_support_and_updates','documented_item','15.13 Além das obrigações usualmente aplicadas à Contratada, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_provenance('c115_2021_et_00138','et_ocs_115_2021',paragraphs([138])).
et_provenance_page('c115_2021_et_00138','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00138','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00139','ET 16','16. VALOR ESTIMADO DA LICITAÇÃO').
clause_of('c115_2021_et_00139','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',139,'16. VALOR ESTIMADO DA LICITAÇÃO').
et_source_item('et_ocs_115_2021',139,'16').
et_source_location('et_ocs_115_2021',139,pages([34])).
et_specification('et_ocs_115_2021',139,'san_switch_technical_support_and_updates','documented_item','16. VALOR ESTIMADO DA LICITAÇÃO').
et_provenance('c115_2021_et_00139','et_ocs_115_2021',paragraphs([139])).
et_provenance_page('c115_2021_et_00139','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00139','general').
contract_clause('contrato_ocs_115_2021','c115_2021_et_00140','ET 16.1','16.1 O valor global estimado para o objeto em tela é de R$ 945.674,44 (novecentos e quarenta e cinco mil, seiscentos e setenta e quatro reais e quarenta e quatro centavos).').
clause_of('c115_2021_et_00140','contrato_ocs_115_2021').
et_source_paragraph('et_ocs_115_2021',140,'16.1 O valor global estimado para o objeto em tela é de R$ 945.674,44 (novecentos e quarenta e cinco mil, seiscentos e setenta e quatro reais e quarenta e quatro centavos).').
et_source_item('et_ocs_115_2021',140,'16.1').
et_source_location('et_ocs_115_2021',140,pages([34])).
et_specification('et_ocs_115_2021',140,'san_switch_technical_support_and_updates','documented_item','16.1 O valor global estimado para o objeto em tela é de R$ 945.674,44 (novecentos e quarenta e cinco mil, seiscentos e setenta e quatro reais e quarenta e quatro centavos).').
et_provenance('c115_2021_et_00140','et_ocs_115_2021',paragraphs([140])).
et_provenance_page('c115_2021_et_00140','et_ocs_115_2021',pages([34])).
et_clause_scope('c115_2021_et_00140','general').
et_document('et_ocs_115_2021','Contrato_OCS_115_2021.pdf','1ee378626d8503edef279a7ee2a9506b627ba5f55a46ddb535e85aca1cbbfc05').
et_document_for_contract('et_ocs_115_2021','contrato_ocs_115_2021').
et_document_pdf_pages('et_ocs_115_2021',[22,23,24,25,26,27,28,29,30,31,32,33,34]).
et_document_link('et_ocs_115_2021','contrato_ocs_115_2021','c115_2021_main_00004').
annex_document_status('contrato_ocs_115_2021',2,'contract_annex_document').
annex_source_unit('doc_ocs_115_2021',2,'page_35',[35],'PREGÃO ELETRÔNICO Nº 27/2021 - BNDES ANEXO II – PROPOSTA PREGÃO ELETRÔNICO Nº 27/2021 – BNDES LICITANTE: DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA. CNPJ: 03.535.902/0001-10 ENDEREÇO: Q SHS QUADRA 6 BLOCOS A AO F LOTE 1 - SETOR SHS QUADRA 06 CONJ A BLOCO A SALA 102 - ASA SUL – BRASÍLIA / DF – CEP: 70.322-915 TELEFONE: (21) 99467-1070 E-MAIL: marcelo.rosembrach@decision-tec.com.br REPRESENTANTE LEGAL: MARCELO ROSEMBRACH NACIONALIDADE: BRASILEIRA ESTADO CIVIL: CASADO PROFISSÃO: Gerente Executivo de Vendas - RJ FUNÇÃO NA SOCIEDADE: Funcionário - Gerente de Contas RG: 12815921 / 18-10-2000 / DETRANRJ CPF: 095.199.897-81 ESTABELECIMENTOS VINCULADOS À EXECUÇÃO CONTRATUAL (MATRIZ/FILIAL): RAZÃO SOCIAL: DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA CNPJ: 03.535.902/0001-10 ENDEREÇO: Q SHS QUADRA 6 BLOCOS A AO F LOTE 1 - SETOR SHS QUADRA 06 CONJ A BLOCO A SALA 102 - ASA SUL – BRASÍLIA / DF – CEP: 70.322-915 DESCRIÇÃO DO OBJETO: Contratação de serviços de suporte técnico para a solução de comutadores SAN (storage) do BNDES, compreendendo as atividades de atualização de software e manutenção de hardware.').
annex_source_unit('doc_ocs_115_2021',2,'page_36',[36],'O Licitante DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., declara ter ciência e aceitar todas as exigências do Edital do Pregão em referência, bem como todas as condições de execução do objeto, propondo sua execução pelo valor global de R$ 479.998,96 (Quatrocentos e setenta nove mil, novecentos e noventa oito reais e noventa seis centavos), observado(s) o(s) valor(es) unitário(s) cotado(s) na(s) planilha(s) acima. Declara, outrossim, que o valor proposto inclui todas as despesas e custos, diretos e indiretos (tais como tributos, encargos sociais e trabalhistas, contribuições, transporte, viagens, seguro e insumos), necessários ao cumprimento integral do objeto. Por fim, o Licitante DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., informa que a validade da presente proposta é de 60 (sessenta) dias. Rio de Janeiro, 10 de junho de 2021. . Representante Legal da Sociedade: ______________________________ Nome: MARCELO ROSEMBRACH | Cargo: Gerente Executivo de Vendas - RJ CPF: 095.199.897-81 | Telefone: 21 99467-1070 | E-mail: marcelo.rosembrach@decision- tec.com.br | ID: 12815921 / 18-10-2000 / DETRANRJ').
annex_document_status('contrato_ocs_115_2021',3,'contract_annex_document').
annex_source_unit('doc_ocs_115_2021',3,'page_37',[37],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 - BNDES ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocaçãodo Risco Mitigadoras Risco Risco Atinente Atraso na execução do objeto contratual por Período sem Diligência da Contratada Ao Tempo da culpa da Contratada. cobertura dos Contratada na Execução serviços de execução suporte e contratual. aplicação de penalidades. Fatos retardadores ou impeditivos da execução Período sem Planejamento Contratada do Contrato próprios do risco ordinário da cobertura dos empresarial. atividade empresarial ou da execução. serviços de suporte. Atraso na execução do objeto contratual por Período sem Cumprimento BNDES culpa do BNDES cobertura dos pelo BNDES das serviços de atividades suporte. necessárias a regular execução contratual. Fatos retardadores ou impeditivos da execução Aumento do custo Revisão de BNDES do Contrato que não estejam na sua álea do produto e/ou do preço. ordinária, tais como fatos do príncipe, caso serviço. fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Risco da Alteração de enquadramento tributário, em Aumento ou Planejamento Contratada Atividade razão do resultado ou de mudança da atividade diminuição do tributário. Empresarial empresarial, bem como por erro da Contratada lucro da na avaliação da hipótese de incidência Contratada. tributária. Variação da taxa de câmbio Aumento do custo Instrumentos Contratada do produto e/ou do financeiros serviço. de proteção cambial (hedge). Elevação dos custos operacionais para o Aumento do custo Reajuste anual BNDES desenvolvimento da atividade empresarial em do produto e/ou do de preço. geral e para a execução do objeto em serviço. particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra. Elevação dos custos operacionais definidos na Planejamento Contratado linha anterior, quando superior ao índice de empresarial. reajuste previsto na Cláusula de Equilíbrio Aumento do custo Econômico- Financeiro do Contrato. do produto e/ou do serviço. 37').
annex_source_unit('doc_ocs_115_2021',3,'page_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 Riscos Responsabilização do BNDES por verbas Geração de custos Ressarcimento, Contratada Trabalhista e trabalhistas e previdenciárias dos profissionais trabalhistas e/ou pela Contratada, Previdenciário da Contratada alocados na execução do objeto previdenciários ou retenção de contratual. para o BNDES, pagamento e além de eventuais compensação honorários com valores a advocatícios, esta devidos, da multas e verbas quantia sucumbenciais. despendida pelo BNDES. Risco Responsabilização do BNDES por Débito ou Ressarcimento, Contratada Tributário recolhimento indevido em valor menor ou maior crédito tributário pela Contratada, e Fiscal (não que o necessário, ou ainda de ausência de ou fiscal (não ou retenção de tributário). recolhimento, quando devido, sem que haja tributário). pagamento e culpa do BNDES. compensação com valores a esta devidos, da quantia despendida pelo BNDES. 38').
annex_document_status('contrato_ocs_115_2021',4,'named_term_signature_not_confirmed').
annex_source_unit('doc_ocs_115_2021',4,'page_39',[39],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 - BNDES ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL DECISION SERVICOS DE TECNOLOGIA DA INFORMACAO LTDA., por seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 115/2021 - SRM 4400004655, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal do BNDES, signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações confidenciais a que venha a ter acesso; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 39').
annex_source_unit('doc_ocs_115_2021',4,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 115/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 115/2021, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 115/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço, seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 115/2021, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. 40').
annex_source_unit('doc_ocs_115_2021',4,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA OITAVA O RESPONSÁVEL se compromete, no âmbito do CONTRATO objeto do presente Termo, a apresentar às EMPRESAS DO SISTEMA BNDES declaração individual de adesão e aceitação das Cláusulas do TERMO DE CONFIDENCIALIDADE para Profissionais, de cada integrante ou participante da Equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 115/2021. De Acordo, Rio de Janeiro, ___ de __________ de ___. Representante Legal do Contratado: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 41').
annex_document_status('contrato_ocs_115_2021',5,'template_only').
annex_source_unit('doc_ocs_115_2021',5,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CONTRATO OCS Nº 115/2021 - BNDES ANEXO V - TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS _____, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE, a não divulgar sem autorização quaisquer informações de propriedade do BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial - FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes Cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES (Contrato OCS nº 115/2021 - SRM 4400004655, celebrado em ___/___/___), estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por sociedade que preste serviço às EMPRESAS DO SISTEMA BNDES; II. documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. metodologias e ferramentas de desenvolvimento de produtos e serviços, desenvolvidas pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; e 42').
annex_source_unit('doc_ocs_115_2021',5,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 V. documentos e informações utilizados na execução dos serviços do Contrato OCS nº 115/2021. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 115/2021, a tratá-la diferentemente. Em hipótese alguma, a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 115/2021, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O descumprimento de quaisquer das cláusulas do presente Termo acarretará a responsabilidade civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. 43').
annex_source_unit('doc_ocs_115_2021',5,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJ1/JULIC/GLIC3 CLÁUSULA SÉTIMA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 115/2021, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 44').
document_unit_parent('c115_2021_norm_0001','c115_2021_main_00004').
contract_provenance('c115_2021_norm_0001','doc_ocs_115_2021',paragraphs([4])).
contract_provenance_page('c115_2021_norm_0001','doc_ocs_115_2021',pages([1])).
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico para a solução de comutadores SAN (storage) do BNDES, compreendendo as atividades de atualização de software e manutenção de hardware, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 27/2021 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c115_2021_norm_0001','contrato_ocs_115_2021').
contract_legal_relation('c115_2021_norm_0001','duty_to_act','c115_2021_provider','perform_contracted_service','none','general').
contract_action_target('c115_2021_norm_0001','perform_contracted_service','san_switch_technical_support_and_updates').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c115_2021_lm_0001','duty_to_act').
instance_of('c115_2021_lm_0001','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0001','c115_2021_norm_0001').
legal_moment_bearer('c115_2021_lm_0001','c115_2021_provider').
legal_moment_action('c115_2021_lm_0001','perform_contracted_service').
legal_moment_condition('c115_2021_lm_0001','none').
legal_moment_part_of_agreement('c115_2021_lm_0001','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0001','duty_to_act','c115_2021_provider','perform_contracted_service').
document_unit_parent('c115_2021_norm_0002','c115_2021_main_00148').
contract_provenance('c115_2021_norm_0002','doc_ocs_115_2021',paragraphs([148])).
contract_provenance_page('c115_2021_norm_0002','doc_ocs_115_2021',pages([16])).
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Renato Soffiatti, que atualmente exerce a função de coordenador de serviços da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c115_2021_norm_0002','contrato_ocs_115_2021').
contract_legal_relation('c115_2021_norm_0002','right_to_action','c115_2021_customer','audit_contract_execution','none','general').
contract_action_target('c115_2021_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c115_2021_lm_0002','right_to_action').
instance_of('c115_2021_lm_0002','sc_entitlement').
legal_moment_source('c115_2021_lm_0002','c115_2021_norm_0002').
legal_moment_bearer('c115_2021_lm_0002','c115_2021_customer').
legal_moment_action('c115_2021_lm_0002','audit_contract_execution').
legal_moment_condition('c115_2021_lm_0002','none').
legal_moment_part_of_agreement('c115_2021_lm_0002','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0002','right_to_action','c115_2021_customer','audit_contract_execution').
document_unit_parent('c115_2021_norm_0003','c115_2021_main_00125').
contract_provenance('c115_2021_norm_0003','doc_ocs_115_2021',paragraphs([125])).
contract_provenance_page('c115_2021_norm_0003','doc_ocs_115_2021',pages([13])).
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal constante do Edital (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c115_2021_norm_0003','contrato_ocs_115_2021').
contract_legal_relation('c115_2021_norm_0003','duty_to_act','c115_2021_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c115_2021_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c115_2021_lm_0003','duty_to_act').
instance_of('c115_2021_lm_0003','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0003','c115_2021_norm_0003').
legal_moment_bearer('c115_2021_lm_0003','c115_2021_provider').
legal_moment_action('c115_2021_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c115_2021_lm_0003','none').
legal_moment_part_of_agreement('c115_2021_lm_0003','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0003','duty_to_act','c115_2021_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c115_2021_norm_0004','c115_2021_main_00093').
contract_provenance('c115_2021_norm_0004','doc_ocs_115_2021',paragraphs([93])).
contract_provenance_page('c115_2021_norm_0004','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c115_2021_norm_0004','contrato_ocs_115_2021').
contract_legal_relation('c115_2021_norm_0004','duty_to_act','c115_2021_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c115_2021_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c115_2021_lm_0004','duty_to_act').
instance_of('c115_2021_lm_0004','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0004','c115_2021_norm_0004').
legal_moment_bearer('c115_2021_lm_0004','c115_2021_provider').
legal_moment_action('c115_2021_lm_0004','return_customer_resources').
legal_moment_condition('c115_2021_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c115_2021_lm_0004','contrato_ocs_115_2021').
document_unit_parent('c115_2021_norm_0005','c115_2021_main_00093').
contract_provenance('c115_2021_norm_0005','doc_ocs_115_2021',paragraphs([93])).
contract_provenance_page('c115_2021_norm_0005','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c115_2021_norm_0005','contrato_ocs_115_2021').
contract_legal_relation('c115_2021_norm_0005','duty_to_act','c115_2021_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c115_2021_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c115_2021_lm_0005','duty_to_act').
instance_of('c115_2021_lm_0005','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0005','c115_2021_norm_0005').
legal_moment_bearer('c115_2021_lm_0005','c115_2021_provider').
legal_moment_action('c115_2021_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c115_2021_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c115_2021_lm_0005','contrato_ocs_115_2021').
document_unit_parent('c115_2021_norm_0006','c115_2021_main_00093').
contract_provenance('c115_2021_norm_0006','doc_ocs_115_2021',paragraphs([93])).
contract_provenance_page('c115_2021_norm_0006','doc_ocs_115_2021',pages([10])).
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c115_2021_norm_0006','contrato_ocs_115_2021').
contract_legal_relation('c115_2021_norm_0006','duty_to_act','c115_2021_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c115_2021_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c115_2021_lm_0006','duty_to_act').
instance_of('c115_2021_lm_0006','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0006','c115_2021_norm_0006').
legal_moment_bearer('c115_2021_lm_0006','c115_2021_provider').
legal_moment_action('c115_2021_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c115_2021_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c115_2021_lm_0006','contrato_ocs_115_2021').
document_unit_parent('c115_2021_norm_0007','c115_2021_et_00027').
et_provenance('c115_2021_norm_0007','et_ocs_115_2021',paragraphs([27])).
et_provenance_page('c115_2021_norm_0007','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_norm_0007','general').
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0007','ET 6.2','6.2 O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 7.').
clause_of('c115_2021_norm_0007','contrato_ocs_115_2021').
et_legal_relation('c115_2021_norm_0007','duty_to_act','c115_2021_provider','provide_technical_support','none','general').
et_action_target('c115_2021_norm_0007','provide_technical_support','customer_it_equipment').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c115_2021_lm_0007','duty_to_act').
instance_of('c115_2021_lm_0007','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0007','c115_2021_norm_0007').
legal_moment_bearer('c115_2021_lm_0007','c115_2021_provider').
legal_moment_action('c115_2021_lm_0007','provide_technical_support').
legal_moment_condition('c115_2021_lm_0007','none').
legal_moment_part_of_agreement('c115_2021_lm_0007','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0007','duty_to_act','c115_2021_provider','provide_technical_support').
document_unit_parent('c115_2021_norm_0008','c115_2021_et_00027').
et_provenance('c115_2021_norm_0008','et_ocs_115_2021',paragraphs([27])).
et_provenance_page('c115_2021_norm_0008','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_norm_0008','general').
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0008','ET 6.2','6.2 O serviço de suporte técnico abrangerá todos os softwares, hardwares e demais componentes acessórios e deverá ser prestado nas instalações do BNDES, especificadas no item 2, com prazos e tempo de resolução de acordo com as tabelas do item 7.').
clause_of('c115_2021_norm_0008','contrato_ocs_115_2021').
et_legal_relation('c115_2021_norm_0008','duty_to_act','c115_2021_provider','perform_on_site_service','none','general').
et_action_target('c115_2021_norm_0008','perform_on_site_service','customer_facilities').
action_type('perform_on_site_service').
action_label('perform_on_site_service','perform on site service').
instance_of('c115_2021_lm_0008','duty_to_act').
instance_of('c115_2021_lm_0008','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0008','c115_2021_norm_0008').
legal_moment_bearer('c115_2021_lm_0008','c115_2021_provider').
legal_moment_action('c115_2021_lm_0008','perform_on_site_service').
legal_moment_condition('c115_2021_lm_0008','none').
legal_moment_part_of_agreement('c115_2021_lm_0008','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0008','duty_to_act','c115_2021_provider','perform_on_site_service').
document_unit_parent('c115_2021_norm_0009','c115_2021_et_00028').
et_provenance('c115_2021_norm_0009','et_ocs_115_2021',paragraphs([28])).
et_provenance_page('c115_2021_norm_0009','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_norm_0009','general').
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0009','ET 6.2.1','6.2.1 Excepcionalmente, a critério do BNDES, poderá ser permitido o atendimento remoto.').
clause_of('c115_2021_norm_0009','contrato_ocs_115_2021').
et_legal_relation('c115_2021_norm_0009','permission_to_act','c115_2021_provider','provide_remote_support','subject_to_customer_approval','general').
et_action_target('c115_2021_norm_0009','provide_remote_support','customer_san_switches').
action_type('provide_remote_support').
action_label('provide_remote_support','provide remote support').
instance_of('c115_2021_lm_0009','permission_to_act').
instance_of('c115_2021_lm_0009','hsp_entitlement').
legal_moment_source('c115_2021_lm_0009','c115_2021_norm_0009').
legal_moment_bearer('c115_2021_lm_0009','c115_2021_provider').
legal_moment_action('c115_2021_lm_0009','provide_remote_support').
legal_moment_condition('c115_2021_lm_0009','subject_to_customer_approval').
legal_moment_part_of_agreement('c115_2021_lm_0009','contrato_ocs_115_2021').
document_unit_parent('c115_2021_norm_0010','c115_2021_et_00033').
et_provenance('c115_2021_norm_0010','et_ocs_115_2021',paragraphs([33])).
et_provenance_page('c115_2021_norm_0010','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_norm_0010','general').
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0010','ET 6.6.1','6.6.1 Manutenção preventiva e corretiva dos componentes da solução;').
clause_of('c115_2021_norm_0010','contrato_ocs_115_2021').
et_legal_relation('c115_2021_norm_0010','duty_to_act','c115_2021_provider','maintain_san_switch_components','none','general').
et_action_target('c115_2021_norm_0010','maintain_san_switch_components','customer_san_switches').
action_type('maintain_san_switch_components').
action_label('maintain_san_switch_components','maintain san switch components').
instance_of('c115_2021_lm_0010','duty_to_act').
instance_of('c115_2021_lm_0010','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0010','c115_2021_norm_0010').
legal_moment_bearer('c115_2021_lm_0010','c115_2021_provider').
legal_moment_action('c115_2021_lm_0010','maintain_san_switch_components').
legal_moment_condition('c115_2021_lm_0010','none').
legal_moment_part_of_agreement('c115_2021_lm_0010','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0010','duty_to_act','c115_2021_provider','maintain_san_switch_components').
document_unit_parent('c115_2021_norm_0011','c115_2021_et_00034').
et_provenance('c115_2021_norm_0011','et_ocs_115_2021',paragraphs([34])).
et_provenance_page('c115_2021_norm_0011','et_ocs_115_2021',pages([24])).
et_clause_scope('c115_2021_norm_0011','general').
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0011','ET 6.6.2','6.6.2 Atendimento, nas dependências do BNDES, para a resolução de problemas de operação, configuração de funcionalidades dos componentes da solução, reconfiguração da solução e otimização de configurações, etc.;').
clause_of('c115_2021_norm_0011','contrato_ocs_115_2021').
et_legal_relation('c115_2021_norm_0011','duty_to_act','c115_2021_provider','resolve_operational_problems_and_reconfigure_san_switches','none','general').
et_action_target('c115_2021_norm_0011','resolve_operational_problems_and_reconfigure_san_switches','customer_san_switches').
action_type('resolve_operational_problems_and_reconfigure_san_switches').
action_label('resolve_operational_problems_and_reconfigure_san_switches','resolve operational problems and reconfigure san switches').
instance_of('c115_2021_lm_0011','duty_to_act').
instance_of('c115_2021_lm_0011','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0011','c115_2021_norm_0011').
legal_moment_bearer('c115_2021_lm_0011','c115_2021_provider').
legal_moment_action('c115_2021_lm_0011','resolve_operational_problems_and_reconfigure_san_switches').
legal_moment_condition('c115_2021_lm_0011','none').
legal_moment_part_of_agreement('c115_2021_lm_0011','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0011','duty_to_act','c115_2021_provider','resolve_operational_problems_and_reconfigure_san_switches').
document_unit_parent('c115_2021_norm_0012','c115_2021_et_00035').
document_unit_parent('c115_2021_norm_0012','c115_2021_et_00036').
et_provenance('c115_2021_norm_0012','et_ocs_115_2021',paragraphs([35,36])).
et_provenance_page('c115_2021_norm_0012','et_ocs_115_2021',pages([24,25])).
et_clause_scope('c115_2021_norm_0012','general').
contract_clause('contrato_ocs_115_2021','c115_2021_norm_0012','ET 6.6.3','6.6.3 Instalação ou atualização de todas as novas versões ou releases dos componentes da solução, incluindo seus softwares e firmwares, disponibilizados para a solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos componentes da solução, nas instalações do BNDES.').
clause_of('c115_2021_norm_0012','contrato_ocs_115_2021').
et_legal_relation('c115_2021_norm_0012','duty_to_act','c115_2021_provider','provide_software_updates_and_support','none','general').
et_action_target('c115_2021_norm_0012','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c115_2021_lm_0012','duty_to_act').
instance_of('c115_2021_lm_0012','hsp_burden_or_lack').
legal_moment_source('c115_2021_lm_0012','c115_2021_norm_0012').
legal_moment_bearer('c115_2021_lm_0012','c115_2021_provider').
legal_moment_action('c115_2021_lm_0012','provide_software_updates_and_support').
legal_moment_condition('c115_2021_lm_0012','none').
legal_moment_part_of_agreement('c115_2021_lm_0012','contrato_ocs_115_2021').
legal_relation_instance('c115_2021_norm_0012','duty_to_act','c115_2021_provider','provide_software_updates_and_support').
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_115_2021_001','doc_ocs_115_2021',37,304).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_115_2021_002','doc_ocs_115_2021',37,308).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_115_2021_003','doc_ocs_115_2021',37,309).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_115_2021_004','doc_ocs_115_2021',37,310).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_115_2021_005','doc_ocs_115_2021',37,311).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_006','Risco da Atividade Empresarial','Variação da taxa de câmbio','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_115_2021_006','doc_ocs_115_2021',37,315).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_007','Risco da Atividade Empresarial','Elevação dos custos operacionais para o desenvolvimento da atividade empresarial em geral e para a execução do objeto em particular, tais como aumento de preço de insumos, prestadores de serviço e mão de obra.','Aumento do custo do produto e/ou do serviço.','Reajuste anual de preço.','BNDES').
contract_risk_allocation_source('risk_115_2021_007','doc_ocs_115_2021',37,316).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_008','Risco da Atividade Empresarial','Elevação dos custos operacionais definidos na linha anterior, quando superior ao índice de reajuste previsto na Cláusula de Equilíbrio Econômico- Financeiro do Contrato.','Aumento do custo do produto e/ou do serviço.','Planejamento empresarial.','Contratado').
contract_risk_allocation_source('risk_115_2021_008','doc_ocs_115_2021',37,317).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_009','Riscos Trabalhista e Previdenciário','Responsabilização do BNDES por verbas trabalhistas e previdenciárias dos profissionais da Contratada alocados na execução do objeto contratual.','Geração de custos trabalhistas e/ou previdenciários para o BNDES, além de eventuais honorários advocatícios, multas e verbas sucumbenciais.','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_115_2021_009','doc_ocs_115_2021',38,301).
contract_risk_allocation('contrato_ocs_115_2021','risk_115_2021_010','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_115_2021_010','doc_ocs_115_2021',38,305).
