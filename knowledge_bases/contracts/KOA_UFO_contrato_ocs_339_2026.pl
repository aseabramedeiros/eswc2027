% FKM – Contrato OCS 339/2026 – Semantic Onboarding + Ontological Unpacking
% Fonte contratual única: Contrato_OCS_339_2026.pdf; SHA-256 3ac1c01f2dab00edf7cbee24a2fbe23e9878978191dec63346b0467e58cce12a
% TBox congelada: KOA_Service_Contract_TBox.pl; SHA-256 e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21
% ABox independente; fontes, unidades e posições jurídicas do próprio documento.
% Escopo: z_os_2_5_support_extension. Texto nativo e, quando indicado, OCR.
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
onboarding_source('doc_ocs_339_2026','Contrato_OCS_339_2026.pdf','3ac1c01f2dab00edf7cbee24a2fbe23e9878978191dec63346b0467e58cce12a',51).
fkm_document_for_contract('doc_ocs_339_2026','contrato_ocs_339_2026').
source_page('doc_ocs_339_2026',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 339/2026 CONTRATO SAP Nº 4400007192 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede na Rodovia Jornalista Francisco Aguirre Proença, SP 101 – Km 9 – Chácara Assay, Hortolândia/SP – CEP: 13.186-525, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento da Inexigibilidade de Licitação nº 061/2026 - BNDES, autorizado em 21/08/2026, por intermédio da IP ATI/DESET nº 29/2026 de 17/08/2026, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de extensão de suporte para z/OS 2.5, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura ou de 01/10/2026, o que ocorrer por último, podendo ser prorrogado uma vez por igual período. 1').
source_page('doc_ocs_339_2026',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor global de até R$ 1.894.301,72 (um milhão, oitocentos e noventa e quatro mil, trezentos e um reais e setenta e dois centavos), que serão pagos em 12 (doze) parcelas mensais de R$ 157.858,48 (cento e cinquenta e sete mil, oitocentos e cinquenta e oito reais e quarenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de descumprimento parcial do objeto, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. 2').
source_page('doc_ocs_339_2026',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em 12 (doze) parcelas mensais, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar a sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Para fins de esclarecimento, a rejeição do documento de cobrança ou o desconto de penalidades tributárias não exime o BNDES da obrigação de pagamento da contraprestação devida ao CONTRATADO pelos serviços efetivamente prestados e aceitos pelo BNDES. Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato. Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato; II. número do pedido SAP, a ser informado pelo Gestor do Contrato; III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; IV. descrição detalhada do objeto executado e dos respectivos valores; 3').
source_page('doc_ocs_339_2026',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. período de referência da execução do objeto; VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de contratação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; IX. CNPJ do tomador do serviço: 33.657.248/0001-89; X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sexto O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de contratação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Sétimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso; II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; 4').
source_page('doc_ocs_339_2026',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Oitavo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Nono Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Primeiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará notificação por escrito ao CONTRATADO, descrevendo o inadimplemento identificado e concedendo prazo razoável para que o CONTRATADO sane a irregularidade ou apresente defesa. Não sanado o inadimplemento no prazo concedido, o BNDES poderá solicitar, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias úteis, contados da data da solicitação de devolução, sob pena de pagamento de multa de 0,5% (meio por cento) sobre os valores antecipados, por dia de atraso, até o limite de 10% (dez por cento) do valor global do contrato. Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO após o período de 12 (doze) meses, contados do dia 21/05/2026, data de apresentação da proposta (Anexo II deste Contrato), adotando-se para tanto a 5').
source_page('doc_ocs_339_2026',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 aplicação do Índice Custo da Tecnologia da Informação - ICTI, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do 6').
source_page('doc_ocs_339_2026',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 94.715,09 (noventa e quatro mil setecentos e quinze reais e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. 7').
source_page('doc_ocs_339_2026',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado de 10 dias úteis. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; 8').
source_page('doc_ocs_339_2026',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos diretamente causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato, limitado sempre ao valor do contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; 9').
source_page('doc_ocs_339_2026',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusiv honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. 10').
source_page('doc_ocs_339_2026',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. 11').
source_page('doc_ocs_339_2026',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO e ao BNDES (cada um, "Parte Receptora", e a outra, "Parte Divulgadora") cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 5 (cinco) anos contados da data de divulgação de cada Informação Sigilosa à Parte Receptora: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas; III. sempre que tiver acesso às Informações Sigilosas: a) manter sigilo das Informações Sigilosas, dispensando-lhes o mesmo grau de cuidado que aplica às suas próprias Informações Sigilosas, mas em nenhum caso inferior a um grau razoável de cuidado, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às Informações Sigilosas aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das Informações Sigilosas e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente à Parte Divulgadora qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações da Parte Divulgadora para remediar a violação. A Parte Receptora será responsável exclusivamente pelos danos diretos comprovados decorrentes do uso ou apropriação indevida das Informações Sigilosas; IV. entregar à Parte Divulgadora, ao término da vigência deste Contrato, todo e qualquer material de propriedade da Parte Divulgadora, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido 12').
source_page('doc_ocs_339_2026',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer Informação sigilosa a que teve acesso no âmbito deste Contrato; V. a parte Receptora deve apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão Informações Sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas 13').
source_page('doc_ocs_339_2026',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.No que for aplicável, os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. 14').
source_page('doc_ocs_339_2026',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. 15').
source_page('doc_ocs_339_2026',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, o empregado Daniel da Cunha Schmidt; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. 16').
source_page('doc_ocs_339_2026',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do 17').
source_page('doc_ocs_339_2026',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, sem motivo justificado, e desde que o CONTRATADO tenha sido previamente notificado e não tenha sanado a falha no prazo concedido, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada a 10% (dez por cento) do valor global do contrato. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 18').
source_page('doc_ocs_339_2026',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. Parágrafo Nono As penalidades previstas neste Contrato somente poderão ser aplicadas mediante comprovação do dolo ou da culpa da CONTRATADA pela inexecução contratual, mediante processo administrativo em que sejam assegurados o contraditório e a ampla defesa, nos termos do art. 83 da Lei nº 13.303/2016. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de 19').
source_page('doc_ocs_339_2026',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais, hipótese em que ficará o BNDES obrigado a ressarcir os custos já dispendidos e comprovados pelo CONTRATADO a título de desmobilização; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação e não tenha providenciado sua atualização em prazo razoável após notificação por escrito por parte do BNDES; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal, e enquanto perdurarem seus efeitos, desde que a declaração alcance e impeça a contratação com o BNDES; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. 20').
source_page('doc_ocs_339_2026',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA Testemunhas: _________________________________ _________________________________ 21').
source_page('doc_ocs_339_2026',22,'Inidade Gestora: ATI ANEXO | — ESPECIFICAGOES TECNICAS 1. OBJETO 1.1. Contratagao do servico de extensdo de suporte para o software z/OS V2.5 e seus componentes, instalados nos Mainframes do BNDES. 2. DESCRICAO DO OBJETO 2.1. SERVICOS DE EXTENSAO DE SUPORTE AO Z/OS 2.5 2.1.1. O servigo de suporte tera como base a capacidade de processamento do Mainframe principal, que é de 142 MSU, e do Mainframe do Data Center alternativo, que opera no modo de Capacity Backup (CBU). 2.1.2. O servico de extensdo de suporte contempla: 2.1.2.1. Suporte ao uso: Assisténcia remota para perguntas de instrugGes, uso, configurac¢do e documentag¢ao do produto; 2.1.2.2. Suporte a defeitos: Assisténcia remota para defeitos novos e conhecidos. 2.1.3. Vigéncia O prazo de vigéncia do contrato sera de 12 meses, a contar da data de sua assinatura ou de 01/10/2026, o que ocorrer por ultimo, podendo ser prorrogado uma vez por igual periodo. 3. CONDICOES DE PAGAMENTO 3.1. Opagamento referente ao servigo de extensdo de suporte sera realizado a partir do inicio de prestagdo do servigo, que ocorrera com o inicio da vigéncia contratual e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato. 3.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcdo dos valores, sera facultado a Pagina 22 Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO Matr. 10887-0 Mat 118168').
source_page('doc_ocs_339_2026',23,'Inidade Gestora: ATI CONTRATADA emitir novo documento de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. 3.3. Os pagamentos a serem efetuados em favor da CONTRATADA estardo sujeitos, no que couber, as retencGes de tributos, nos termos da legislagdo tributaria e com base nas informag6es prestadas pela CONTRATADA. 3.4. Além de outras hipdteses previstas em lei ou no contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizacdes apuradas em processo administrativo, bem como qualquer obrigagdo que decorra do descumprimento da legislagdo pela CONTRATADA. 3.5. As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES. 3.6. Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipotese, 0 prazo para pagamento iniciar-se-a apos a regularizacdo da situac¢do ou reapresentagao do documento fiscal, ndo acarretando qualquer 6nus para o BNDES. Pagina 23 Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO Matr. 10887-0 Matr. 1816-8').
source_page('doc_ocs_339_2026',24,'Unidade Gestora: AT/DESET 4. ACORDO DE NIVEL DE SERVICO 4.1. Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir: Severidade e Descri¢ao Critica Falha critica (ou risco iminente) que comprometa o funcionamento do software incorrendo em: e Indisponibilidade (total ou parcial) do servigo ou ambiente. e Desempenho excepcionalmente abaixo do usual que impossibilite o uso razoavel do software. e Falha que ocasione perda de dados e seja necessaria a recuperacado via copia de seguranga. e Software ou componente indisponivel ou com _ funcionamento comprometido. Alta Falha grave que comprometa o funcionamento do software ou componente incorrendo em: e Impacto moderado no ambiente. e Desempenho abaixo do esperado. Média Problemas com solugao de contorno disponivel e que pouco impactam o uso ou o desempenho do ambiente, por exemplo: e Problemas que criam algumas restrigdes a operagdo do sistema. Baixa Demais assuntos sem impactos ao uso e operacdo do software, incluindo servicos de configura¢do, resolugdo de duvidas e informac¢ées adicionais. Pagina 24 Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO Matr. 10887-0 Mat 118168').
source_page('doc_ocs_339_2026',25,'Inidade Gestora: ATI 4.2. A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade Regime | atendimento Resolucado Anual re Ce fess [95 [ators (to feo [os [thos 4.3. Os Niveis Minimos de Servico serdo apurados pelo BNDES durante a prestagdo do contrato e devem observar que: 4.3.1. Os prazos de atendimento e resolucdo sao contados a partir da abertura do chamado técnico pelo BNDES. 4.3.2. Os prazos em regime 24x7 sao contabilizados de forma continua, independente do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (hordario de Brasilia). 4.3.3. Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES - ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 5.1. 4.3.4. O objetivo dos Niveis Minimos de Servigo e SLA a serem atingidos pela CONTRATADA no periodo de cobertura mensal é o de atender 90% (noventa) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagées sobre o andamento dos chamados através da central de atendimento IBM. 5. AJUSTES DE PAGAMENTOS 5.1. Os ajustes de pagamentos sao devidos na hipdtese de a CONTRATADA deixar de garantir o Acordo de Nivel de Servico previsto na segdo 4 acima. 5.2. Na hipdtese de a CONTRATADA deixar de garantir 0 acordo nivel de servico previsto na sec¢do 4, ficara sujeita a aplicagdo de desconto na fatura mensal Pagina 25, Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO Matr. 10887-0 Mat 118168').
source_page('doc_ocs_339_2026',26,'Inidade Gestora: ATI referente ao servigo em que houve descumprimento, conforme os percentuais definidos a seguir: Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias 3% por hora excedente 10% por ocorréncia excedente 2% por hora excedente 10% por ocorréncia excedente 3% por dia util excedente 10% por ocorréncia excedente 5.2.1. Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima. 5.2.2. Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serao aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes. 5.2.3. Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a CONTRATADA poderd incorrer nas demais penalidades previstas no contrato. 6. PENALIDADES 6.1. Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo justificado, e desde que a CONTRATADA tenha sido previamente notificada e ndo tenha sanado a falha no prazo concedido, a CONTRATADA ficara sujeita as seguintes penalidades: 6.1.1. Adverténcia; 6.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do contrato; e 6.1.3. Suspensdo temporaria de participacado em licitacdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razado da natureza e gravidade da infragao cometida. Pagina 26 Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO Matr. 10887-0 Mat 118168').
source_page('doc_ocs_339_2026',27,'Inidade Gestora: ATI 6.2. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei. 6.3. Em qualquer hipdtese de aplicagdo de sangdes sera assegurado a CONTRATADA ocontraditorio e a ampla defesa. 6.4. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato. 6.5. A aplicagdo das sangdes previstas ndo impede a extingdo do contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento. 7. REAJUSTE 7.1. A CONTRATADA podera requerer reajuste de precos, na forma prevista na legislagdo, apds periodo de 12 (doze) meses, contados da data de apresentacado da proposta comercial, adotando-se para tanto a aplicacdo do indice Custo da Tecnologia da Informagao - ICTI, sobre o valor global do contrato. 8. DOCUMENTAGAO PARA ACEITAGAO DA PROPOSTA DE PRECO 8.1. A CONTRATADA deve apresentar Planilha de Precos, conforme modelo apresentado a seguir: Valor Valor Total Mensal Servico de extensdo de suporte ao z/OS (AO) 12 meses (A=12xA0) 2.5 e componentes 8.2. Nos precos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a prestacdo dos servigos. 8.3. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expressdes técnicas de uso corrente, com clareza, sem emendas, rasuras ou Pagina 27 Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO Matr. 10857-0 Matr. 1816-8').
source_page('doc_ocs_339_2026',28,'Inidade Gestora: ATI entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condigao que induza o julgamento a ter mais de um resultado, com todos os precos expressos em Reais (RS). 9. GARANTIA CONTRATUAL 9.1. |. ACONTRATADA deverd prestar garantia contratual, no prazo de até 10 dias Uteis apos a convocacao pelo Gestor do contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 12 da Lei n& 13.303/2016. 10. OBRIGAGOES ESPECIAIS DA CONTRATADA 10.1. Constituem obrigacgdes especiais da CONTRATADA: 10.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, ndo podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugdo do servigo. 10.1.2. Indicar um profissional para a fungdo de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES. 10.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, ndo tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratacgdo, sendo vedada a divulgacdo das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicac¢ao publicos e/ou privados. 10.1.4. Apresentar, antes do inicio da prestacdéo dos servicos, Termo de Confidencialidade assinado por seus representantes legais. 10.1.5. Apresentar, antes do inicio da prestagéo dos servicos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade assinado pelos profissionais. Pagina 28 Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO Matr. 10887-0 Mat 118168').
source_page('doc_ocs_339_2026',29,'Inidade Gestora: ATI 10.1.6. Adotar medidas de seguranc¢a adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no item 10.1.4. 10.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES. 10.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagdéo no cumprimento do objeto contratado. 10.1.9. Responder pelos danos diretos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execuc¢ao do objeto contratado, limitada essa responsabilidade ao valor global do contrato. A fiscalizagéo ou 0 acompanhamento do BNDES néo excluira ou reduzira essa responsabilidade da CONTRATADA. Pagina 29 Elaborado por: Revisado por: ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO Matr. 10887-0 Matr. 1816-8').
source_page('doc_ocs_339_2026',30,'Technology Lifecycle Services Be eeeS (TLS) IBM SSS =7 =e : IBM BRASIL — Industria, Anexo Planejamento Maquinas e Servicos Ltda. Este Planejamento contém uma lista das Maquinas e/ou Servigos Elegiveis nos Locais Especificados identificados neste documento para os quais a IBM ira fornecer os Servicos identificados ao Cliente conforme descrito nos documentos referenciados e em quaisquer Declarag6es de Trabalho, Descrig6es de Servigo e Autorizagées de Mudanga referenciadas- Nome e Enderego do Cliente: Endereco da IBM: BANCO NACIONAL DE DESENVOLVIME NTO IBM BRASIL — Industria, Maquinas e Servigos Ltda. ECONOMICO E SOCIAL Av. Republica do Chile, 330 AV REPUBLICA DO CHILE 100 11 andar, Bloco 2, Sala 1101, parte, 20031-917 RIO DE JANEIRO Bairro Centro 20031-170 Rio de Janeiro - RJ Numero de cliente: 052700 Numero do Planejamento: 00558869 Data de Emissao: 21/05/2026 Data de inicio do contrato: 01/10/2026 Confirmagao do prazo inicial: 12 meses Data de encerramento do 30/09/2027 Renovagao Automatica: Nao contrato: Numero do Contrato: AG-00380467 Numero do Anexo TSA: TSA-00380468, Esta oferta é valida até: 17/09/2026 A IBM deve receber o aceite do Cliente deste Planejamento por assinatura eletrénica, ordem de compra ou outros meios até a data de validade da oferta ou o Cliente podera solicitar um novo Planejamento posteriormente. Encargos totais de servico de 01/10/2026 a 30/09/2027 BRL 1,894,301.72 Faturado mensalmente Faturamento em atraso Se a data de inicio do contrato for anterior a data de sua assinatura, a primeira fatura podera refletir um periodo de faturamento ajustado. Caso a data de assinatura do contrato seja posterior a data de inicio indicada acima, os efeitos do contrato retroagem a data de inicio do contrato, para todos os efeitos. Os encargos sao baseados no inventario atual e nos servicos identificados neste Planejamento. Os encargos reais podem variar com quaisquer adigées, exclus6es ou mudangas no inventario ou nos servicos. Para uma Maquina sujeita a encargos adicionais de uso, além da Taxa de Servigo aqui identificada, o Cliente sera cobrado separadamente pelo uso de acordo com as taxas aplicaveis e o ciclo de faturamento. O objetivo de SLA a ser atingido pela IBM no periodo de cobertura 6 o de atender 90% (noventa por cento) dos cases dentro do(s) prazo(s) mencionado(s) no Nivel de Servigo. O Cliente podera obter informagées sobre o andamento do case (chamado) através da central de atendimento IBM. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 1 of 11').
source_page('doc_ocs_339_2026',31,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Resumo Encargos relativos ao Encargos periodo de 01/10/2026 a 30/09/2027 Encargos com Manutengao 0.00 Encargos com Servicos 1,894,301.72 Encargos Unicos 0.00 Total: 1,894,301.72 — Totais por Numero de Enderego de Instalacao do Cliente — Namero de En) ite 1D ; Encargos relativos ao + a Nome e Enderego de Instalacao Encargo Unico |periodo de 01/10/2026 a de Instalagao | (Localizagao) CONTaEIPH do Cliente 052700 ‘8029787877 BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICO E SOCIAL, 0.00 1,894,301.72 AV REPUBLICA DO CHILE 100, RIO DE JANEIRO 20031-917, RJ Total: 0.00 1,894,301.72 ~ Totais por Numero de Endereco de Faturamento do Cliente — Numero de En- A ‘dereco ; Encargos relativos ao Nome e Enderego de Faturamento Encargo Unico | periodo de 01/10/2026 a de Faturamento fi 30/09/2027 do Cliente 052700 BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICO E SOCIAL, AV 0.00 1,894,301.72 REPUBLICA DO CHILE 100 - 1 SUBSO LO, RIO DE JANEIRO 20031-917, RJ Total: 0.00 1,894,301.72 Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 2 of 11').
source_page('doc_ocs_339_2026',32,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Lista de Maquinas/Servigos Numero de Endereco de Instalacao do Cliente: 052700 Numero de Endereco de Faturamento do Cliente: 052700 Encargos ; ; Descrigdo do Nivel de |QUAN-| Data de Data de | ‘elativos ao Descrigao da Oferta Descrigdo do Produto Servico* Ti- | Iniciodo |Cessa¢aodo|cedigo’| periodo de jervigo DADE] Servigo | Servico® 01/10/2026 a 30/09/2027 Tipo/Modelo/Numero de Série/Site ID (Localizagao): 3932 / A02 / 82C5F38 / 029787877 IBM Service Extension for z/OS v2.5 Defect only sup- Normal business hours 1 01/10/2026 1,295,325.56 208 Software Defect Support port - 129-214 MSU Tipo/Modelo/Numero de Série/Site ID (Localizagao): 3932 / A02 / 82C5F48 / S029787877 IBM Service Extension for z/OS v2.5 Defect only sup- Normal business hours 1 01/10/2026 256,802.69 208 Software Defect Support port - 12-21 MSU IBM Service Extension for Z z/OS v2.5 Usage only sup- Normal business hours 1 01/10/2026 342,173.47 products Software port Consultar a Legenda para obter Detalhes Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 3 of 11').
source_page('doc_ocs_339_2026',33,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Legendas 1 Os ajustes de alteragdes relacionados com as alteragdes ao inventdrio e ao Servigo sero acumulados e faturados no proximo ciclo de faturamento ao cliente (podera ser mais cedo para planos de pagamento anuais ou semi anuais). 2 Codigo: A Campo Serial Indica uma designagao de agrupamento com uma sequéncia de IDs do grupo para corresponder a guia Anexo c Fungao Critica ou Importante da DORA Designada pelo Cliente E Término do servigo/Mudanga no nivel de suporte H Indica uma Maquina em um contrato existente L Suporte Condicionado ° Encargo Unico Pp ETS w Maquina coberta pela Garantia 3 A data de Cessacao de Encargos apresentadas 6 uma data que difere da Data de Fim do Contrato. 4 Descricao do nivel de servigo: ORT Objetivo de resposta no local sD Mesmo dia util SBD Mesmo dia util (excluindo fins de semana e feriados) NBD Dia util seguinte (excluindo feriados) CNT Tempo de Contacto BD Dia Util D Dia PAT Objectivo de Chegada de Pegas 5 Servigos Essenciais de Valor Agregado 6 Adicionado Upgrade de nivel de servico SALVO INDICAGAO EM CONTRARIO, OS NIVEIS DE SERVICO SAO APENAS OBJETIVO. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 4 of 11').
source_page('doc_ocs_339_2026',34,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Condigées Comerciais 1. REAJUSTE DE PRECOS 1.1. Os Pregos dos Servigos serao reajustados a cada 12 (doze) meses a partir da data de inicio do Contrato, com base na variagao dos indices estabelecidos no subitem (a) abaixo, ocorrida a partir de dois meses antes do inicio do contrato até os 12 (doze) meses subsequentes. a) os indices escolhidos sao: indice Geral de Precos de Mercado, da Fundacéo Getulio Vargas (IGP-M/FGV) Indice de Pregos ao Consumidor Amplo do Instituto Brasileiro de Geografia e Estatistica IPCA (IBGE) b) Reajuste: O Indice de Reajuste ("IR") sera calculado pela média ponderada das variacées dos indices escolhidos conforme formula abaixo: IR = {55 % (cinqiienta e cinco por cento) da variagao do IGP-M (FGV) + 45 % (quarenta e cinco por cento) da variagao do IPCA (IBGE)} c) Periodicidade do Reajuste: Caso, durante a vigéncia deste Planejamento, em decorréncia de alteragao na legislagao vigente, venha a ser possivel 0 reajuste dos encargos e taxas em periodicidade inferior a 12 (doze) meses, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, mantidas as demais condigées previstas nesta seco. d) Extingdo dos Indices: Caso um ou ambos indices que integram o indice composto, mencionados na letra "a" acima, sejam extintos, venham a se tornar inaplicaveis em virtude de disposigao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagao, as Partes concordam na utilizagao de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Exemplo: se a data de inicio do Contrato é 1° de janeiro de 2023, o primeiro reajuste ocorre a partir do més de janeiro de 2024, considerando a variagao cumulada dos indices entre os meses de Novembro de 2022 a Outubro de 2023. 2. TRIBUTOS 2.1. Os encargos/pregos dos Servigos e/ou Produtos, objeto deste Contrato, incluem todos os tributos incidentes na data-base, de responsabilidade da IBM, com excegao do IBS (Imposto sobre Bens e Servigos) eda CBS (Contribuigado sobre Bens e Servigos), que serao cobrados por ocasiao do faturamento e destacadosseparadamente na Nota Fiscal, conforme a legislagao aplicavel. 2.2. AIBM eo CLIENTE reconhecem que eventuais alteragdes na legislagao tributaria, inclusive decorrentesda Reforma Tributaria, como mudangas nas aliquotas, bases ou formas de calculo e recolhimento de tributos,quanto a tributagao dos itens que integram o custo dos servigos/produtos, ou quanto a qualquer outro aspectolegal, inclusive resultantes de decisGes judiciais ou criagdo e incidéncia de novos tributos, assim comoalteragées relativas a origem/destino dos Produtos, locais de prestagao dos Servigos, formas decomercializagao ou classificagao tributaria, implicarao a alteragao dos precos contratados, de forma a refletir oaumento ou a diminuigao efetivamente ocorrido, garantindo o equilibrio econédmico-financeiro. 2.3. Nos contratos de servigos nao devera ser deduzido do valor a pagar junto a IBM qualquer retencaoefetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal‘ 16/03 ou norma posterior que altere as regras de retengao que devem ser observadas pelos Municipios naedigao de regras de retengao de ISS. 3. ENCARGOS 3.1. Os pregos indicados neste Planejamento estao sujeitos a alteragdes caso ocorram atos ou fatos que impliquem na variagao de prego dos insumos e componentes, bem como de qualquer outro fator que resulte em aumento de custos na prestagao dos Servigos de Suporte Técnico contratados. Na ocorréncia de tais atos ou fatos, a IBM e o Cliente, de comum acordo determinarao os novos valores aplicaveis. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 5 of 11').
source_page('doc_ocs_339_2026',35,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento 4. ENCARGOS POR DESPESAS ADICIONAIS 4.1. Dependendo do Servico ou circunstancias particulares, poderao ser aplicados encargos adicionais, como por exemplo, despesas locais e de viagem. Tais despesas compreendem: despesas com alimentagao, hospedagem, estacionamento, quilometragem, bem como transporte aéreo e terrestre, as quais serao reembolsadas pelo Cliente, através da emissao de NFF (Nota Fiscal Fatura), pela IBM, quando da cobranga dos valores previstos neste Planejamento ou mediante a emissao de faturamento complementar, desde que a despesa tenha sido previamente solicitada pelo Cliente e/ou, se necessaria em razao dos Servigos, sera comunicado pela IBM e autorizada pelo Cliente. A estes encargos serao adicionados todos os tributos incidentes ou que venham a incidir sobre tais faturamentos, em conformidade com a legislagao vigente. Caso o Cliente necessite de copia dos comprovantes de tais despesas, a IBM os apresentara em até 30 (Trinta) dias da respectiva solicitagao. 5. PAGAMENTO 5.1. O pagamento sera devido contra apresentagao da Nota Fiscal Fatura (NFF) ou Fatura Comercial ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que s6 havera incidéncia de encargos moratérios, caso o referido pagamento nao seja efetivado no prazo previsto nos ENCARGOS MORATORIOS, secao 6. abaixo. 5.2. Todos os pagamentos deverdao ser efetuados nos bancos autorizados ou a pessoa a quem a IBM conferir procuragao especifica. 5.3. A IBM podera caso necessario segmentar o faturamento e emissdo de documentos fiscais, de forma proporcional, com base na participagao do estabelecimento IBM fornecedor dos bens e/ou Servigos, visando atender a legislagao tributaria. 5.4. Dessa forma, poderao participar das atividades de execucao do objeto do presente Planejamento as seguintes filiais da IBM: [mame [eee [ae | . saa72 Travessa Padre Eutiquio, 1379 (parte . 0000232 337 Rua Maria Luiza Santiago, 200, parte 1, Jaguaré ‘ 33.3722 SCN Quadra 04 bloco "B" n? 100 33352002 — " uv =—_ 333722 Av. Marechal Deodoro, 717 - 10° 0-3 5 Andar = Centro a _— we 333722 Avenida Desembargador Moreira, 5 heathen es . “we _ Rod Jornalista Francisco Aguirre Hortolindia 33,372.251/0032-52 Proenca, S/N SP 101 KM 09, Chacara } SP 13186-900 748318470110 Assay Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 6 of 11').
source_page('doc_ocs_339_2026',36,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Rod Jornalista Francisco Aguirre Hortolindia 33.372.251/0062-78 Proenca, S/N SP 101 KM 09, Chacara } SP 13186-900 748000503112 Assay saa702 Avenida Torquato Tapajés, 1290, cane tes bemete ™ _ _ Av. Sul Governador Cid Sampaio Recife 33.372.251/0012-09 2.9993, Galp(oes OCDE, Cl e C2, PE 1160-000 035199458 Imbiribeira ‘Av, Repiblica do Chile, n 330, 11 Rio de Janeiro 33,372.251/0128-39 andar, Bloco 2, Sala 1101, parte, 20031-170 81213534 Bairro Centro [semi [roomie [aenammaonnne | [ase [ome | Salvador 33.372.251/0072-40 ahi aeteatrasarrstiha BA 41295-195 (00124085 Galpin 10, Piraja ‘ 33.372.251/0126-77 R Tutoia, 1157, $ PT 1/4 PT Si8 Santana de 43.399 251/003 Estrada dos Romeiros, 943, KM 5309515 32 Notupariny * “— —_a Avenida 2, n® 50, Quadra G1, Gleba Vinhedo 33.372.251/0033-33 IB, Parte A, Distrito Industrial sp 13280-000 714150015110 Benedito Storani 5372 Rua Presbitero Plinio Alves de Souza, 5 OBS: O quadro de filiais acima pode estar sujeito a alteragées societarias durante a vigéncia contratual. 6. ENCARGOS MORATORIOS 6.1. Os encargos moratorios passarao a incidir a partir de 30 (trinta) dias contados da data de emissao da NFF ou Fatura Comercial, inclusive. 6.2. O nao pagamento de quaisquer valores devidos pelo Cliente no prazo acima mencionado implicara na incidéncia dos seguintes encargos moratdorios, até a data do efetivo pagamento: Corregao Monetaria com base na evolugéo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 7 of 11').
source_page('doc_ocs_339_2026',37,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento més, ambos calculados "pro rata die"; e multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. 6.3. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposigado legal ou, por qualquer outro motivo, seja impossivel a sua utilizagéo, as Partes concordam na utilizacdo do indice de Pregos ao Consumidor da Fundacao Instituto de Pesquisas Econémicas (IPC-FIPE). 6.4. Os encargos moratdorios constaréo no documento de cobranga e deverao ser pagos através desse documento enquanto a fatura permanecer em cobranga bancaria. 7. ENCARGOS POR CANCELAMENTO 7.1, Cancelamento dos servicos para Maquinas/Produtos IBM: 7.1.1. O Cliente nao podera rescindir um Contrato cuja vigéncia seja de 12 (doze) meses, e caso rescinda tera que pagar todos os valores que seriam devidos caso 0 contrato vigorasse por todo 0 prazo originalmente contratado. Caso a vigéncia do Contrato seja superior a 12 (doze) meses, o Cliente podera rescindir sem 6nus os Servigos de Suporte Técnico para uma ou mais Maquinas IBM e/ou Produtos Suportados Elegiveis IBM cobertos por este Planejamento, com aviso prévio e por escrito de 60 dias, caso tenha cumprido 2/3 (dois tergos) do periodo contratado 7.1.2. Ocorrendo a rescisao em um prazo inferior ao mencionado acima, para os casos de Maquinas IBM, o Cliente concorda em pagar um encargo por cancelamento correspondente a 3 (trés) vezes o Prego Mensal de Servigos em vigor, para casos de faturamento mensal.. Tais encargos deverao ser pagos dentro de 30 (trinta) dias corridos da data de emissdo da fatura. Para os casos de faturamento antecipado, os valores pagos antecipadamente pelo Cliente referente ao periodo remanescente serao devolvidos de forma proporcional, descontado-se o encargo por cancelamento proporcional a 3 (trés) meses e excluidos os impostos. O Cliente nado incorrera nestes encargos por cancelamento caso venha, de fato, tirar a(s) Maquina(s) e/ou Produto(s) Suportado(s) Elegivel(is) de uso produtivo dentro da sua Empresa. 7.1.3. A IBM podera rescindir o Servigo de Manutencao para uma ou mais Maquinas e/ou Produtos Suportados Elegiveis com aviso prévio e por escrito de 90 (noventa) dias, desde que a(s) Maquina(s) e/ou Produto(s) Suportado(s) Elegivel(is) tenha(m) estado sob cobertura deste Planejamento por pelo menos 12 (doze) meses. 7.2, Cancelamento dos servicos para Maquinas/Produtos néo-IBM: 7.2.1. O Cliente podera rescindir os Servigos para uma ou mais Maquinas nao fabricadas pela IBM cobertas por este Planejamento, com aviso prévio e por escrito de 90 (noventa) dias. Ocorrendo a rescisdo, em caso de faturamento mensal, 0 Cliente concorda em pagar um encargo por cancelamento correspondente a diferenga entre o valor total relativo aos Servigos, menos os valores efetivamente pagos até a data de rescisao deste Planejamento. Tal encargo devera ser pago dentro de 30 (trinta) dias corridos da data de emissdo da fatura. Em caso de faturamento antecipado nao havera devolugao de valores correspondentes aos meses contratados, relativo a(s) Maquina(s) em questao constante(s) na Relagao de Maquinas do(s) Planejamento (s) aplicavel(is). 7.2.2. A IBM podera rescindir 0 Servigo de Manutengao para uma Maquina nao fabricada pela IBM com aviso prévio e por escrito de 90 (noventa) dias, devido a falta de suporte técnico do fabricante e indisponibilidade de pecas para reparo, atualizagdes de programas e/ou documentagao de suporte. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 8 of 11').
source_page('doc_ocs_339_2026',38,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Protegdo de Processamento de Dados - Se o Cliente tiver negociado termos de processamento de dados com a IBM que se aplicam a esta transacgao, esses termos negociados serao aplicados; caso contrario, o Adendo de Processamento de Dados (DPA) da IBM, disponivel em http://ibm.com/dpa, e o Anexo do DPA, disponivel em www.ibm.com/terms/?id=DPA-Exhibit TSS, aplicam-se ao processamento de dados pessoais realizado pela IBM em nome do Cliente. Eventos pandémicos - As partes reconhecem e concordam que eventos pandémicos estao além do controle razoavel das partes e nao é possivel prever (nem é aconselhavel tentar prever) a sua duracgdo, o seu impacto ou a sua extensao (incluindo medidas e recomendagdes que possam ser colocadas em pratica pelos reguladores). Assim, quando as obrigagdes nao monetarias de uma parte nao forem cumpridas, ou forem afetadas e/ou atrasadas e isso for atribuido a um evento pandémico ou aos seus impactos relacionados, sem prejuizo de qualquer outra disposigado no contrato, as partes agiraéo razoavelmente para discutir as obrigagées afetadas, possiveis solugdes alternativas e questées relacionadas de boa fé e documentarao quaisquer mudangas mutuamente acordadas no contrato. Esta 1) Planejamento, 2) as Declaragdes de Trabalho e/ou Descrigées de Servigo referenciadas abaixo ("SOW"), 3) o Anexo e 4) o Contrato especificado neste documento constituem o contrato completo referente aos Servigos e substituem quaisquer comunicag6es prévias, verbais ou por escrito, entre o Cliente e a IBM. Consequentemente, nenhuma das partes esta confiando em qualquer declaragao que nao esteja especificada no contrato completo, incluindo, sem limitagao, quaisquer declaragées relativas a 1) niveis de servigo, horas ou encargos para fornecer qualquer Servico; 2) as experiéncias de outros clientes; ou 3) resultados ou economias que o Cliente possa alcancar. Ao aceitar este Documento de Transa¢ao, o Cliente concorda que recebeu, leu e concorda em ficar vinculado aos termos que compdem o contrato completo, conforme listado aqui. O Cliente aceita os termos deste Documento de Transagao ao 1) solicitar, pagar ou usar o Servigo referenciado neste documento ou ao 2) assina-lo (ou qualquer outro documento que o incorpore por referéncia) manual ou eletronicamente, quando reconhecido por lei, caso a assinatura seja necessaria para qualquer uma das partes. O Cliente aceita cada um dos Documentos Incorporados listados abaixo como se cada um fosse assinado individualmente. O Cliente concorda ainda que os Documentos Incorporados listados abaixo também se aplicam aos Servigos que o Cliente esta adquirindo que estao no escopo deste Planejamento. As partes concordam que sera aplicada a versao dos Documentos Incorporados indicados abaixo e em vigor na data em que a pagina de assinatura foi criada (conforme especificado no rodapé). O Cliente é responsavel por reter uma copia completa dos termos aplicaveis para cada transagao. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 9 of 11').
source_page('doc_ocs_339_2026',39,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Documentos Incorporados: Se o Cliente tiver um Contrato de Relacionamento com o Cliente (CRA) ou contrato equivalente em vigor entre a IBM e 0 Cliente, ele regera esta transagao. Caso contrario, o CRA para Servigos neste link aplica-se a esta transagdo e é, por este meio, incorporado ao contrato completo, conforme indicado acima: Acordo de Relacionamento com o Cliente para Servicos 2126-6555 Anexo de Servigos Técnicos para Ofertas de Servicos de Suporte de Tecnologia (TSS) para o 2126-9315 Estado e Governos Locais Declaragao de Trabalho (SOW): Declaragao de Trabalho (SOW) - Extensdo de Suporte de Software 2126-9278 As Descrigdes de Servigo acima podem ser localizadas nos links fornecidos acima. Ao visualizar os Documentos de Transacgao mencionados acima, os equivalentes locais dos documentos correspondentes podem ser visualizados selecionando o pais/idioma local do Cliente, se necessario. Caso algum dos documentos referenciados nao esteja acessivel, solicite uma cépia ao contato de vendas do Cliente. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 10 of 11').
source_page('doc_ocs_339_2026',40,'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Aceite por: Aceite por: BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICOE —_IBM BRASIL ~ Industria, Maquinas e Servigos Ltda. (IBM) SOCIAL (Cliente) Por: Por: Assinatura autorizada / Assinatura Testemunha Assinatura autorizada / Assinatura Testemunha Nome: Nome: Data de assinatura: Data de assinatura: Aceite por: Aceite por: BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICOE —_IBM BRASIL ~ Industria, Maquinas e Servigos Ltda. (IBM) SOCIAL (Cliente) Por: Por: Assinatura autorizada / Assinatura Testemunha Assinatura autorizada / Assinatura Testemunha Nome: Nome: Data de assinatura: Data de assinatura: Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 11 of 11').
source_page('doc_ocs_339_2026',41,'Classificação: Ostensivo - Lei nº 13.303/2016 Unidade Gestora: ATI/DESET Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Período sem Diligência da Contratada do objeto contratual cobertura dos Contratada na por culpa da serviços de execução Contratada. suporte e contratual. orientação técnica e aplicação de penalidades. Fatos retardadores ou Período sem Planejamento Contratada impeditivos da cobertura dos empresarial. execução do Contrato serviços de Risco Atinente próprios do risco suporte e Ao Tempo da ordinário da atividade orientação Execução empresarial ou da técnica. execução. Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES serviços de das atividades suporte e necessárias a orientação regular técnica. execução contratual. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do execução do Contrato produto e/ou do que não estejam na serviço. sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Elaborado por: Revisado por: Sergio Oddone Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 10857-0 Matr. 11816-8 Matr. 09510-9').
source_page('doc_ocs_339_2026',42,'Classificação: Ostensivo - Lei nº 13.303/2016 Unidade Gestora: ATI/DESET Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Risco da Atividade Variação cambial Aumento do Instrumentos Contratada Empresarial custo do financeiros produto e/ou de proteção cambial do serviço. (hedge). Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição do reajuste anual. índice de custo do reajuste; produto e/ou Contratada, do serviço. se acima do índice de reajuste. Impossibilidade Problemas na Mapeamento de BNDES instalação de operação do customizações e Risco Técnico atualização e/ou software planejamento na e/ou Operacional correção fornecida implementação de nos termos dos melhorias do serviços de suporte, software em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço Responsabilização do Débito ou Ressarcimento, Contratada BNDES por crédito tributário pela Contratada, recolhimento indevido ou fiscal (não ou retenção de em valor menor ou tributário). pagamento e maior que o compensação Risco Tributário necessário, ou ainda com valores a e Fiscal (não de ausência de esta devidos, da tributário). recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Elaborado por: Revisado por: Sergio Oddone Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 10857-0 Matr. 11816-8 Matr. 09510-9').
source_page('doc_ocs_339_2026',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 339/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido, ressalvadas as hipóteses de divulgação exigida por lei ou por ordem de autoridade competente, caso em que o RESPONSÁVEL, sempre que legalmente admitido, comunicará previamente as EMPRESAS do SISTEMA BNDES Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas que estejam marcadas ou identificadas como sigilosas pelas EMPRESAS DO SISTEMA BNDES ou que, por sua natureza, sejam claramente sigilosas, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES 43').
source_page('doc_ocs_339_2026',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES IV. Valores e informações de natureza operacional, financeira, administrativa, contábil V. Dados pessoais, especialmente de pessoa natural identificada ou identificável VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 339/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 339/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 339/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 44').
source_page('doc_ocs_339_2026',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 339/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão Contrato OCS nº 339/2026 unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 45').
source_page('doc_ocs_339_2026',46,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. Cláusula Oitava As obrigações a que alude este instrumento perdurarão pelo prazo de 5 (cinco) anos contados da divulgação de cada informação, inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 339/2026, e abrangem as informações presentes e futuras. Cláusula Nona O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 339/2026. De Acordo, RESPONSÁVEL 46').
source_page('doc_ocs_339_2026',47,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 339/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido, ressalvadas as hipóteses de divulgação exigida por lei ou por ordem de autoridade competente, caso em que o RESPONSÁVEL, sempre que legalmente admitido, comunicará previamente as EMPRESAS do SISTEMA BNDES Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas que estejam marcadas ou identificadas como sigilosas pelas EMPRESAS DO SISTEMA BNDES ou que, por sua natureza, sejam claramente sigilosas, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, 47').
source_page('doc_ocs_339_2026',48,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES IV. Valores e informações de natureza operacional, financeira, administrativa, contábil V. VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 339/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 339/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 339/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 48').
source_page('doc_ocs_339_2026',49,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 339/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. Cláusula Oitava As obrigações a que alude este instrumento perdurarão pelo prazo de 5 (cinco) anos contados da divulgação de cada informação, inclusive após a cessação da prestação 49').
source_page('doc_ocs_339_2026',50,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de serviços objeto do Contrato OCS nº 339/2026, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 50').
source_page('doc_ocs_339_2026',51,'Lista de Assinaturas Sistema SMD / Trâmite: 228289').
% Página PDF 22: texto transcrito por OCR; conferir no original.
% Página PDF 23: texto transcrito por OCR; conferir no original.
% Página PDF 24: texto transcrito por OCR; conferir no original.
% Página PDF 25: texto transcrito por OCR; conferir no original.
% Página PDF 26: texto transcrito por OCR; conferir no original.
% Página PDF 27: texto transcrito por OCR; conferir no original.
% Página PDF 28: texto transcrito por OCR; conferir no original.
% Página PDF 29: texto transcrito por OCR; conferir no original.
% Página PDF 30: texto transcrito por OCR; conferir no original.
% Página PDF 31: texto transcrito por OCR; conferir no original.
% Página PDF 32: texto transcrito por OCR; conferir no original.
% Página PDF 33: texto transcrito por OCR; conferir no original.
% Página PDF 34: texto transcrito por OCR; conferir no original.
% Página PDF 35: texto transcrito por OCR; conferir no original.
% Página PDF 36: texto transcrito por OCR; conferir no original.
% Página PDF 37: texto transcrito por OCR; conferir no original.
% Página PDF 38: texto transcrito por OCR; conferir no original.
% Página PDF 39: texto transcrito por OCR; conferir no original.
% Página PDF 40: texto transcrito por OCR; conferir no original.
instance_of('contrato_ocs_339_2026','legal_service_agreement').
contract('contrato_ocs_339_2026').
instance_of('c339_2026_provider','agent').
plays_role('c339_2026_provider','hired_service_provider_role','contrato_ocs_339_2026').
instance_of('c339_2026_customer','agent').
plays_role('c339_2026_customer','service_customer_role','contrato_ocs_339_2026').
contract_metadata('contrato_ocs_339_2026','numero_ocs','339/2026').
contract_metadata_source('contrato_ocs_339_2026','numero_ocs','doc_ocs_339_2026',1).
contract_metadata('contrato_ocs_339_2026','numero_sap','4400007192').
contract_metadata_source('contrato_ocs_339_2026','numero_sap','doc_ocs_339_2026',1).
contract_metadata('contrato_ocs_339_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_metadata_source('contrato_ocs_339_2026','contratante','doc_ocs_339_2026',1).
contract_metadata('contrato_ocs_339_2026','contratado','IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
contract_metadata_source('contrato_ocs_339_2026','contratado','doc_ocs_339_2026',1).
contract_metadata('contrato_ocs_339_2026','tipo_contrato','CONTRATO DE PRESTAÇÃO DE SERVIÇOS').
contract_metadata_source('contrato_ocs_339_2026','tipo_contrato','doc_ocs_339_2026',1).
contract_metadata('contrato_ocs_339_2026','escopo','z_os_2_5_support_extension').
contract_metadata_source('contrato_ocs_339_2026','escopo','doc_ocs_339_2026',1).
contract_metadata('contrato_ocs_339_2026','valor_maximo_centavos_brl',189430172).
contract_metadata_source('contrato_ocs_339_2026','valor_maximo_centavos_brl','doc_ocs_339_2026',2).
onboarding_scope('doc_ocs_339_2026',pages(1,21),'contract_body').
onboarding_scope('doc_ocs_339_2026',pages(22,29),'technical_specification').
et_document('et_ocs_339_2026','Contrato_OCS_339_2026.pdf','3ac1c01f2dab00edf7cbee24a2fbe23e9878978191dec63346b0467e58cce12a').
et_document_title('et_ocs_339_2026','Anexo I – Termo de Referência / Especificações Técnicas').
et_document_origin('et_ocs_339_2026','user_supplied_contract_pdf_annex').
et_document_for_contract('et_ocs_339_2026','contrato_ocs_339_2026').
et_document_pdf_pages('et_ocs_339_2026',[22,23,24,25,26,27,28,29]).
contract_source_unit('doc_ocs_339_2026',1,'preamble','CONTRATO OCS Nº 339/2026 CONTRATO SAP Nº 4400007192 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede na Rodovia Jornalista Francisco Aguirre Proença, SP 101 – Km 9 – Chácara Assay, Hortolândia/SP – CEP: 13.186-525, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento da Inexigibilidade de Licitação nº 061/2026 - BNDES, autorizado em 21/08/2026, por intermédio da IP ATI/DESET nº 29/2026 de 17/08/2026, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_339_2026',1,[1]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0001','Preâmbulo','CONTRATO OCS Nº 339/2026 CONTRATO SAP Nº 4400007192 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede na Rodovia Jornalista Francisco Aguirre Proença, SP 101 – Km 9 – Chácara Assay, Hortolândia/SP – CEP: 13.186-525, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento da Inexigibilidade de Licitação nº 061/2026 - BNDES, autorizado em 21/08/2026, por intermédio da IP ATI/DESET nº 29/2026 de 17/08/2026, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº BN00004000, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c339_2026_body_0001','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0001','doc_ocs_339_2026',paragraphs([1])).
contract_provenance_page('c339_2026_body_0001','doc_ocs_339_2026',pages([1])).
contract_source_unit('doc_ocs_339_2026',2,'1.cap','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de extensão de suporte para z/OS 2.5, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_339_2026',2,[1]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0002','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de extensão de suporte para z/OS 2.5, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c339_2026_body_0002','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0002','doc_ocs_339_2026',paragraphs([2])).
contract_provenance_page('c339_2026_body_0002','doc_ocs_339_2026',pages([1])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de extensão de suporte para z/OS 2.5, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c339_2026_norm_0001','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0001','doc_ocs_339_2026',paragraphs([2])).
contract_provenance_page('c339_2026_norm_0001','doc_ocs_339_2026',pages([1])).
document_unit_parent('c339_2026_norm_0001','c339_2026_body_0002').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
contract_legal_relation('c339_2026_norm_0001','duty_to_act','c339_2026_provider','provide_technical_support','none','general').
contract_action_target('c339_2026_norm_0001','provide_technical_support','customer_systems').
instance_of('c339_2026_lm_0001','duty_to_act').
instance_of('c339_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0001','c339_2026_norm_0001').
legal_moment_bearer('c339_2026_lm_0001','c339_2026_provider').
legal_moment_action('c339_2026_lm_0001','provide_technical_support').
legal_moment_condition('c339_2026_lm_0001','none').
legal_moment_part_of_agreement('c339_2026_lm_0001','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0001','duty_to_act','c339_2026_provider','provide_technical_support').
contract_source_unit('doc_ocs_339_2026',3,'2.cap','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura ou de 01/10/2026, o que ocorrer por último, podendo ser prorrogado uma vez por igual período.').
contract_source_location('doc_ocs_339_2026',3,[1]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0003','CLÁUSULA SEGUNDA – VIGÊNCIA','CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 12 (doze) meses, a contar da data de sua assinatura ou de 01/10/2026, o que ocorrer por último, podendo ser prorrogado uma vez por igual período.').
clause_of('c339_2026_body_0003','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0003','doc_ocs_339_2026',paragraphs([3])).
contract_provenance_page('c339_2026_body_0003','doc_ocs_339_2026',pages([1])).
contract_source_unit('doc_ocs_339_2026',4,'3.cap','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_339_2026',4,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0004','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c339_2026_body_0004','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0004','doc_ocs_339_2026',paragraphs([4])).
contract_provenance_page('c339_2026_body_0004','doc_ocs_339_2026',pages([2])).
contract_source_unit('doc_ocs_339_2026',5,'4.cap','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_339_2026',5,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0005','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c339_2026_body_0005','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0005','doc_ocs_339_2026',paragraphs([5])).
contract_provenance_page('c339_2026_body_0005','doc_ocs_339_2026',pages([2])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0002','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c339_2026_norm_0002','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0002','doc_ocs_339_2026',paragraphs([5])).
contract_provenance_page('c339_2026_norm_0002','doc_ocs_339_2026',pages([2])).
document_unit_parent('c339_2026_norm_0002','c339_2026_body_0005').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c339_2026_norm_0002','duty_to_act','c339_2026_provider','meet_contract_service_levels','none','general').
contract_action_target('c339_2026_norm_0002','meet_contract_service_levels','contracted_scope').
instance_of('c339_2026_lm_0002','duty_to_act').
instance_of('c339_2026_lm_0002','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0002','c339_2026_norm_0002').
legal_moment_bearer('c339_2026_lm_0002','c339_2026_provider').
legal_moment_action('c339_2026_lm_0002','meet_contract_service_levels').
legal_moment_condition('c339_2026_lm_0002','none').
legal_moment_part_of_agreement('c339_2026_lm_0002','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0002','duty_to_act','c339_2026_provider','meet_contract_service_levels').
contract_source_unit('doc_ocs_339_2026',6,'4.Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_339_2026',6,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0006','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO – Parágrafo Único','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c339_2026_body_0006','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0006','doc_ocs_339_2026',paragraphs([6])).
contract_provenance_page('c339_2026_body_0006','doc_ocs_339_2026',pages([2])).
contract_source_unit('doc_ocs_339_2026',7,'5.cap','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_339_2026',7,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0007','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c339_2026_body_0007','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0007','doc_ocs_339_2026',paragraphs([7])).
contract_provenance_page('c339_2026_body_0007','doc_ocs_339_2026',pages([2])).
contract_source_unit('doc_ocs_339_2026',8,'6.cap','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor global de até R$ 1.894.301,72 (um milhão, oitocentos e noventa e quatro mil, trezentos e um reais e setenta e dois centavos), que serão pagos em 12 (doze) parcelas mensais de R$ 157.858,48 (cento e cinquenta e sete mil, oitocentos e cinquenta e oito reais e quarenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_339_2026',8,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0008','CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor global de até R$ 1.894.301,72 (um milhão, oitocentos e noventa e quatro mil, trezentos e um reais e setenta e dois centavos), que serão pagos em 12 (doze) parcelas mensais de R$ 157.858,48 (cento e cinquenta e sete mil, oitocentos e cinquenta e oito reais e quarenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c339_2026_body_0008','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0008','doc_ocs_339_2026',paragraphs([8])).
contract_provenance_page('c339_2026_body_0008','doc_ocs_339_2026',pages([2])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0003','CLÁUSULA SEXTA – PREÇO','CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor global de até R$ 1.894.301,72 (um milhão, oitocentos e noventa e quatro mil, trezentos e um reais e setenta e dois centavos), que serão pagos em 12 (doze) parcelas mensais de R$ 157.858,48 (cento e cinquenta e sete mil, oitocentos e cinquenta e oito reais e quarenta e oito centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c339_2026_norm_0003','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0003','doc_ocs_339_2026',paragraphs([8])).
contract_provenance_page('c339_2026_norm_0003','doc_ocs_339_2026',pages([2])).
document_unit_parent('c339_2026_norm_0003','c339_2026_body_0008').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c339_2026_norm_0003','duty_to_act','c339_2026_customer','pay_contract_price','after_contract_performance','general').
contract_action_target('c339_2026_norm_0003','pay_contract_price','contract_price').
instance_of('c339_2026_lm_0003','duty_to_act').
instance_of('c339_2026_lm_0003','sc_burden_or_lack').
legal_moment_source('c339_2026_lm_0003','c339_2026_norm_0003').
legal_moment_bearer('c339_2026_lm_0003','c339_2026_customer').
legal_moment_action('c339_2026_lm_0003','pay_contract_price').
legal_moment_condition('c339_2026_lm_0003','after_contract_performance').
legal_moment_part_of_agreement('c339_2026_lm_0003','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',9,'6.Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_339_2026',9,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0009','CLÁUSULA SEXTA – PREÇO – Parágrafo Primeiro','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c339_2026_body_0009','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0009','doc_ocs_339_2026',paragraphs([9])).
contract_provenance_page('c339_2026_body_0009','doc_ocs_339_2026',pages([2])).
contract_source_unit('doc_ocs_339_2026',10,'6.Parágrafo Segundo','Parágrafo Segundo Na hipótese de descumprimento parcial do objeto, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_339_2026',10,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0010','CLÁUSULA SEXTA – PREÇO – Parágrafo Segundo','Parágrafo Segundo Na hipótese de descumprimento parcial do objeto, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c339_2026_body_0010','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0010','doc_ocs_339_2026',paragraphs([10])).
contract_provenance_page('c339_2026_body_0010','doc_ocs_339_2026',pages([2])).
contract_source_unit('doc_ocs_339_2026',11,'6.Parágrafo Terceiro','Parágrafo Terceiro O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_339_2026',11,[2]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0011','CLÁUSULA SEXTA – PREÇO – Parágrafo Terceiro','Parágrafo Terceiro O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c339_2026_body_0011','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0011','doc_ocs_339_2026',paragraphs([11])).
contract_provenance_page('c339_2026_body_0011','doc_ocs_339_2026',pages([2])).
contract_source_unit('doc_ocs_339_2026',12,'7.cap','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em 12 (doze) parcelas mensais, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_339_2026',12,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0012','CLÁUSULA SÉTIMA – PAGAMENTO','CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em 12 (doze) parcelas mensais, por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c339_2026_body_0012','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0012','doc_ocs_339_2026',paragraphs([12])).
contract_provenance_page('c339_2026_body_0012','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',13,'7.Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_339_2026',13,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0013','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Primeiro','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c339_2026_body_0013','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0013','doc_ocs_339_2026',paragraphs([13])).
contract_provenance_page('c339_2026_body_0013','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',14,'7.Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar a sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Para fins de esclarecimento, a rejeição do documento de cobrança ou o desconto de penalidades tributárias não exime o BNDES da obrigação de pagamento da contraprestação devida ao CONTRATADO pelos serviços efetivamente prestados e aceitos pelo BNDES.').
contract_source_location('doc_ocs_339_2026',14,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0014','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Segundo','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar a sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Para fins de esclarecimento, a rejeição do documento de cobrança ou o desconto de penalidades tributárias não exime o BNDES da obrigação de pagamento da contraprestação devida ao CONTRATADO pelos serviços efetivamente prestados e aceitos pelo BNDES.').
clause_of('c339_2026_body_0014','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0014','doc_ocs_339_2026',paragraphs([14])).
contract_provenance_page('c339_2026_body_0014','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',15,'7.Parágrafo Terceiro','Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
contract_source_location('doc_ocs_339_2026',15,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0015','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Terceiro','Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
clause_of('c339_2026_body_0015','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0015','doc_ocs_339_2026',paragraphs([15])).
contract_provenance_page('c339_2026_body_0015','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',16,'7.Parágrafo Quarto','Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_339_2026',16,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0016','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto','Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c339_2026_body_0016','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0016','doc_ocs_339_2026',paragraphs([16])).
contract_provenance_page('c339_2026_body_0016','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',17,'7.Parágrafo Quarto.I','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
contract_source_location('doc_ocs_339_2026',17,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0017','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – I','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
clause_of('c339_2026_body_0017','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0017','doc_ocs_339_2026',paragraphs([17])).
contract_provenance_page('c339_2026_body_0017','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',18,'7.Parágrafo Quarto.II','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_339_2026',18,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0018','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – II','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c339_2026_body_0018','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0018','doc_ocs_339_2026',paragraphs([18])).
contract_provenance_page('c339_2026_body_0018','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',19,'7.Parágrafo Quarto.III','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_339_2026',19,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0019','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – III','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c339_2026_body_0019','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0019','doc_ocs_339_2026',paragraphs([19])).
contract_provenance_page('c339_2026_body_0019','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',20,'7.Parágrafo Quarto.IV','IV. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_339_2026',20,[3]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0020','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – IV','IV. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c339_2026_body_0020','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0020','doc_ocs_339_2026',paragraphs([20])).
contract_provenance_page('c339_2026_body_0020','doc_ocs_339_2026',pages([3])).
contract_source_unit('doc_ocs_339_2026',21,'7.Parágrafo Quarto.V','V. período de referência da execução do objeto;').
contract_source_location('doc_ocs_339_2026',21,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0021','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – V','V. período de referência da execução do objeto;').
clause_of('c339_2026_body_0021','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0021','doc_ocs_339_2026',paragraphs([21])).
contract_provenance_page('c339_2026_body_0021','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',22,'7.Parágrafo Quarto.VI','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de contratação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_339_2026',22,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0022','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – VI','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de contratação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c339_2026_body_0022','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0022','doc_ocs_339_2026',paragraphs([22])).
contract_provenance_page('c339_2026_body_0022','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',23,'7.Parágrafo Quarto.VII','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_339_2026',23,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0023','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – VII','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c339_2026_body_0023','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0023','doc_ocs_339_2026',paragraphs([23])).
contract_provenance_page('c339_2026_body_0023','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',24,'7.Parágrafo Quarto.VIII','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_339_2026',24,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0024','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – VIII','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c339_2026_body_0024','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0024','doc_ocs_339_2026',paragraphs([24])).
contract_provenance_page('c339_2026_body_0024','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',25,'7.Parágrafo Quarto.IX','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_339_2026',25,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0025','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – IX','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c339_2026_body_0025','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0025','doc_ocs_339_2026',paragraphs([25])).
contract_provenance_page('c339_2026_body_0025','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',26,'7.Parágrafo Quarto.X','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_339_2026',26,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0026','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – X','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c339_2026_body_0026','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0026','doc_ocs_339_2026',paragraphs([26])).
contract_provenance_page('c339_2026_body_0026','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',27,'7.Parágrafo Quarto.XI','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
contract_source_location('doc_ocs_339_2026',27,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0027','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – XI','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
clause_of('c339_2026_body_0027','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0027','doc_ocs_339_2026',paragraphs([27])).
contract_provenance_page('c339_2026_body_0027','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',28,'7.Parágrafo Quarto.XII','XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_339_2026',28,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0028','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quarto – XII','XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c339_2026_body_0028','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0028','doc_ocs_339_2026',paragraphs([28])).
contract_provenance_page('c339_2026_body_0028','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',29,'7.Parágrafo Quinto','Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_339_2026',29,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0029','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Quinto','Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c339_2026_body_0029','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0029','doc_ocs_339_2026',paragraphs([29])).
contract_provenance_page('c339_2026_body_0029','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',30,'7.Parágrafo Sexto','Parágrafo Sexto O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de contratação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_339_2026',30,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0030','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sexto','Parágrafo Sexto O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de contratação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c339_2026_body_0030','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0030','doc_ocs_339_2026',paragraphs([30])).
contract_provenance_page('c339_2026_body_0030','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',31,'7.Parágrafo Sétimo','Parágrafo Sétimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_339_2026',31,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0031','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo','Parágrafo Sétimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c339_2026_body_0031','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0031','doc_ocs_339_2026',paragraphs([31])).
contract_provenance_page('c339_2026_body_0031','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',32,'7.Parágrafo Sétimo.I','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_339_2026',32,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0032','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo – I','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c339_2026_body_0032','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0032','doc_ocs_339_2026',paragraphs([32])).
contract_provenance_page('c339_2026_body_0032','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',33,'7.Parágrafo Sétimo.II','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_339_2026',33,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0033','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo – II','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c339_2026_body_0033','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0033','doc_ocs_339_2026',paragraphs([33])).
contract_provenance_page('c339_2026_body_0033','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',34,'7.Parágrafo Sétimo.III','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_339_2026',34,[4]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0034','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Sétimo – III','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c339_2026_body_0034','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0034','doc_ocs_339_2026',paragraphs([34])).
contract_provenance_page('c339_2026_body_0034','doc_ocs_339_2026',pages([4])).
contract_source_unit('doc_ocs_339_2026',35,'7.Parágrafo Oitavo','Parágrafo Oitavo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_339_2026',35,[5]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0035','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Oitavo','Parágrafo Oitavo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c339_2026_body_0035','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0035','doc_ocs_339_2026',paragraphs([35])).
contract_provenance_page('c339_2026_body_0035','doc_ocs_339_2026',pages([5])).
contract_source_unit('doc_ocs_339_2026',36,'7.Parágrafo Nono','Parágrafo Nono Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_339_2026',36,[5]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0036','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Nono','Parágrafo Nono Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c339_2026_body_0036','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0036','doc_ocs_339_2026',paragraphs([36])).
contract_provenance_page('c339_2026_body_0036','doc_ocs_339_2026',pages([5])).
contract_source_unit('doc_ocs_339_2026',37,'7.Parágrafo Décimo','Parágrafo Décimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_339_2026',37,[5]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0037','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo','Parágrafo Décimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c339_2026_body_0037','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0037','doc_ocs_339_2026',paragraphs([37])).
contract_provenance_page('c339_2026_body_0037','doc_ocs_339_2026',pages([5])).
contract_source_unit('doc_ocs_339_2026',38,'7.Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará notificação por escrito ao CONTRATADO, descrevendo o inadimplemento identificado e concedendo prazo razoável para que o CONTRATADO sane a irregularidade ou apresente defesa. Não sanado o inadimplemento no prazo concedido, o BNDES poderá solicitar, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias úteis, contados da data da solicitação de devolução, sob pena de pagamento de multa de 0,5% (meio por cento) sobre os valores antecipados, por dia de atraso, até o limite de 10% (dez por cento) do valor global do contrato.').
contract_source_location('doc_ocs_339_2026',38,[5]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0038','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Primeiro','Parágrafo Décimo Primeiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará notificação por escrito ao CONTRATADO, descrevendo o inadimplemento identificado e concedendo prazo razoável para que o CONTRATADO sane a irregularidade ou apresente defesa. Não sanado o inadimplemento no prazo concedido, o BNDES poderá solicitar, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias úteis, contados da data da solicitação de devolução, sob pena de pagamento de multa de 0,5% (meio por cento) sobre os valores antecipados, por dia de atraso, até o limite de 10% (dez por cento) do valor global do contrato.').
clause_of('c339_2026_body_0038','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0038','doc_ocs_339_2026',paragraphs([38])).
contract_provenance_page('c339_2026_body_0038','doc_ocs_339_2026',pages([5])).
contract_source_unit('doc_ocs_339_2026',39,'7.Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_339_2026',39,[5]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0039','CLÁUSULA SÉTIMA – PAGAMENTO – Parágrafo Décimo Segundo','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c339_2026_body_0039','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0039','doc_ocs_339_2026',paragraphs([39])).
contract_provenance_page('c339_2026_body_0039','doc_ocs_339_2026',pages([5])).
contract_source_unit('doc_ocs_339_2026',40,'8.cap','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_339_2026',40,[5]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0040','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c339_2026_body_0040','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0040','doc_ocs_339_2026',paragraphs([40])).
contract_provenance_page('c339_2026_body_0040','doc_ocs_339_2026',pages([5])).
contract_source_unit('doc_ocs_339_2026',41,'8.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO após o período de 12 (doze) meses, contados do dia 21/05/2026, data de apresentação da proposta (Anexo II deste Contrato), adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_339_2026',41,[5,6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0041','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO após o período de 12 (doze) meses, contados do dia 21/05/2026, data de apresentação da proposta (Anexo II deste Contrato), adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c339_2026_body_0041','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0041','doc_ocs_339_2026',paragraphs([41])).
contract_provenance_page('c339_2026_body_0041','doc_ocs_339_2026',pages([5,6])).
contract_source_unit('doc_ocs_339_2026',42,'8.Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_339_2026',42,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0042','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c339_2026_body_0042','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0042','doc_ocs_339_2026',paragraphs([42])).
contract_provenance_page('c339_2026_body_0042','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',43,'8.Parágrafo Segundo.I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_339_2026',43,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0043','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – I','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c339_2026_body_0043','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0043','doc_ocs_339_2026',paragraphs([43])).
contract_provenance_page('c339_2026_body_0043','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',44,'8.Parágrafo Segundo.II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_339_2026',44,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0044','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – II','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c339_2026_body_0044','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0044','doc_ocs_339_2026',paragraphs([44])).
contract_provenance_page('c339_2026_body_0044','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',45,'8.Parágrafo Segundo.III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_339_2026',45,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0045','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Segundo – III','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c339_2026_body_0045','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0045','doc_ocs_339_2026',paragraphs([45])).
contract_provenance_page('c339_2026_body_0045','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',46,'8.Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_339_2026',46,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0046','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Terceiro','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c339_2026_body_0046','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0046','doc_ocs_339_2026',paragraphs([46])).
contract_provenance_page('c339_2026_body_0046','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',47,'8.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_339_2026',47,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0047','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c339_2026_body_0047','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0047','doc_ocs_339_2026',paragraphs([47])).
contract_provenance_page('c339_2026_body_0047','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',48,'8.Parágrafo Quarto.I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_339_2026',48,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0048','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – I','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c339_2026_body_0048','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0048','doc_ocs_339_2026',paragraphs([48])).
contract_provenance_page('c339_2026_body_0048','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',49,'8.Parágrafo Quarto.II','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_339_2026',49,[6]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0049','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – II','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c339_2026_body_0049','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0049','doc_ocs_339_2026',paragraphs([49])).
contract_provenance_page('c339_2026_body_0049','doc_ocs_339_2026',pages([6])).
contract_source_unit('doc_ocs_339_2026',50,'8.Parágrafo Quarto.III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_339_2026',50,[6,7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0050','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – III','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c339_2026_body_0050','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0050','doc_ocs_339_2026',paragraphs([50])).
contract_provenance_page('c339_2026_body_0050','doc_ocs_339_2026',pages([6,7])).
contract_source_unit('doc_ocs_339_2026',51,'8.Parágrafo Quarto.IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_339_2026',51,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO – Parágrafo Quarto – IV','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c339_2026_body_0051','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0051','doc_ocs_339_2026',paragraphs([51])).
contract_provenance_page('c339_2026_body_0051','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',52,'9.cap','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_339_2026',52,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0052','CLÁUSULA NONA – MATRIZ DE RISCOS','CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c339_2026_body_0052','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0052','doc_ocs_339_2026',paragraphs([52])).
contract_provenance_page('c339_2026_body_0052','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',53,'9.Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_339_2026',53,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0053','CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Primeiro','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c339_2026_body_0053','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0053','doc_ocs_339_2026',paragraphs([53])).
contract_provenance_page('c339_2026_body_0053','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',54,'9.Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_339_2026',54,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0054','CLÁUSULA NONA – MATRIZ DE RISCOS – Parágrafo Segundo','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c339_2026_body_0054','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0054','doc_ocs_339_2026',paragraphs([54])).
contract_provenance_page('c339_2026_body_0054','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',55,'10.cap','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 94.715,09 (noventa e quatro mil setecentos e quinze reais e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_339_2026',55,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0055','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 94.715,09 (noventa e quatro mil setecentos e quinze reais e nove centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c339_2026_body_0055','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0055','doc_ocs_339_2026',paragraphs([55])).
contract_provenance_page('c339_2026_body_0055','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',56,'10.cap.I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_339_2026',56,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0056','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – I','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c339_2026_body_0056','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0056','doc_ocs_339_2026',paragraphs([56])).
contract_provenance_page('c339_2026_body_0056','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',57,'10.cap.II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_339_2026',57,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0057','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – II','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c339_2026_body_0057','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0057','doc_ocs_339_2026',paragraphs([57])).
contract_provenance_page('c339_2026_body_0057','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',58,'10.cap.a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
contract_source_location('doc_ocs_339_2026',58,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0058','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Apólice de Seguro deve prever expressamente:').
clause_of('c339_2026_body_0058','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0058','doc_ocs_339_2026',paragraphs([58])).
contract_provenance_page('c339_2026_body_0058','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',59,'10.cap.a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_339_2026',59,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0059','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of('c339_2026_body_0059','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0059','doc_ocs_339_2026',paragraphs([59])).
contract_provenance_page('c339_2026_body_0059','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',60,'10.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_339_2026',60,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0060','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c339_2026_body_0060','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0060','doc_ocs_339_2026',paragraphs([60])).
contract_provenance_page('c339_2026_body_0060','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',61,'10.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_339_2026',61,[7]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0061','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c339_2026_body_0061','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0061','doc_ocs_339_2026',paragraphs([61])).
contract_provenance_page('c339_2026_body_0061','doc_ocs_339_2026',pages([7])).
contract_source_unit('doc_ocs_339_2026',62,'10.cap.III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_339_2026',62,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0062','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – III','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c339_2026_body_0062','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0062','doc_ocs_339_2026',paragraphs([62])).
contract_provenance_page('c339_2026_body_0062','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',63,'10.cap.a)','a) O Instrumento de Fiança deve prever expressamente:').
contract_source_location('doc_ocs_339_2026',63,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0063','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a)','a) O Instrumento de Fiança deve prever expressamente:').
clause_of('c339_2026_body_0063','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0063','doc_ocs_339_2026',paragraphs([63])).
contract_provenance_page('c339_2026_body_0063','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',64,'10.cap.a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
contract_source_location('doc_ocs_339_2026',64,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0064','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.1)','a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil;').
clause_of('c339_2026_body_0064','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0064','doc_ocs_339_2026',paragraphs([64])).
contract_provenance_page('c339_2026_body_0064','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',65,'10.cap.a.2)','a.2) vigência pelo prazo contratual;').
contract_source_location('doc_ocs_339_2026',65,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0065','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.2)','a.2) vigência pelo prazo contratual;').
clause_of('c339_2026_body_0065','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0065','doc_ocs_339_2026',paragraphs([65])).
contract_provenance_page('c339_2026_body_0065','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',66,'10.cap.a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_339_2026',66,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0066','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – cap – a.3)','a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c339_2026_body_0066','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0066','doc_ocs_339_2026',paragraphs([66])).
contract_provenance_page('c339_2026_body_0066','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',67,'10.Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_339_2026',67,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0067','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Primeiro','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c339_2026_body_0067','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0067','doc_ocs_339_2026',paragraphs([67])).
contract_provenance_page('c339_2026_body_0067','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',68,'10.Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_339_2026',68,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0068','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Segundo','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c339_2026_body_0068','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0068','doc_ocs_339_2026',paragraphs([68])).
contract_provenance_page('c339_2026_body_0068','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',69,'10.Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado de 10 dias úteis.').
contract_source_location('doc_ocs_339_2026',69,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Terceiro','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado de 10 dias úteis.').
clause_of('c339_2026_body_0069','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0069','doc_ocs_339_2026',paragraphs([69])).
contract_provenance_page('c339_2026_body_0069','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',70,'10.Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_339_2026',70,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quarto','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c339_2026_body_0070','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0070','doc_ocs_339_2026',paragraphs([70])).
contract_provenance_page('c339_2026_body_0070','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',71,'10.Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_339_2026',71,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c339_2026_body_0071','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0071','doc_ocs_339_2026',paragraphs([71])).
contract_provenance_page('c339_2026_body_0071','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',72,'10.Parágrafo Quinto.I','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_339_2026',72,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – I','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c339_2026_body_0072','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0072','doc_ocs_339_2026',paragraphs([72])).
contract_provenance_page('c339_2026_body_0072','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',73,'10.Parágrafo Quinto.II','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_339_2026',73,[8]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – II','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c339_2026_body_0073','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0073','doc_ocs_339_2026',paragraphs([73])).
contract_provenance_page('c339_2026_body_0073','doc_ocs_339_2026',pages([8])).
contract_source_unit('doc_ocs_339_2026',74,'10.Parágrafo Quinto.III','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_339_2026',74,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – III','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c339_2026_body_0074','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0074','doc_ocs_339_2026',paragraphs([74])).
contract_provenance_page('c339_2026_body_0074','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',75,'10.Parágrafo Quinto.IV','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_339_2026',75,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – IV','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c339_2026_body_0075','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0075','doc_ocs_339_2026',paragraphs([75])).
contract_provenance_page('c339_2026_body_0075','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',76,'10.Parágrafo Quinto.V','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_339_2026',76,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – V','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c339_2026_body_0076','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0076','doc_ocs_339_2026',paragraphs([76])).
contract_provenance_page('c339_2026_body_0076','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',77,'10.Parágrafo Quinto.VI','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_339_2026',77,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Quinto – VI','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c339_2026_body_0077','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0077','doc_ocs_339_2026',paragraphs([77])).
contract_provenance_page('c339_2026_body_0077','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',78,'10.Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_339_2026',78,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sexto','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c339_2026_body_0078','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0078','doc_ocs_339_2026',paragraphs([78])).
contract_provenance_page('c339_2026_body_0078','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',79,'10.Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_339_2026',79,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL – Parágrafo Sétimo','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c339_2026_body_0079','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0079','doc_ocs_339_2026',paragraphs([79])).
contract_provenance_page('c339_2026_body_0079','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',80,'11.cap','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_339_2026',80,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0080','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c339_2026_body_0080','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0080','doc_ocs_339_2026',paragraphs([80])).
contract_provenance_page('c339_2026_body_0080','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',81,'11.cap.I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_339_2026',81,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0081','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c339_2026_body_0081','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0081','doc_ocs_339_2026',paragraphs([81])).
contract_provenance_page('c339_2026_body_0081','doc_ocs_339_2026',pages([9])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – I','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c339_2026_norm_0004','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0004','doc_ocs_339_2026',paragraphs([81])).
contract_provenance_page('c339_2026_norm_0004','doc_ocs_339_2026',pages([9])).
document_unit_parent('c339_2026_norm_0004','c339_2026_body_0081').
action_type('maintain_qualification_requirements').
action_label('maintain_qualification_requirements','maintain qualification requirements').
contract_legal_relation('c339_2026_norm_0004','duty_to_act','c339_2026_provider','maintain_qualification_requirements','none','general').
contract_action_target('c339_2026_norm_0004','maintain_qualification_requirements','contract_qualification').
instance_of('c339_2026_lm_0004','duty_to_act').
instance_of('c339_2026_lm_0004','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0004','c339_2026_norm_0004').
legal_moment_bearer('c339_2026_lm_0004','c339_2026_provider').
legal_moment_action('c339_2026_lm_0004','maintain_qualification_requirements').
legal_moment_condition('c339_2026_lm_0004','none').
legal_moment_part_of_agreement('c339_2026_lm_0004','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0004','duty_to_act','c339_2026_provider','maintain_qualification_requirements').
contract_source_unit('doc_ocs_339_2026',82,'11.cap.II','II. comunicar a imposição, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_339_2026',82,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0082','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – II','II. comunicar a imposição, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c339_2026_body_0082','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0082','doc_ocs_339_2026',paragraphs([82])).
contract_provenance_page('c339_2026_body_0082','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',83,'11.cap.III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_339_2026',83,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0083','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c339_2026_body_0083','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0083','doc_ocs_339_2026',paragraphs([83])).
contract_provenance_page('c339_2026_body_0083','doc_ocs_339_2026',pages([9])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – III','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c339_2026_norm_0005','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0005','doc_ocs_339_2026',paragraphs([83])).
contract_provenance_page('c339_2026_norm_0005','doc_ocs_339_2026',pages([9])).
document_unit_parent('c339_2026_norm_0005','c339_2026_body_0083').
action_type('remedy_defective_contract_object').
action_label('remedy_defective_contract_object','remedy defective contract object').
contract_legal_relation('c339_2026_norm_0005','duty_to_act','c339_2026_provider','remedy_defective_contract_object','if_defect_found','general').
contract_action_target('c339_2026_norm_0005','remedy_defective_contract_object','contracted_scope').
instance_of('c339_2026_lm_0005','duty_to_act').
instance_of('c339_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0005','c339_2026_norm_0005').
legal_moment_bearer('c339_2026_lm_0005','c339_2026_provider').
legal_moment_action('c339_2026_lm_0005','remedy_defective_contract_object').
legal_moment_condition('c339_2026_lm_0005','if_defect_found').
legal_moment_part_of_agreement('c339_2026_lm_0005','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',84,'11.cap.IV','IV. reparar todos os danos e prejuízos diretamente causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato, limitado sempre ao valor do contrato;').
contract_source_location('doc_ocs_339_2026',84,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos diretamente causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato, limitado sempre ao valor do contrato;').
clause_of('c339_2026_body_0084','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0084','doc_ocs_339_2026',paragraphs([84])).
contract_provenance_page('c339_2026_body_0084','doc_ocs_339_2026',pages([9])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IV','IV. reparar todos os danos e prejuízos diretamente causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato, limitado sempre ao valor do contrato;').
clause_of('c339_2026_norm_0006','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0006','doc_ocs_339_2026',paragraphs([84])).
contract_provenance_page('c339_2026_norm_0006','doc_ocs_339_2026',pages([9])).
document_unit_parent('c339_2026_norm_0006','c339_2026_body_0084').
action_type('repair_damage_to_customer_or_third_parties').
action_label('repair_damage_to_customer_or_third_parties','repair damage to customer or third parties').
contract_legal_relation('c339_2026_norm_0006','duty_to_act','c339_2026_provider','repair_damage_to_customer_or_third_parties','if_damage_caused','general').
contract_action_target('c339_2026_norm_0006','repair_damage_to_customer_or_third_parties','customer_or_third_party_assets').
instance_of('c339_2026_lm_0006','duty_to_act').
instance_of('c339_2026_lm_0006','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0006','c339_2026_norm_0006').
legal_moment_bearer('c339_2026_lm_0006','c339_2026_provider').
legal_moment_action('c339_2026_lm_0006','repair_damage_to_customer_or_third_parties').
legal_moment_condition('c339_2026_lm_0006','if_damage_caused').
legal_moment_part_of_agreement('c339_2026_lm_0006','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',85,'11.cap.V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_339_2026',85,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c339_2026_body_0085','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0085','doc_ocs_339_2026',paragraphs([85])).
contract_provenance_page('c339_2026_body_0085','doc_ocs_339_2026',pages([9])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0007','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – V','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c339_2026_norm_0007','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0007','doc_ocs_339_2026',paragraphs([85])).
contract_provenance_page('c339_2026_norm_0007','doc_ocs_339_2026',pages([9])).
document_unit_parent('c339_2026_norm_0007','c339_2026_body_0085').
action_type('pay_applicable_taxes_and_charges').
action_label('pay_applicable_taxes_and_charges','pay applicable taxes and charges').
contract_legal_relation('c339_2026_norm_0007','duty_to_act','c339_2026_provider','pay_applicable_taxes_and_charges','none','general').
contract_action_target('c339_2026_norm_0007','pay_applicable_taxes_and_charges','contracted_scope').
instance_of('c339_2026_lm_0007','duty_to_act').
instance_of('c339_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0007','c339_2026_norm_0007').
legal_moment_bearer('c339_2026_lm_0007','c339_2026_provider').
legal_moment_action('c339_2026_lm_0007','pay_applicable_taxes_and_charges').
legal_moment_condition('c339_2026_lm_0007','none').
legal_moment_part_of_agreement('c339_2026_lm_0007','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0007','duty_to_act','c339_2026_provider','pay_applicable_taxes_and_charges').
contract_source_unit('doc_ocs_339_2026',86,'11.cap.VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_339_2026',86,[9]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VI','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c339_2026_body_0086','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0086','doc_ocs_339_2026',paragraphs([86])).
contract_provenance_page('c339_2026_body_0086','doc_ocs_339_2026',pages([9])).
contract_source_unit('doc_ocs_339_2026',87,'11.cap.VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_339_2026',87,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VII','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c339_2026_body_0087','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0087','doc_ocs_339_2026',paragraphs([87])).
contract_provenance_page('c339_2026_body_0087','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',88,'11.cap.a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_339_2026',88,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c339_2026_body_0088','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0088','doc_ocs_339_2026',paragraphs([88])).
contract_provenance_page('c339_2026_body_0088','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',89,'11.cap.b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_339_2026',89,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c339_2026_body_0089','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0089','doc_ocs_339_2026',paragraphs([89])).
contract_provenance_page('c339_2026_body_0089','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',90,'11.cap.VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_339_2026',90,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c339_2026_body_0090','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0090','doc_ocs_339_2026',paragraphs([90])).
contract_provenance_page('c339_2026_body_0090','doc_ocs_339_2026',pages([10])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0008','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c339_2026_norm_0008','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0008','doc_ocs_339_2026',paragraphs([90])).
contract_provenance_page('c339_2026_norm_0008','doc_ocs_339_2026',pages([10])).
document_unit_parent('c339_2026_norm_0008','c339_2026_body_0090').
action_type('allow_customer_inspection').
action_label('allow_customer_inspection','allow customer inspection').
contract_legal_relation('c339_2026_norm_0008','duty_to_act','c339_2026_provider','allow_customer_inspection','none','general').
contract_action_target('c339_2026_norm_0008','allow_customer_inspection','contract_execution').
instance_of('c339_2026_lm_0008','duty_to_act').
instance_of('c339_2026_lm_0008','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0008','c339_2026_norm_0008').
legal_moment_bearer('c339_2026_lm_0008','c339_2026_provider').
legal_moment_action('c339_2026_lm_0008','allow_customer_inspection').
legal_moment_condition('c339_2026_lm_0008','none').
legal_moment_part_of_agreement('c339_2026_lm_0008','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0008','duty_to_act','c339_2026_provider','allow_customer_inspection').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0009','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – VIII','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c339_2026_norm_0009','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0009','doc_ocs_339_2026',paragraphs([90])).
contract_provenance_page('c339_2026_norm_0009','doc_ocs_339_2026',pages([10])).
document_unit_parent('c339_2026_norm_0009','c339_2026_body_0090').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c339_2026_norm_0009','right_to_action','c339_2026_customer','audit_contract_execution','none','general').
contract_action_target('c339_2026_norm_0009','audit_contract_execution','contract_execution').
instance_of('c339_2026_lm_0009','right_to_action').
instance_of('c339_2026_lm_0009','sc_entitlement').
legal_moment_source('c339_2026_lm_0009','c339_2026_norm_0009').
legal_moment_bearer('c339_2026_lm_0009','c339_2026_customer').
legal_moment_action('c339_2026_lm_0009','audit_contract_execution').
legal_moment_condition('c339_2026_lm_0009','none').
legal_moment_part_of_agreement('c339_2026_lm_0009','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0009','right_to_action','c339_2026_customer','audit_contract_execution').
contract_source_unit('doc_ocs_339_2026',91,'11.cap.IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_339_2026',91,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – IX','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c339_2026_body_0091','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0091','doc_ocs_339_2026',paragraphs([91])).
contract_provenance_page('c339_2026_body_0091','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',92,'11.cap.X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_339_2026',92,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c339_2026_body_0092','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0092','doc_ocs_339_2026',paragraphs([92])).
contract_provenance_page('c339_2026_body_0092','doc_ocs_339_2026',pages([10])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0010','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – X','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c339_2026_norm_0010','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0010','doc_ocs_339_2026',paragraphs([92])).
contract_provenance_page('c339_2026_norm_0010','doc_ocs_339_2026',pages([10])).
document_unit_parent('c339_2026_norm_0010','c339_2026_body_0092').
action_type('appoint_contract_representative').
action_label('appoint_contract_representative','appoint contract representative').
contract_legal_relation('c339_2026_norm_0010','duty_to_act','c339_2026_provider','appoint_contract_representative','none','general').
contract_action_target('c339_2026_norm_0010','appoint_contract_representative','contract_management').
instance_of('c339_2026_lm_0010','duty_to_act').
instance_of('c339_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0010','c339_2026_norm_0010').
legal_moment_bearer('c339_2026_lm_0010','c339_2026_provider').
legal_moment_action('c339_2026_lm_0010','appoint_contract_representative').
legal_moment_condition('c339_2026_lm_0010','none').
legal_moment_part_of_agreement('c339_2026_lm_0010','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0010','duty_to_act','c339_2026_provider','appoint_contract_representative').
contract_source_unit('doc_ocs_339_2026',93,'11.cap.XI','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_339_2026',93,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XI','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c339_2026_body_0093','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0093','doc_ocs_339_2026',paragraphs([93])).
contract_provenance_page('c339_2026_body_0093','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',94,'11.cap.XII','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_339_2026',94,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XII','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c339_2026_body_0094','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0094','doc_ocs_339_2026',paragraphs([94])).
contract_provenance_page('c339_2026_body_0094','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',95,'11.cap.a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_339_2026',95,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c339_2026_body_0095','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0095','doc_ocs_339_2026',paragraphs([95])).
contract_provenance_page('c339_2026_body_0095','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',96,'11.cap.XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusiv honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_339_2026',96,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIII','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusiv honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c339_2026_body_0096','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0096','doc_ocs_339_2026',paragraphs([96])).
contract_provenance_page('c339_2026_body_0096','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',97,'11.cap.XIV','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_339_2026',97,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c339_2026_body_0097','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0097','doc_ocs_339_2026',paragraphs([97])).
contract_provenance_page('c339_2026_body_0097','doc_ocs_339_2026',pages([10])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0011','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XIV','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c339_2026_norm_0011','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0011','doc_ocs_339_2026',paragraphs([97])).
contract_provenance_page('c339_2026_norm_0011','doc_ocs_339_2026',pages([10])).
document_unit_parent('c339_2026_norm_0011','c339_2026_body_0097').
action_type('ensure_staff_compliance_with_facility_security_rules').
action_label('ensure_staff_compliance_with_facility_security_rules','ensure staff compliance with facility security rules').
contract_legal_relation('c339_2026_norm_0011','duty_to_act','c339_2026_provider','ensure_staff_compliance_with_facility_security_rules','none','general').
contract_action_target('c339_2026_norm_0011','ensure_staff_compliance_with_facility_security_rules','bndes_facilities').
instance_of('c339_2026_lm_0011','duty_to_act').
instance_of('c339_2026_lm_0011','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0011','c339_2026_norm_0011').
legal_moment_bearer('c339_2026_lm_0011','c339_2026_provider').
legal_moment_action('c339_2026_lm_0011','ensure_staff_compliance_with_facility_security_rules').
legal_moment_condition('c339_2026_lm_0011','none').
legal_moment_part_of_agreement('c339_2026_lm_0011','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0011','duty_to_act','c339_2026_provider','ensure_staff_compliance_with_facility_security_rules').
contract_source_unit('doc_ocs_339_2026',98,'11.cap.XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_339_2026',98,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c339_2026_body_0098','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0098','doc_ocs_339_2026',paragraphs([98])).
contract_provenance_page('c339_2026_body_0098','doc_ocs_339_2026',pages([10])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0012','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c339_2026_norm_0012','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0012','doc_ocs_339_2026',paragraphs([98])).
contract_provenance_page('c339_2026_norm_0012','doc_ocs_339_2026',pages([10])).
document_unit_parent('c339_2026_norm_0012','c339_2026_body_0098').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
contract_legal_relation('c339_2026_norm_0012','duty_to_act','c339_2026_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c339_2026_norm_0012','return_customer_resources','customer_resources').
instance_of('c339_2026_lm_0012','duty_to_act').
instance_of('c339_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0012','c339_2026_norm_0012').
legal_moment_bearer('c339_2026_lm_0012','c339_2026_provider').
legal_moment_action('c339_2026_lm_0012','return_customer_resources').
legal_moment_condition('c339_2026_lm_0012','at_contract_end_if_provided').
legal_moment_part_of_agreement('c339_2026_lm_0012','contrato_ocs_339_2026').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0013','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c339_2026_norm_0013','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0013','doc_ocs_339_2026',paragraphs([98])).
contract_provenance_page('c339_2026_norm_0013','doc_ocs_339_2026',pages([10])).
document_unit_parent('c339_2026_norm_0013','c339_2026_body_0098').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
contract_legal_relation('c339_2026_norm_0013','duty_to_act','c339_2026_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c339_2026_norm_0013','revoke_professional_access_profiles','provider_staff_access_profiles').
instance_of('c339_2026_lm_0013','duty_to_act').
instance_of('c339_2026_lm_0013','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0013','c339_2026_norm_0013').
legal_moment_bearer('c339_2026_lm_0013','c339_2026_provider').
legal_moment_action('c339_2026_lm_0013','revoke_professional_access_profiles').
legal_moment_condition('c339_2026_lm_0013','at_contract_end_if_existing').
legal_moment_part_of_agreement('c339_2026_lm_0013','contrato_ocs_339_2026').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0014','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO – cap – XV','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c339_2026_norm_0014','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0014','doc_ocs_339_2026',paragraphs([98])).
contract_provenance_page('c339_2026_norm_0014','doc_ocs_339_2026',pages([10])).
document_unit_parent('c339_2026_norm_0014','c339_2026_body_0098').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
contract_legal_relation('c339_2026_norm_0014','duty_to_act','c339_2026_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c339_2026_norm_0014','delete_professional_mailboxes','provider_staff_mailboxes').
instance_of('c339_2026_lm_0014','duty_to_act').
instance_of('c339_2026_lm_0014','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0014','c339_2026_norm_0014').
legal_moment_bearer('c339_2026_lm_0014','c339_2026_provider').
legal_moment_action('c339_2026_lm_0014','delete_professional_mailboxes').
legal_moment_condition('c339_2026_lm_0014','at_contract_end_if_existing').
legal_moment_part_of_agreement('c339_2026_lm_0014','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',99,'12.cap','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_339_2026',99,[10]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0099','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c339_2026_body_0099','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0099','doc_ocs_339_2026',paragraphs([99])).
contract_provenance_page('c339_2026_body_0099','doc_ocs_339_2026',pages([10])).
contract_source_unit('doc_ocs_339_2026',100,'12.Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_339_2026',100,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0100','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c339_2026_body_0100','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0100','doc_ocs_339_2026',paragraphs([100])).
contract_provenance_page('c339_2026_body_0100','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',101,'12.Parágrafo Primeiro.I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_339_2026',101,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0101','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – I','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c339_2026_body_0101','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0101','doc_ocs_339_2026',paragraphs([101])).
contract_provenance_page('c339_2026_body_0101','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',102,'12.Parágrafo Primeiro.II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_339_2026',102,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0102','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – II','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c339_2026_body_0102','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0102','doc_ocs_339_2026',paragraphs([102])).
contract_provenance_page('c339_2026_body_0102','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',103,'12.Parágrafo Primeiro.III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_339_2026',103,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – III','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c339_2026_body_0103','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0103','doc_ocs_339_2026',paragraphs([103])).
contract_provenance_page('c339_2026_body_0103','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',104,'12.Parágrafo Primeiro.IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_339_2026',104,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0104','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – IV','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c339_2026_body_0104','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0104','doc_ocs_339_2026',paragraphs([104])).
contract_provenance_page('c339_2026_body_0104','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',105,'12.Parágrafo Primeiro.V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_339_2026',105,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0105','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – V','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c339_2026_body_0105','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0105','doc_ocs_339_2026',paragraphs([105])).
contract_provenance_page('c339_2026_body_0105','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',106,'12.Parágrafo Primeiro.VI','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_339_2026',106,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0106','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VI','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c339_2026_body_0106','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0106','doc_ocs_339_2026',paragraphs([106])).
contract_provenance_page('c339_2026_body_0106','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',107,'12.Parágrafo Primeiro.VII','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_339_2026',107,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0107','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Primeiro – VII','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c339_2026_body_0107','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0107','doc_ocs_339_2026',paragraphs([107])).
contract_provenance_page('c339_2026_body_0107','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',108,'12.Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_339_2026',108,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0108','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Segundo','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c339_2026_body_0108','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0108','doc_ocs_339_2026',paragraphs([108])).
contract_provenance_page('c339_2026_body_0108','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',109,'12.Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_339_2026',109,[11]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0109','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Terceiro','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c339_2026_body_0109','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0109','doc_ocs_339_2026',paragraphs([109])).
contract_provenance_page('c339_2026_body_0109','doc_ocs_339_2026',pages([11])).
contract_source_unit('doc_ocs_339_2026',110,'12.Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_339_2026',110,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0110','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quarto','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c339_2026_body_0110','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0110','doc_ocs_339_2026',paragraphs([110])).
contract_provenance_page('c339_2026_body_0110','doc_ocs_339_2026',pages([12])).
contract_source_unit('doc_ocs_339_2026',111,'12.Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_339_2026',111,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0111','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO – Parágrafo Quinto','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c339_2026_body_0111','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0111','doc_ocs_339_2026',paragraphs([111])).
contract_provenance_page('c339_2026_body_0111','doc_ocs_339_2026',pages([12])).
contract_source_unit('doc_ocs_339_2026',112,'13.cap','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO e ao BNDES (cada um, "Parte Receptora", e a outra, "Parte Divulgadora") cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 5 (cinco) anos contados da data de divulgação de cada Informação Sigilosa à Parte Receptora:').
contract_source_location('doc_ocs_339_2026',112,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0112','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO e ao BNDES (cada um, "Parte Receptora", e a outra, "Parte Divulgadora") cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 5 (cinco) anos contados da data de divulgação de cada Informação Sigilosa à Parte Receptora:').
clause_of('c339_2026_body_0112','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0112','doc_ocs_339_2026',paragraphs([112])).
contract_provenance_page('c339_2026_body_0112','doc_ocs_339_2026',pages([12])).
contract_source_unit('doc_ocs_339_2026',113,'13.cap.I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_339_2026',113,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0113','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c339_2026_body_0113','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0113','doc_ocs_339_2026',paragraphs([113])).
contract_provenance_page('c339_2026_body_0113','doc_ocs_339_2026',pages([12])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0015','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – I','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c339_2026_norm_0015','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0015','doc_ocs_339_2026',paragraphs([113])).
contract_provenance_page('c339_2026_norm_0015','doc_ocs_339_2026',pages([12])).
document_unit_parent('c339_2026_norm_0015','c339_2026_body_0113').
action_type('comply_with_customer_information_security_policy').
action_label('comply_with_customer_information_security_policy','comply with customer information security policy').
contract_legal_relation('c339_2026_norm_0015','duty_to_act','c339_2026_provider','comply_with_customer_information_security_policy','none','general').
contract_action_target('c339_2026_norm_0015','comply_with_customer_information_security_policy','customer_information_security_policy').
instance_of('c339_2026_lm_0015','duty_to_act').
instance_of('c339_2026_lm_0015','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0015','c339_2026_norm_0015').
legal_moment_bearer('c339_2026_lm_0015','c339_2026_provider').
legal_moment_action('c339_2026_lm_0015','comply_with_customer_information_security_policy').
legal_moment_condition('c339_2026_lm_0015','none').
legal_moment_part_of_agreement('c339_2026_lm_0015','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0015','duty_to_act','c339_2026_provider','comply_with_customer_information_security_policy').
contract_source_unit('doc_ocs_339_2026',114,'13.cap.II','II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas;').
contract_source_location('doc_ocs_339_2026',114,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0114','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas;').
clause_of('c339_2026_body_0114','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0114','doc_ocs_339_2026',paragraphs([114])).
contract_provenance_page('c339_2026_body_0114','doc_ocs_339_2026',pages([12])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0016','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas;').
clause_of('c339_2026_norm_0016','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0016','doc_ocs_339_2026',paragraphs([114])).
contract_provenance_page('c339_2026_norm_0016','doc_ocs_339_2026',pages([12])).
document_unit_parent('c339_2026_norm_0016','c339_2026_body_0114').
action_type('access_confidential_information_without_written_authorization').
action_label('access_confidential_information_without_written_authorization','access confidential information without written authorization').
contract_legal_relation('c339_2026_norm_0016','duty_to_omit','c339_2026_provider','access_confidential_information_without_written_authorization','none','general').
contract_action_target('c339_2026_norm_0016','access_confidential_information_without_written_authorization','customer_confidential_data').
instance_of('c339_2026_lm_0016','duty_to_omit').
instance_of('c339_2026_lm_0016','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0016','c339_2026_norm_0016').
legal_moment_bearer('c339_2026_lm_0016','c339_2026_provider').
legal_moment_action('c339_2026_lm_0016','access_confidential_information_without_written_authorization').
legal_moment_condition('c339_2026_lm_0016','none').
legal_moment_part_of_agreement('c339_2026_lm_0016','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0016','duty_to_omit','c339_2026_provider','access_confidential_information_without_written_authorization').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0017','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – II','II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas;').
clause_of('c339_2026_norm_0017','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0017','doc_ocs_339_2026',paragraphs([114])).
contract_provenance_page('c339_2026_norm_0017','doc_ocs_339_2026',pages([12])).
document_unit_parent('c339_2026_norm_0017','c339_2026_body_0114').
action_type('access_confidential_information').
action_label('access_confidential_information','access confidential information').
contract_legal_relation('c339_2026_norm_0017','permission_to_act','c339_2026_provider','access_confidential_information','subject_to_customer_approval','general').
contract_action_target('c339_2026_norm_0017','access_confidential_information','customer_confidential_data').
instance_of('c339_2026_lm_0017','permission_to_act').
instance_of('c339_2026_lm_0017','hsp_entitlement').
legal_moment_source('c339_2026_lm_0017','c339_2026_norm_0017').
legal_moment_bearer('c339_2026_lm_0017','c339_2026_provider').
legal_moment_action('c339_2026_lm_0017','access_confidential_information').
legal_moment_condition('c339_2026_lm_0017','subject_to_customer_approval').
legal_moment_part_of_agreement('c339_2026_lm_0017','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',115,'13.cap.III','III. sempre que tiver acesso às Informações Sigilosas:').
contract_source_location('doc_ocs_339_2026',115,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0115','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – III','III. sempre que tiver acesso às Informações Sigilosas:').
clause_of('c339_2026_body_0115','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0115','doc_ocs_339_2026',paragraphs([115])).
contract_provenance_page('c339_2026_body_0115','doc_ocs_339_2026',pages([12])).
contract_source_unit('doc_ocs_339_2026',116,'13.cap.a)','a) manter sigilo das Informações Sigilosas, dispensando-lhes o mesmo grau de cuidado que aplica às suas próprias Informações Sigilosas, mas em nenhum caso inferior a um grau razoável de cuidado, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_339_2026',116,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0116','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo das Informações Sigilosas, dispensando-lhes o mesmo grau de cuidado que aplica às suas próprias Informações Sigilosas, mas em nenhum caso inferior a um grau razoável de cuidado, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c339_2026_body_0116','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0116','doc_ocs_339_2026',paragraphs([116])).
contract_provenance_page('c339_2026_body_0116','doc_ocs_339_2026',pages([12])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0018','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – a)','a) manter sigilo das Informações Sigilosas, dispensando-lhes o mesmo grau de cuidado que aplica às suas próprias Informações Sigilosas, mas em nenhum caso inferior a um grau razoável de cuidado, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c339_2026_norm_0018','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0018','doc_ocs_339_2026',paragraphs([116])).
contract_provenance_page('c339_2026_norm_0018','doc_ocs_339_2026',pages([12])).
document_unit_parent('c339_2026_norm_0018','c339_2026_body_0116').
action_type('maintain_confidentiality').
action_label('maintain_confidentiality','maintain confidentiality').
contract_legal_relation('c339_2026_norm_0018','duty_to_act','c339_2026_provider','maintain_confidentiality','if_accessed','general').
contract_action_target('c339_2026_norm_0018','maintain_confidentiality','customer_confidential_data').
instance_of('c339_2026_lm_0018','duty_to_act').
instance_of('c339_2026_lm_0018','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0018','c339_2026_norm_0018').
legal_moment_bearer('c339_2026_lm_0018','c339_2026_provider').
legal_moment_action('c339_2026_lm_0018','maintain_confidentiality').
legal_moment_condition('c339_2026_lm_0018','if_accessed').
legal_moment_part_of_agreement('c339_2026_lm_0018','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',117,'13.cap.b)','b) limitar o acesso às Informações Sigilosas aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das Informações Sigilosas e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_339_2026',117,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0117','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às Informações Sigilosas aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das Informações Sigilosas e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c339_2026_body_0117','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0117','doc_ocs_339_2026',paragraphs([117])).
contract_provenance_page('c339_2026_body_0117','doc_ocs_339_2026',pages([12])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0019','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – b)','b) limitar o acesso às Informações Sigilosas aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das Informações Sigilosas e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c339_2026_norm_0019','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0019','doc_ocs_339_2026',paragraphs([117])).
contract_provenance_page('c339_2026_norm_0019','doc_ocs_339_2026',pages([12])).
document_unit_parent('c339_2026_norm_0019','c339_2026_body_0117').
action_type('restrict_confidential_information_access_to_assigned_staff').
action_label('restrict_confidential_information_access_to_assigned_staff','restrict confidential information access to assigned staff').
contract_legal_relation('c339_2026_norm_0019','duty_to_act','c339_2026_provider','restrict_confidential_information_access_to_assigned_staff','if_accessed','general').
contract_action_target('c339_2026_norm_0019','restrict_confidential_information_access_to_assigned_staff','customer_confidential_data').
instance_of('c339_2026_lm_0019','duty_to_act').
instance_of('c339_2026_lm_0019','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0019','c339_2026_norm_0019').
legal_moment_bearer('c339_2026_lm_0019','c339_2026_provider').
legal_moment_action('c339_2026_lm_0019','restrict_confidential_information_access_to_assigned_staff').
legal_moment_condition('c339_2026_lm_0019','if_accessed').
legal_moment_part_of_agreement('c339_2026_lm_0019','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',118,'13.cap.c)','c) informar imediatamente à Parte Divulgadora qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações da Parte Divulgadora para remediar a violação. A Parte Receptora será responsável exclusivamente pelos danos diretos comprovados decorrentes do uso ou apropriação indevida das Informações Sigilosas;').
contract_source_location('doc_ocs_339_2026',118,[12]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0118','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – c)','c) informar imediatamente à Parte Divulgadora qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações da Parte Divulgadora para remediar a violação. A Parte Receptora será responsável exclusivamente pelos danos diretos comprovados decorrentes do uso ou apropriação indevida das Informações Sigilosas;').
clause_of('c339_2026_body_0118','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0118','doc_ocs_339_2026',paragraphs([118])).
contract_provenance_page('c339_2026_body_0118','doc_ocs_339_2026',pages([12])).
contract_source_unit('doc_ocs_339_2026',119,'13.cap.IV','IV. entregar à Parte Divulgadora, ao término da vigência deste Contrato, todo e qualquer material de propriedade da Parte Divulgadora, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer Informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_339_2026',119,[12,13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0119','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – IV','IV. entregar à Parte Divulgadora, ao término da vigência deste Contrato, todo e qualquer material de propriedade da Parte Divulgadora, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer Informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c339_2026_body_0119','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0119','doc_ocs_339_2026',paragraphs([119])).
contract_provenance_page('c339_2026_body_0119','doc_ocs_339_2026',pages([12,13])).
contract_source_unit('doc_ocs_339_2026',120,'13.cap.V','V. a parte Receptora deve apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão Informações Sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_339_2026',120,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0120','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V','V. a parte Receptora deve apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão Informações Sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c339_2026_body_0120','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0120','doc_ocs_339_2026',paragraphs([120])).
contract_provenance_page('c339_2026_body_0120','doc_ocs_339_2026',pages([13])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0020','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – V','V. a parte Receptora deve apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão Informações Sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c339_2026_norm_0020','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0020','doc_ocs_339_2026',paragraphs([120])).
contract_provenance_page('c339_2026_norm_0020','doc_ocs_339_2026',pages([13])).
document_unit_parent('c339_2026_norm_0020','c339_2026_body_0120').
action_type('submit_professionals_signed_confidentiality_terms').
action_label('submit_professionals_signed_confidentiality_terms','submit professionals signed confidentiality terms').
contract_legal_relation('c339_2026_norm_0020','duty_to_act','c339_2026_provider','submit_professionals_signed_confidentiality_terms','before_service_start_and_if_new_professional','general').
contract_action_target('c339_2026_norm_0020','submit_professionals_signed_confidentiality_terms','professional_confidentiality_terms').
instance_of('c339_2026_lm_0020','duty_to_act').
instance_of('c339_2026_lm_0020','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0020','c339_2026_norm_0020').
legal_moment_bearer('c339_2026_lm_0020','c339_2026_provider').
legal_moment_action('c339_2026_lm_0020','submit_professionals_signed_confidentiality_terms').
legal_moment_condition('c339_2026_lm_0020','before_service_start_and_if_new_professional').
legal_moment_part_of_agreement('c339_2026_lm_0020','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',121,'13.cap.VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_339_2026',121,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0121','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c339_2026_body_0121','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0121','doc_ocs_339_2026',paragraphs([121])).
contract_provenance_page('c339_2026_body_0121','doc_ocs_339_2026',pages([13])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0021','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES – cap – VI','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c339_2026_norm_0021','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0021','doc_ocs_339_2026',paragraphs([121])).
contract_provenance_page('c339_2026_norm_0021','doc_ocs_339_2026',pages([13])).
document_unit_parent('c339_2026_norm_0021','c339_2026_body_0121').
action_type('comply_with_signed_representative_confidentiality_term').
action_label('comply_with_signed_representative_confidentiality_term','comply with signed representative confidentiality term').
contract_legal_relation('c339_2026_norm_0021','duty_to_act','c339_2026_provider','comply_with_signed_representative_confidentiality_term','none','general').
contract_action_target('c339_2026_norm_0021','comply_with_signed_representative_confidentiality_term','representative_confidentiality_term').
instance_of('c339_2026_lm_0021','duty_to_act').
instance_of('c339_2026_lm_0021','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0021','c339_2026_norm_0021').
legal_moment_bearer('c339_2026_lm_0021','c339_2026_provider').
legal_moment_action('c339_2026_lm_0021','comply_with_signed_representative_confidentiality_term').
legal_moment_condition('c339_2026_lm_0021','none').
legal_moment_part_of_agreement('c339_2026_lm_0021','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0021','duty_to_act','c339_2026_provider','comply_with_signed_representative_confidentiality_term').
contract_source_unit('doc_ocs_339_2026',122,'14.cap','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_339_2026',122,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0122','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c339_2026_body_0122','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0122','doc_ocs_339_2026',paragraphs([122])).
contract_provenance_page('c339_2026_body_0122','doc_ocs_339_2026',pages([13])).
contract_source_unit('doc_ocs_339_2026',123,'14.cap.I','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_339_2026',123,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0123','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – I','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c339_2026_body_0123','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0123','doc_ocs_339_2026',paragraphs([123])).
contract_provenance_page('c339_2026_body_0123','doc_ocs_339_2026',pages([13])).
contract_source_unit('doc_ocs_339_2026',124,'14.cap.II','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_339_2026',124,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0124','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – II','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c339_2026_body_0124','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0124','doc_ocs_339_2026',paragraphs([124])).
contract_provenance_page('c339_2026_body_0124','doc_ocs_339_2026',pages([13])).
contract_source_unit('doc_ocs_339_2026',125,'14.cap.III','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_339_2026',125,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0125','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – III','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c339_2026_body_0125','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0125','doc_ocs_339_2026',paragraphs([125])).
contract_provenance_page('c339_2026_body_0125','doc_ocs_339_2026',pages([13])).
contract_source_unit('doc_ocs_339_2026',126,'14.cap.IV','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_339_2026',126,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IV','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c339_2026_body_0126','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0126','doc_ocs_339_2026',paragraphs([126])).
contract_provenance_page('c339_2026_body_0126','doc_ocs_339_2026',pages([13])).
contract_source_unit('doc_ocs_339_2026',127,'14.cap.V','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_339_2026',127,[13]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – V','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c339_2026_body_0127','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0127','doc_ocs_339_2026',paragraphs([127])).
contract_provenance_page('c339_2026_body_0127','doc_ocs_339_2026',pages([13])).
contract_source_unit('doc_ocs_339_2026',128,'14.cap.VI','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_339_2026',128,[13,14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VI','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c339_2026_body_0128','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0128','doc_ocs_339_2026',paragraphs([128])).
contract_provenance_page('c339_2026_body_0128','doc_ocs_339_2026',pages([13,14])).
contract_source_unit('doc_ocs_339_2026',129,'14.cap.VII','VII.No que for aplicável, os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_339_2026',129,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VII','VII.No que for aplicável, os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c339_2026_body_0129','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0129','doc_ocs_339_2026',paragraphs([129])).
contract_provenance_page('c339_2026_body_0129','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',130,'14.cap.VIII','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_339_2026',130,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – VIII','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c339_2026_body_0130','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0130','doc_ocs_339_2026',paragraphs([130])).
contract_provenance_page('c339_2026_body_0130','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',131,'14.cap.IX','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_339_2026',131,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – IX','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c339_2026_body_0131','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0131','doc_ocs_339_2026',paragraphs([131])).
contract_provenance_page('c339_2026_body_0131','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',132,'14.cap.X','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_339_2026',132,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – X','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c339_2026_body_0132','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0132','doc_ocs_339_2026',paragraphs([132])).
contract_provenance_page('c339_2026_body_0132','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',133,'14.cap.XI','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_339_2026',133,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XI','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c339_2026_body_0133','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0133','doc_ocs_339_2026',paragraphs([133])).
contract_provenance_page('c339_2026_body_0133','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',134,'14.cap.XII','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_339_2026',134,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XII','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c339_2026_body_0134','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0134','doc_ocs_339_2026',paragraphs([134])).
contract_provenance_page('c339_2026_body_0134','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',135,'14.cap.XIII','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_339_2026',135,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0135','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIII','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c339_2026_body_0135','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0135','doc_ocs_339_2026',paragraphs([135])).
contract_provenance_page('c339_2026_body_0135','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',136,'14.cap.XIV','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_339_2026',136,[14]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – cap – XIV','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c339_2026_body_0136','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0136','doc_ocs_339_2026',paragraphs([136])).
contract_provenance_page('c339_2026_body_0136','doc_ocs_339_2026',pages([14])).
contract_source_unit('doc_ocs_339_2026',137,'14.Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_339_2026',137,[15]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c339_2026_body_0137','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0137','doc_ocs_339_2026',paragraphs([137])).
contract_provenance_page('c339_2026_body_0137','doc_ocs_339_2026',pages([15])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0022','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Primeiro','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c339_2026_norm_0022','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0022','doc_ocs_339_2026',paragraphs([137])).
contract_provenance_page('c339_2026_norm_0022','doc_ocs_339_2026',pages([15])).
document_unit_parent('c339_2026_norm_0022','c339_2026_body_0137').
action_type('comply_with_processor_obligations').
action_label('comply_with_processor_obligations','comply with processor obligations').
contract_legal_relation('c339_2026_norm_0022','duty_to_act','c339_2026_provider','comply_with_processor_obligations','if_processing_occurs','general').
contract_action_target('c339_2026_norm_0022','comply_with_processor_obligations','personal_data').
instance_of('c339_2026_lm_0022','duty_to_act').
instance_of('c339_2026_lm_0022','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0022','c339_2026_norm_0022').
legal_moment_bearer('c339_2026_lm_0022','c339_2026_provider').
legal_moment_action('c339_2026_lm_0022','comply_with_processor_obligations').
legal_moment_condition('c339_2026_lm_0022','if_processing_occurs').
legal_moment_part_of_agreement('c339_2026_lm_0022','contrato_ocs_339_2026').
contract_source_unit('doc_ocs_339_2026',138,'14.Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_339_2026',138,[15]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Segundo','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c339_2026_body_0138','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0138','doc_ocs_339_2026',paragraphs([138])).
contract_provenance_page('c339_2026_body_0138','doc_ocs_339_2026',pages([15])).
contract_source_unit('doc_ocs_339_2026',139,'14.Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_339_2026',139,[15]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Terceiro','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c339_2026_body_0139','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0139','doc_ocs_339_2026',paragraphs([139])).
contract_provenance_page('c339_2026_body_0139','doc_ocs_339_2026',pages([15])).
contract_source_unit('doc_ocs_339_2026',140,'14.Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_339_2026',140,[15]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quarto','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c339_2026_body_0140','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0140','doc_ocs_339_2026',paragraphs([140])).
contract_provenance_page('c339_2026_body_0140','doc_ocs_339_2026',pages([15])).
contract_source_unit('doc_ocs_339_2026',141,'14.Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_339_2026',141,[15]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Quinto','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c339_2026_body_0141','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0141','doc_ocs_339_2026',paragraphs([141])).
contract_provenance_page('c339_2026_body_0141','doc_ocs_339_2026',pages([15])).
contract_source_unit('doc_ocs_339_2026',142,'14.Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_339_2026',142,[15]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sexto','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c339_2026_body_0142','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0142','doc_ocs_339_2026',paragraphs([142])).
contract_provenance_page('c339_2026_body_0142','doc_ocs_339_2026',pages([15])).
contract_source_unit('doc_ocs_339_2026',143,'14.Parágrafo Sétimo','Parágrafo Sétimo A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_339_2026',143,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS – Parágrafo Sétimo','Parágrafo Sétimo A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c339_2026_body_0143','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0143','doc_ocs_339_2026',paragraphs([143])).
contract_provenance_page('c339_2026_body_0143','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',144,'15.cap','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_339_2026',144,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0144','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c339_2026_body_0144','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0144','doc_ocs_339_2026',paragraphs([144])).
contract_provenance_page('c339_2026_body_0144','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',145,'15.cap.I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_339_2026',145,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0145','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – I','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c339_2026_body_0145','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0145','doc_ocs_339_2026',paragraphs([145])).
contract_provenance_page('c339_2026_body_0145','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',146,'15.cap.II','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_339_2026',146,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0146','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – II','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c339_2026_body_0146','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0146','doc_ocs_339_2026',paragraphs([146])).
contract_provenance_page('c339_2026_body_0146','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',147,'15.cap.III','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, o empregado Daniel da Cunha Schmidt;').
contract_source_location('doc_ocs_339_2026',147,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0147','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – III','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, o empregado Daniel da Cunha Schmidt;').
clause_of('c339_2026_body_0147','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0147','doc_ocs_339_2026',paragraphs([147])).
contract_provenance_page('c339_2026_body_0147','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',148,'15.cap.IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_339_2026',148,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0148','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IV','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c339_2026_body_0148','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0148','doc_ocs_339_2026',paragraphs([148])).
contract_provenance_page('c339_2026_body_0148','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',149,'15.cap.V','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_339_2026',149,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0149','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – V','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c339_2026_body_0149','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0149','doc_ocs_339_2026',paragraphs([149])).
contract_provenance_page('c339_2026_body_0149','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',150,'15.cap.VI','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_339_2026',150,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0150','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VI','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c339_2026_body_0150','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0150','doc_ocs_339_2026',paragraphs([150])).
contract_provenance_page('c339_2026_body_0150','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',151,'15.cap.VII','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_339_2026',151,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0151','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VII','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c339_2026_body_0151','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0151','doc_ocs_339_2026',paragraphs([151])).
contract_provenance_page('c339_2026_body_0151','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',152,'15.cap.VIII','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_339_2026',152,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0152','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – VIII','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c339_2026_body_0152','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0152','doc_ocs_339_2026',paragraphs([152])).
contract_provenance_page('c339_2026_body_0152','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',153,'15.cap.IX','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_339_2026',153,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0153','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – IX','IX. comunicar ao CONTRATADO, por escrito:').
clause_of('c339_2026_body_0153','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0153','doc_ocs_339_2026',paragraphs([153])).
contract_provenance_page('c339_2026_body_0153','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',154,'15.cap.a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_339_2026',154,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0154','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c339_2026_body_0154','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0154','doc_ocs_339_2026',paragraphs([154])).
contract_provenance_page('c339_2026_body_0154','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',155,'15.cap.b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_339_2026',155,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0155','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c339_2026_body_0155','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0155','doc_ocs_339_2026',paragraphs([155])).
contract_provenance_page('c339_2026_body_0155','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',156,'15.cap.c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_339_2026',156,[16]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0156','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES – cap – c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c339_2026_body_0156','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0156','doc_ocs_339_2026',paragraphs([156])).
contract_provenance_page('c339_2026_body_0156','doc_ocs_339_2026',pages([16])).
contract_source_unit('doc_ocs_339_2026',157,'16.cap','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location('doc_ocs_339_2026',157,[17]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0157','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of('c339_2026_body_0157','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0157','doc_ocs_339_2026',paragraphs([157])).
contract_provenance_page('c339_2026_body_0157','doc_ocs_339_2026',pages([17])).
contract_source_unit('doc_ocs_339_2026',158,'16.Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_339_2026',158,[17]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0158','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Primeiro','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c339_2026_body_0158','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0158','doc_ocs_339_2026',paragraphs([158])).
contract_provenance_page('c339_2026_body_0158','doc_ocs_339_2026',pages([17])).
contract_source_unit('doc_ocs_339_2026',159,'16.Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_339_2026',159,[17]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0159','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA – Parágrafo Segundo','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c339_2026_body_0159','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0159','doc_ocs_339_2026',paragraphs([159])).
contract_provenance_page('c339_2026_body_0159','doc_ocs_339_2026',pages([17])).
contract_source_unit('doc_ocs_339_2026',160,'17.cap','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_339_2026',160,[17]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0160','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c339_2026_body_0160','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0160','doc_ocs_339_2026',paragraphs([160])).
contract_provenance_page('c339_2026_body_0160','doc_ocs_339_2026',pages([17])).
contract_source_unit('doc_ocs_339_2026',161,'17.Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_339_2026',161,[17]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0161','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c339_2026_body_0161','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0161','doc_ocs_339_2026',paragraphs([161])).
contract_provenance_page('c339_2026_body_0161','doc_ocs_339_2026',pages([17])).
contract_source_unit('doc_ocs_339_2026',162,'17.Parágrafo Primeiro.I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_339_2026',162,[17]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0162','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – I','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c339_2026_body_0162','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0162','doc_ocs_339_2026',paragraphs([162])).
contract_provenance_page('c339_2026_body_0162','doc_ocs_339_2026',pages([17])).
contract_source_unit('doc_ocs_339_2026',163,'17.Parágrafo Primeiro.II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_339_2026',163,[17]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0163','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Primeiro – II','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c339_2026_body_0163','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0163','doc_ocs_339_2026',paragraphs([163])).
contract_provenance_page('c339_2026_body_0163','doc_ocs_339_2026',pages([17])).
contract_source_unit('doc_ocs_339_2026',164,'17.Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_339_2026',164,[17,18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0164','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Segundo','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c339_2026_body_0164','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0164','doc_ocs_339_2026',paragraphs([164])).
contract_provenance_page('c339_2026_body_0164','doc_ocs_339_2026',pages([17,18])).
contract_source_unit('doc_ocs_339_2026',165,'17.Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_339_2026',165,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0165','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c339_2026_body_0165','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0165','doc_ocs_339_2026',paragraphs([165])).
contract_provenance_page('c339_2026_body_0165','doc_ocs_339_2026',pages([18])).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0023','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, – Parágrafo Terceiro','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c339_2026_norm_0023','contrato_ocs_339_2026').
contract_provenance('c339_2026_norm_0023','doc_ocs_339_2026',paragraphs([165])).
contract_provenance_page('c339_2026_norm_0023','doc_ocs_339_2026',pages([18])).
document_unit_parent('c339_2026_norm_0023','c339_2026_body_0165').
action_type('subcontract_contract_execution').
action_label('subcontract_contract_execution','subcontract contract execution').
contract_legal_relation('c339_2026_norm_0023','duty_to_omit','c339_2026_provider','subcontract_contract_execution','none','general').
contract_action_target('c339_2026_norm_0023','subcontract_contract_execution','contracted_scope').
instance_of('c339_2026_lm_0023','duty_to_omit').
instance_of('c339_2026_lm_0023','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0023','c339_2026_norm_0023').
legal_moment_bearer('c339_2026_lm_0023','c339_2026_provider').
legal_moment_action('c339_2026_lm_0023','subcontract_contract_execution').
legal_moment_condition('c339_2026_lm_0023','none').
legal_moment_part_of_agreement('c339_2026_lm_0023','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0023','duty_to_omit','c339_2026_provider','subcontract_contract_execution').
contract_source_unit('doc_ocs_339_2026',166,'18.cap','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, sem motivo justificado, e desde que o CONTRATADO tenha sido previamente notificado e não tenha sanado a falha no prazo concedido, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_339_2026',166,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, sem motivo justificado, e desde que o CONTRATADO tenha sido previamente notificado e não tenha sanado a falha no prazo concedido, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c339_2026_body_0166','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0166','doc_ocs_339_2026',paragraphs([166])).
contract_provenance_page('c339_2026_body_0166','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',167,'18.cap.I','I. advertência;').
contract_source_location('doc_ocs_339_2026',167,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – I','I. advertência;').
clause_of('c339_2026_body_0167','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0167','doc_ocs_339_2026',paragraphs([167])).
contract_provenance_page('c339_2026_body_0167','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',168,'18.cap.II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_339_2026',168,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – II','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c339_2026_body_0168','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0168','doc_ocs_339_2026',paragraphs([168])).
contract_provenance_page('c339_2026_body_0168','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',169,'18.cap.III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_339_2026',169,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – cap – III','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c339_2026_body_0169','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0169','doc_ocs_339_2026',paragraphs([169])).
contract_provenance_page('c339_2026_body_0169','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',170,'18.Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_339_2026',170,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0170','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Primeiro','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c339_2026_body_0170','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0170','doc_ocs_339_2026',paragraphs([170])).
contract_provenance_page('c339_2026_body_0170','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',171,'18.Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_339_2026',171,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0171','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Segundo','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c339_2026_body_0171','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0171','doc_ocs_339_2026',paragraphs([171])).
contract_provenance_page('c339_2026_body_0171','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',172,'18.Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_339_2026',172,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0172','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Terceiro','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c339_2026_body_0172','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0172','doc_ocs_339_2026',paragraphs([172])).
contract_provenance_page('c339_2026_body_0172','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',173,'18.Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada a 10% (dez por cento) do valor global do contrato.').
contract_source_location('doc_ocs_339_2026',173,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0173','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quarto','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada a 10% (dez por cento) do valor global do contrato.').
clause_of('c339_2026_body_0173','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0173','doc_ocs_339_2026',paragraphs([173])).
contract_provenance_page('c339_2026_body_0173','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',174,'18.Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_339_2026',174,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0174','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Quinto','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c339_2026_body_0174','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0174','doc_ocs_339_2026',paragraphs([174])).
contract_provenance_page('c339_2026_body_0174','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',175,'18.Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_339_2026',175,[18]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0175','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sexto','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c339_2026_body_0175','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0175','doc_ocs_339_2026',paragraphs([175])).
contract_provenance_page('c339_2026_body_0175','doc_ocs_339_2026',pages([18])).
contract_source_unit('doc_ocs_339_2026',176,'18.Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_339_2026',176,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0176','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Sétimo','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c339_2026_body_0176','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0176','doc_ocs_339_2026',paragraphs([176])).
contract_provenance_page('c339_2026_body_0176','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',177,'18.Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_339_2026',177,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0177','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c339_2026_body_0177','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0177','doc_ocs_339_2026',paragraphs([177])).
contract_provenance_page('c339_2026_body_0177','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',178,'18.Parágrafo Oitavo.I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_339_2026',178,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0178','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – I','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c339_2026_body_0178','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0178','doc_ocs_339_2026',paragraphs([178])).
contract_provenance_page('c339_2026_body_0178','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',179,'18.Parágrafo Oitavo.II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_339_2026',179,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – II','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c339_2026_body_0179','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0179','doc_ocs_339_2026',paragraphs([179])).
contract_provenance_page('c339_2026_body_0179','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',180,'18.Parágrafo Oitavo.III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_339_2026',180,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Oitavo – III','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c339_2026_body_0180','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0180','doc_ocs_339_2026',paragraphs([180])).
contract_provenance_page('c339_2026_body_0180','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',181,'18.Parágrafo Nono','Parágrafo Nono As penalidades previstas neste Contrato somente poderão ser aplicadas mediante comprovação do dolo ou da culpa da CONTRATADA pela inexecução contratual, mediante processo administrativo em que sejam assegurados o contraditório e a ampla defesa, nos termos do art. 83 da Lei nº 13.303/2016.').
contract_source_location('doc_ocs_339_2026',181,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES – Parágrafo Nono','Parágrafo Nono As penalidades previstas neste Contrato somente poderão ser aplicadas mediante comprovação do dolo ou da culpa da CONTRATADA pela inexecução contratual, mediante processo administrativo em que sejam assegurados o contraditório e a ampla defesa, nos termos do art. 83 da Lei nº 13.303/2016.').
clause_of('c339_2026_body_0181','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0181','doc_ocs_339_2026',paragraphs([181])).
contract_provenance_page('c339_2026_body_0181','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',182,'19.cap','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_339_2026',182,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0182','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c339_2026_body_0182','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0182','doc_ocs_339_2026',paragraphs([182])).
contract_provenance_page('c339_2026_body_0182','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',183,'19.cap.I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_339_2026',183,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0183','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – I','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c339_2026_body_0183','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0183','doc_ocs_339_2026',paragraphs([183])).
contract_provenance_page('c339_2026_body_0183','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',184,'19.cap.II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_339_2026',184,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0184','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – cap – II','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c339_2026_body_0184','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0184','doc_ocs_339_2026',paragraphs([184])).
contract_provenance_page('c339_2026_body_0184','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',185,'19.Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_339_2026',185,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0185','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Primeiro','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c339_2026_body_0185','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0185','doc_ocs_339_2026',paragraphs([185])).
contract_provenance_page('c339_2026_body_0185','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',186,'19.Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_339_2026',186,[19]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0186','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Segundo','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c339_2026_body_0186','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0186','doc_ocs_339_2026',paragraphs([186])).
contract_provenance_page('c339_2026_body_0186','doc_ocs_339_2026',pages([19])).
contract_source_unit('doc_ocs_339_2026',187,'19.Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_339_2026',187,[19,20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0187','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS – Parágrafo Terceiro','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c339_2026_body_0187','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0187','doc_ocs_339_2026',paragraphs([187])).
contract_provenance_page('c339_2026_body_0187','doc_ocs_339_2026',pages([19,20])).
contract_source_unit('doc_ocs_339_2026',188,'20.cap','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_339_2026',188,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c339_2026_body_0188','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0188','doc_ocs_339_2026',paragraphs([188])).
contract_provenance_page('c339_2026_body_0188','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',189,'20.cap.I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_339_2026',189,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – I','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c339_2026_body_0189','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0189','doc_ocs_339_2026',paragraphs([189])).
contract_provenance_page('c339_2026_body_0189','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',190,'20.cap.II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_339_2026',190,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – II','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c339_2026_body_0190','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0190','doc_ocs_339_2026',paragraphs([190])).
contract_provenance_page('c339_2026_body_0190','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',191,'20.cap.III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais, hipótese em que ficará o BNDES obrigado a ressarcir os custos já dispendidos e comprovados pelo CONTRATADO a título de desmobilização;').
contract_source_location('doc_ocs_339_2026',191,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – III','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais, hipótese em que ficará o BNDES obrigado a ressarcir os custos já dispendidos e comprovados pelo CONTRATADO a título de desmobilização;').
clause_of('c339_2026_body_0191','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0191','doc_ocs_339_2026',paragraphs([191])).
contract_provenance_page('c339_2026_body_0191','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',192,'20.cap.IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_339_2026',192,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IV','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c339_2026_body_0192','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0192','doc_ocs_339_2026',paragraphs([192])).
contract_provenance_page('c339_2026_body_0192','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',193,'20.cap.V','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_339_2026',193,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0193','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – V','V. quando for decretada a falência do CONTRATADO;').
clause_of('c339_2026_body_0193','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0193','doc_ocs_339_2026',paragraphs([193])).
contract_provenance_page('c339_2026_body_0193','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',194,'20.cap.VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação e não tenha providenciado sua atualização em prazo razoável após notificação por escrito por parte do BNDES;').
contract_source_location('doc_ocs_339_2026',194,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0194','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VI','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação e não tenha providenciado sua atualização em prazo razoável após notificação por escrito por parte do BNDES;').
clause_of('c339_2026_body_0194','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0194','doc_ocs_339_2026',paragraphs([194])).
contract_provenance_page('c339_2026_body_0194','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',195,'20.cap.VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_339_2026',195,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0195','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VII','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c339_2026_body_0195','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0195','doc_ocs_339_2026',paragraphs([195])).
contract_provenance_page('c339_2026_body_0195','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',196,'20.cap.VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal, e enquanto perdurarem seus efeitos, desde que a declaração alcance e impeça a contratação com o BNDES;').
contract_source_location('doc_ocs_339_2026',196,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0196','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – VIII','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal, e enquanto perdurarem seus efeitos, desde que a declaração alcance e impeça a contratação com o BNDES;').
clause_of('c339_2026_body_0196','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0196','doc_ocs_339_2026',paragraphs([196])).
contract_provenance_page('c339_2026_body_0196','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',197,'20.cap.IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_339_2026',197,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0197','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – IX','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c339_2026_body_0197','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0197','doc_ocs_339_2026',paragraphs([197])).
contract_provenance_page('c339_2026_body_0197','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',198,'20.cap.X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_339_2026',198,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0198','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – X','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c339_2026_body_0198','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0198','doc_ocs_339_2026',paragraphs([198])).
contract_provenance_page('c339_2026_body_0198','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',199,'20.cap.XI','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_339_2026',199,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0199','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XI','XI. em razão da dissolução do CONTRATADO;').
clause_of('c339_2026_body_0199','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0199','doc_ocs_339_2026',paragraphs([199])).
contract_provenance_page('c339_2026_body_0199','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',200,'20.cap.XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
contract_source_location('doc_ocs_339_2026',200,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – cap – XII','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
clause_of('c339_2026_body_0200','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0200','doc_ocs_339_2026',paragraphs([200])).
contract_provenance_page('c339_2026_body_0200','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',201,'20.Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_339_2026',201,[20]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Primeiro','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c339_2026_body_0201','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0201','doc_ocs_339_2026',paragraphs([201])).
contract_provenance_page('c339_2026_body_0201','doc_ocs_339_2026',pages([20])).
contract_source_unit('doc_ocs_339_2026',202,'20.Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_339_2026',202,[21]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO – Parágrafo Segundo','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c339_2026_body_0202','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0202','doc_ocs_339_2026',paragraphs([202])).
contract_provenance_page('c339_2026_body_0202','doc_ocs_339_2026',pages([21])).
contract_source_unit('doc_ocs_339_2026',203,'21.cap','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_339_2026',203,[21]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0203','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c339_2026_body_0203','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0203','doc_ocs_339_2026',paragraphs([203])).
contract_provenance_page('c339_2026_body_0203','doc_ocs_339_2026',pages([21])).
contract_source_unit('doc_ocs_339_2026',204,'21.Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_339_2026',204,[21]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0204','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Primeiro','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c339_2026_body_0204','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0204','doc_ocs_339_2026',paragraphs([204])).
contract_provenance_page('c339_2026_body_0204','doc_ocs_339_2026',pages([21])).
contract_source_unit('doc_ocs_339_2026',205,'21.Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_339_2026',205,[21]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0205','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS – Parágrafo Segundo','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c339_2026_body_0205','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0205','doc_ocs_339_2026',paragraphs([205])).
contract_provenance_page('c339_2026_body_0205','doc_ocs_339_2026',pages([21])).
contract_source_unit('doc_ocs_339_2026',206,'22.cap','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA Testemunhas: _________________________________ _________________________________').
contract_source_location('doc_ocs_339_2026',206,[21]).
contract_clause('contrato_ocs_339_2026','c339_2026_body_0206','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Juliane Fonseca e Silva, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA Testemunhas: _________________________________ _________________________________').
clause_of('c339_2026_body_0206','contrato_ocs_339_2026').
contract_provenance('c339_2026_body_0206','doc_ocs_339_2026',paragraphs([206])).
contract_provenance_page('c339_2026_body_0206','doc_ocs_339_2026',pages([21])).
et_document_link('et_ocs_339_2026','contrato_ocs_339_2026','c339_2026_body_0002').
et_source_paragraph('et_ocs_339_2026',1,'ANEXO | — ESPECIFICAGOES TECNICAS').
et_source_item('et_ocs_339_2026',1,'preamble').
et_source_location('et_ocs_339_2026',1,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0001','Anexo I – título','ANEXO | — ESPECIFICAGOES TECNICAS').
clause_of('c339_2026_et_0001','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0001','et_ocs_339_2026',paragraphs([1])).
et_provenance_page('c339_2026_et_0001','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',1,'z_os_2_5_support_extension','documented_item','ANEXO | — ESPECIFICAGOES TECNICAS').
et_source_paragraph('et_ocs_339_2026',2,'1. OBJETO').
et_source_item('et_ocs_339_2026',2,'1').
et_source_location('et_ocs_339_2026',2,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0002','Anexo I – item 1','1. OBJETO').
clause_of('c339_2026_et_0002','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0002','et_ocs_339_2026',paragraphs([2])).
et_provenance_page('c339_2026_et_0002','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',2,'z_os_2_5_support_extension','documented_item','1. OBJETO').
et_source_paragraph('et_ocs_339_2026',3,'1.1. Contratagao do servico de extensdo de suporte para o software z/OS V2.5 e seus componentes, instalados nos Mainframes do BNDES.').
et_source_item('et_ocs_339_2026',3,'1.1').
et_source_location('et_ocs_339_2026',3,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0003','Anexo I – item 1.1','1.1. Contratagao do servico de extensdo de suporte para o software z/OS V2.5 e seus componentes, instalados nos Mainframes do BNDES.').
clause_of('c339_2026_et_0003','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0003','et_ocs_339_2026',paragraphs([3])).
et_provenance_page('c339_2026_et_0003','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',3,'z_os_2_5_support_extension','documented_item','1.1. Contratagao do servico de extensdo de suporte para o software z/OS V2.5 e seus componentes, instalados nos Mainframes do BNDES.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0024','Anexo I – item 1.1','1.1. Contratagao do servico de extensdo de suporte para o software z/OS V2.5 e seus componentes, instalados nos Mainframes do BNDES.').
clause_of('c339_2026_norm_0024','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0024','et_ocs_339_2026',paragraphs([3])).
et_provenance_page('c339_2026_norm_0024','et_ocs_339_2026',pages([22])).
document_unit_parent('c339_2026_norm_0024','c339_2026_et_0003').
et_legal_relation('c339_2026_norm_0024','duty_to_act','c339_2026_provider','provide_technical_support','none','general').
et_action_target('c339_2026_norm_0024','provide_technical_support','customer_systems').
et_clause_scope('c339_2026_norm_0024','general').
instance_of('c339_2026_lm_0024','duty_to_act').
instance_of('c339_2026_lm_0024','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0024','c339_2026_norm_0024').
legal_moment_bearer('c339_2026_lm_0024','c339_2026_provider').
legal_moment_action('c339_2026_lm_0024','provide_technical_support').
legal_moment_condition('c339_2026_lm_0024','none').
legal_moment_part_of_agreement('c339_2026_lm_0024','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0024','duty_to_act','c339_2026_provider','provide_technical_support').
et_source_paragraph('et_ocs_339_2026',4,'2. DESCRICAO DO OBJETO').
et_source_item('et_ocs_339_2026',4,'2').
et_source_location('et_ocs_339_2026',4,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0004','Anexo I – item 2','2. DESCRICAO DO OBJETO').
clause_of('c339_2026_et_0004','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0004','et_ocs_339_2026',paragraphs([4])).
et_provenance_page('c339_2026_et_0004','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',4,'z_os_2_5_support_extension','documented_item','2. DESCRICAO DO OBJETO').
et_source_paragraph('et_ocs_339_2026',5,'2.1. SERVICOS DE EXTENSAO DE SUPORTE AO Z/OS 2.5').
et_source_item('et_ocs_339_2026',5,'2.1').
et_source_location('et_ocs_339_2026',5,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0005','Anexo I – item 2.1','2.1. SERVICOS DE EXTENSAO DE SUPORTE AO Z/OS 2.5').
clause_of('c339_2026_et_0005','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0005','et_ocs_339_2026',paragraphs([5])).
et_provenance_page('c339_2026_et_0005','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',5,'z_os_2_5_support_extension','documented_item','2.1. SERVICOS DE EXTENSAO DE SUPORTE AO Z/OS 2.5').
et_source_paragraph('et_ocs_339_2026',6,'2.1.1. O servigo de suporte tera como base a capacidade de processamento do Mainframe principal, que é de 142 MSU, e do Mainframe do Data Center alternativo, que opera no modo de Capacity Backup (CBU).').
et_source_item('et_ocs_339_2026',6,'2.1.1').
et_source_location('et_ocs_339_2026',6,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0006','Anexo I – item 2.1.1','2.1.1. O servigo de suporte tera como base a capacidade de processamento do Mainframe principal, que é de 142 MSU, e do Mainframe do Data Center alternativo, que opera no modo de Capacity Backup (CBU).').
clause_of('c339_2026_et_0006','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0006','et_ocs_339_2026',paragraphs([6])).
et_provenance_page('c339_2026_et_0006','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',6,'z_os_2_5_support_extension','documented_item','2.1.1. O servigo de suporte tera como base a capacidade de processamento do Mainframe principal, que é de 142 MSU, e do Mainframe do Data Center alternativo, que opera no modo de Capacity Backup (CBU).').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0025','Anexo I – item 2.1.1','2.1.1. O servigo de suporte tera como base a capacidade de processamento do Mainframe principal, que é de 142 MSU, e do Mainframe do Data Center alternativo, que opera no modo de Capacity Backup (CBU).').
clause_of('c339_2026_norm_0025','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0025','et_ocs_339_2026',paragraphs([6])).
et_provenance_page('c339_2026_norm_0025','et_ocs_339_2026',pages([22])).
document_unit_parent('c339_2026_norm_0025','c339_2026_et_0006').
action_type('support_mainframe_operating_system').
action_label('support_mainframe_operating_system','support mainframe operating system').
et_legal_relation('c339_2026_norm_0025','duty_to_act','c339_2026_provider','support_mainframe_operating_system','none','general').
et_action_target('c339_2026_norm_0025','support_mainframe_operating_system','customer_primary_and_backup_mainframes').
et_clause_scope('c339_2026_norm_0025','general').
instance_of('c339_2026_lm_0025','duty_to_act').
instance_of('c339_2026_lm_0025','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0025','c339_2026_norm_0025').
legal_moment_bearer('c339_2026_lm_0025','c339_2026_provider').
legal_moment_action('c339_2026_lm_0025','support_mainframe_operating_system').
legal_moment_condition('c339_2026_lm_0025','none').
legal_moment_part_of_agreement('c339_2026_lm_0025','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0025','duty_to_act','c339_2026_provider','support_mainframe_operating_system').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0026','Anexo I – item 2.1.1','2.1.1. O servigo de suporte tera como base a capacidade de processamento do Mainframe principal, que é de 142 MSU, e do Mainframe do Data Center alternativo, que opera no modo de Capacity Backup (CBU).').
clause_of('c339_2026_norm_0026','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0026','et_ocs_339_2026',paragraphs([6])).
et_provenance_page('c339_2026_norm_0026','et_ocs_339_2026',pages([22])).
document_unit_parent('c339_2026_norm_0026','c339_2026_et_0006').
action_type('support_main_systems').
action_label('support_main_systems','support main systems').
et_legal_relation('c339_2026_norm_0026','duty_to_act','c339_2026_provider','support_main_systems','none','general').
et_action_target('c339_2026_norm_0026','support_main_systems','customer_main_systems').
et_clause_scope('c339_2026_norm_0026','general').
instance_of('c339_2026_lm_0026','duty_to_act').
instance_of('c339_2026_lm_0026','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0026','c339_2026_norm_0026').
legal_moment_bearer('c339_2026_lm_0026','c339_2026_provider').
legal_moment_action('c339_2026_lm_0026','support_main_systems').
legal_moment_condition('c339_2026_lm_0026','none').
legal_moment_part_of_agreement('c339_2026_lm_0026','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0026','duty_to_act','c339_2026_provider','support_main_systems').
et_source_paragraph('et_ocs_339_2026',7,'2.1.2. O servico de extensdo de suporte contempla:').
et_source_item('et_ocs_339_2026',7,'2.1.2').
et_source_location('et_ocs_339_2026',7,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0007','Anexo I – item 2.1.2','2.1.2. O servico de extensdo de suporte contempla:').
clause_of('c339_2026_et_0007','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0007','et_ocs_339_2026',paragraphs([7])).
et_provenance_page('c339_2026_et_0007','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',7,'z_os_2_5_support_extension','documented_item','2.1.2. O servico de extensdo de suporte contempla:').
et_source_paragraph('et_ocs_339_2026',8,'2.1.2.1. Suporte ao uso: Assisténcia remota para perguntas de instrugGes, uso, configurac¢do e documentag¢ao do produto;').
et_source_item('et_ocs_339_2026',8,'2.1.2.1').
et_source_location('et_ocs_339_2026',8,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0008','Anexo I – item 2.1.2.1','2.1.2.1. Suporte ao uso: Assisténcia remota para perguntas de instrugGes, uso, configurac¢do e documentag¢ao do produto;').
clause_of('c339_2026_et_0008','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0008','et_ocs_339_2026',paragraphs([8])).
et_provenance_page('c339_2026_et_0008','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',8,'z_os_2_5_support_extension','documented_item','2.1.2.1. Suporte ao uso: Assisténcia remota para perguntas de instrugGes, uso, configurac¢do e documentag¢ao do produto;').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0027','Anexo I – item 2.1.2.1','2.1.2.1. Suporte ao uso: Assisténcia remota para perguntas de instrugGes, uso, configurac¢do e documentag¢ao do produto;').
clause_of('c339_2026_norm_0027','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0027','et_ocs_339_2026',paragraphs([8])).
et_provenance_page('c339_2026_norm_0027','et_ocs_339_2026',pages([22])).
document_unit_parent('c339_2026_norm_0027','c339_2026_et_0008').
action_type('provide_remote_usage_support').
action_label('provide_remote_usage_support','provide remote usage support').
et_legal_relation('c339_2026_norm_0027','duty_to_act','c339_2026_provider','provide_remote_usage_support','none','general').
et_action_target('c339_2026_norm_0027','provide_remote_usage_support','customer_mainframe_operating_system').
et_clause_scope('c339_2026_norm_0027','general').
instance_of('c339_2026_lm_0027','duty_to_act').
instance_of('c339_2026_lm_0027','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0027','c339_2026_norm_0027').
legal_moment_bearer('c339_2026_lm_0027','c339_2026_provider').
legal_moment_action('c339_2026_lm_0027','provide_remote_usage_support').
legal_moment_condition('c339_2026_lm_0027','none').
legal_moment_part_of_agreement('c339_2026_lm_0027','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0027','duty_to_act','c339_2026_provider','provide_remote_usage_support').
et_source_paragraph('et_ocs_339_2026',9,'2.1.2.2. Suporte a defeitos: Assisténcia remota para defeitos novos e conhecidos.').
et_source_item('et_ocs_339_2026',9,'2.1.2.2').
et_source_location('et_ocs_339_2026',9,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0009','Anexo I – item 2.1.2.2','2.1.2.2. Suporte a defeitos: Assisténcia remota para defeitos novos e conhecidos.').
clause_of('c339_2026_et_0009','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0009','et_ocs_339_2026',paragraphs([9])).
et_provenance_page('c339_2026_et_0009','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',9,'z_os_2_5_support_extension','documented_item','2.1.2.2. Suporte a defeitos: Assisténcia remota para defeitos novos e conhecidos.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0028','Anexo I – item 2.1.2.2','2.1.2.2. Suporte a defeitos: Assisténcia remota para defeitos novos e conhecidos.').
clause_of('c339_2026_norm_0028','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0028','et_ocs_339_2026',paragraphs([9])).
et_provenance_page('c339_2026_norm_0028','et_ocs_339_2026',pages([22])).
document_unit_parent('c339_2026_norm_0028','c339_2026_et_0009').
action_type('provide_remote_defect_support').
action_label('provide_remote_defect_support','provide remote defect support').
et_legal_relation('c339_2026_norm_0028','duty_to_act','c339_2026_provider','provide_remote_defect_support','none','general').
et_action_target('c339_2026_norm_0028','provide_remote_defect_support','customer_mainframe_operating_system').
et_clause_scope('c339_2026_norm_0028','general').
instance_of('c339_2026_lm_0028','duty_to_act').
instance_of('c339_2026_lm_0028','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0028','c339_2026_norm_0028').
legal_moment_bearer('c339_2026_lm_0028','c339_2026_provider').
legal_moment_action('c339_2026_lm_0028','provide_remote_defect_support').
legal_moment_condition('c339_2026_lm_0028','none').
legal_moment_part_of_agreement('c339_2026_lm_0028','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0028','duty_to_act','c339_2026_provider','provide_remote_defect_support').
et_source_paragraph('et_ocs_339_2026',10,'2.1.3. Vigéncia O prazo de vigéncia do contrato sera de 12 meses, a contar da data de sua assinatura ou de 01/10/2026, o que ocorrer por ultimo, podendo ser prorrogado uma vez por igual periodo.').
et_source_item('et_ocs_339_2026',10,'2.1.3').
et_source_location('et_ocs_339_2026',10,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0010','Anexo I – item 2.1.3','2.1.3. Vigéncia O prazo de vigéncia do contrato sera de 12 meses, a contar da data de sua assinatura ou de 01/10/2026, o que ocorrer por ultimo, podendo ser prorrogado uma vez por igual periodo.').
clause_of('c339_2026_et_0010','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0010','et_ocs_339_2026',paragraphs([10])).
et_provenance_page('c339_2026_et_0010','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',10,'z_os_2_5_support_extension','documented_item','2.1.3. Vigéncia O prazo de vigéncia do contrato sera de 12 meses, a contar da data de sua assinatura ou de 01/10/2026, o que ocorrer por ultimo, podendo ser prorrogado uma vez por igual periodo.').
et_source_paragraph('et_ocs_339_2026',11,'3. CONDICOES DE PAGAMENTO').
et_source_item('et_ocs_339_2026',11,'3').
et_source_location('et_ocs_339_2026',11,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0011','Anexo I – item 3','3. CONDICOES DE PAGAMENTO').
clause_of('c339_2026_et_0011','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0011','et_ocs_339_2026',paragraphs([11])).
et_provenance_page('c339_2026_et_0011','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',11,'z_os_2_5_support_extension','documented_item','3. CONDICOES DE PAGAMENTO').
et_source_paragraph('et_ocs_339_2026',12,'3.1. Opagamento referente ao servigo de extensdo de suporte sera realizado a partir do inicio de prestagdo do servigo, que ocorrera com o inicio da vigéncia contratual e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato.').
et_source_item('et_ocs_339_2026',12,'3.1').
et_source_location('et_ocs_339_2026',12,pages([22])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0012','Anexo I – item 3.1','3.1. Opagamento referente ao servigo de extensdo de suporte sera realizado a partir do inicio de prestagdo do servigo, que ocorrera com o inicio da vigéncia contratual e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato.').
clause_of('c339_2026_et_0012','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0012','et_ocs_339_2026',paragraphs([12])).
et_provenance_page('c339_2026_et_0012','et_ocs_339_2026',pages([22])).
et_specification('et_ocs_339_2026',12,'z_os_2_5_support_extension','documented_item','3.1. Opagamento referente ao servigo de extensdo de suporte sera realizado a partir do inicio de prestagdo do servigo, que ocorrera com o inicio da vigéncia contratual e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0029','Anexo I – item 3.1','3.1. Opagamento referente ao servigo de extensdo de suporte sera realizado a partir do inicio de prestagdo do servigo, que ocorrera com o inicio da vigéncia contratual e sera efetuado em até 12 parcelas mensais e sucessivas até o final da vigéncia do contrato.').
clause_of('c339_2026_norm_0029','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0029','et_ocs_339_2026',paragraphs([12])).
et_provenance_page('c339_2026_norm_0029','et_ocs_339_2026',pages([22])).
document_unit_parent('c339_2026_norm_0029','c339_2026_et_0012').
action_type('pay_for_support_in_monthly_installments').
action_label('pay_for_support_in_monthly_installments','pay for support in monthly installments').
et_legal_relation('c339_2026_norm_0029','duty_to_act','c339_2026_customer','pay_for_support_in_monthly_installments','after_service_start','general').
et_action_target('c339_2026_norm_0029','pay_for_support_in_monthly_installments','contract_price').
et_clause_scope('c339_2026_norm_0029','general').
instance_of('c339_2026_lm_0029','duty_to_act').
instance_of('c339_2026_lm_0029','sc_burden_or_lack').
legal_moment_source('c339_2026_lm_0029','c339_2026_norm_0029').
legal_moment_bearer('c339_2026_lm_0029','c339_2026_customer').
legal_moment_action('c339_2026_lm_0029','pay_for_support_in_monthly_installments').
legal_moment_condition('c339_2026_lm_0029','after_service_start').
legal_moment_part_of_agreement('c339_2026_lm_0029','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',13,'3.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcdo dos valores, sera facultado a ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO CONTRATADA emitir novo documento de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_339_2026',13,'3.2').
et_source_location('et_ocs_339_2026',13,pages([22,23])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0013','Anexo I – item 3.2','3.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcdo dos valores, sera facultado a ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO CONTRATADA emitir novo documento de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c339_2026_et_0013','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0013','et_ocs_339_2026',paragraphs([13])).
et_provenance_page('c339_2026_et_0013','et_ocs_339_2026',pages([22,23])).
et_specification('et_ocs_339_2026',13,'z_os_2_5_support_extension','documented_item','3.2. Nocaso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias Uteis, ou ainda as em que, nos casos de serem contestadas pelo BNDES, seja comprovada a correcdo dos valores, sera facultado a ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO CONTRATADA emitir novo documento de cobranca com nova data para pagamento, respeitando o prazo minimo de 10 (dez) dias Uteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_paragraph('et_ocs_339_2026',14,'3.3. Os pagamentos a serem efetuados em favor da CONTRATADA estardo sujeitos, no que couber, as retencGes de tributos, nos termos da legislagdo tributaria e com base nas informag6es prestadas pela CONTRATADA.').
et_source_item('et_ocs_339_2026',14,'3.3').
et_source_location('et_ocs_339_2026',14,pages([23])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0014','Anexo I – item 3.3','3.3. Os pagamentos a serem efetuados em favor da CONTRATADA estardo sujeitos, no que couber, as retencGes de tributos, nos termos da legislagdo tributaria e com base nas informag6es prestadas pela CONTRATADA.').
clause_of('c339_2026_et_0014','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0014','et_ocs_339_2026',paragraphs([14])).
et_provenance_page('c339_2026_et_0014','et_ocs_339_2026',pages([23])).
et_specification('et_ocs_339_2026',14,'z_os_2_5_support_extension','documented_item','3.3. Os pagamentos a serem efetuados em favor da CONTRATADA estardo sujeitos, no que couber, as retencGes de tributos, nos termos da legislagdo tributaria e com base nas informag6es prestadas pela CONTRATADA.').
et_source_paragraph('et_ocs_339_2026',15,'3.4. Além de outras hipdteses previstas em lei ou no contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizacdes apuradas em processo administrativo, bem como qualquer obrigagdo que decorra do descumprimento da legislagdo pela CONTRATADA.').
et_source_item('et_ocs_339_2026',15,'3.4').
et_source_location('et_ocs_339_2026',15,pages([23])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0015','Anexo I – item 3.4','3.4. Além de outras hipdteses previstas em lei ou no contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizacdes apuradas em processo administrativo, bem como qualquer obrigagdo que decorra do descumprimento da legislagdo pela CONTRATADA.').
clause_of('c339_2026_et_0015','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0015','et_ocs_339_2026',paragraphs([15])).
et_provenance_page('c339_2026_et_0015','et_ocs_339_2026',pages([23])).
et_specification('et_ocs_339_2026',15,'z_os_2_5_support_extension','documented_item','3.4. Além de outras hipdteses previstas em lei ou no contrato, o BNDES podera descontar do montante expresso no documento fiscal ou equivalente legal os valores referentes a ajustes de pagamentos, multas e indenizacdes apuradas em processo administrativo, bem como qualquer obrigagdo que decorra do descumprimento da legislagdo pela CONTRATADA.').
et_source_paragraph('et_ocs_339_2026',16,'3.5. As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES.').
et_source_item('et_ocs_339_2026',16,'3.5').
et_source_location('et_ocs_339_2026',16,pages([23])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0016','Anexo I – item 3.5','3.5. As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES.').
clause_of('c339_2026_et_0016','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0016','et_ocs_339_2026',paragraphs([16])).
et_provenance_page('c339_2026_et_0016','et_ocs_339_2026',pages([23])).
et_specification('et_ocs_339_2026',16,'z_os_2_5_support_extension','documented_item','3.5. As faturas serdo analisadas pelo Gestor do contrato ou por membros da Equipe Técnica do BNDES, sob sua supervisdo, cabendo a CONTRATADA, caso sejam encontradas divergéncias, emitir novas faturas com o valor correto ou comprovar a correcdo dos valores contestados pelo BNDES.').
et_source_paragraph('et_ocs_339_2026',17,'3.6. Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipotese, 0 prazo para pagamento iniciar-se-a apos a regularizacdo da situac¢do ou reapresentagao do documento fiscal, ndo acarretando qualquer 6nus para o BNDES. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
et_source_item('et_ocs_339_2026',17,'3.6').
et_source_location('et_ocs_339_2026',17,pages([23])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0017','Anexo I – item 3.6','3.6. Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipotese, 0 prazo para pagamento iniciar-se-a apos a regularizacdo da situac¢do ou reapresentagao do documento fiscal, ndo acarretando qualquer 6nus para o BNDES. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
clause_of('c339_2026_et_0017','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0017','et_ocs_339_2026',paragraphs([17])).
et_provenance_page('c339_2026_et_0017','et_ocs_339_2026',pages([23])).
et_specification('et_ocs_339_2026',17,'z_os_2_5_support_extension','documented_item','3.6. Havendo erro na Nota Fiscal/Fatura ou circunstancia que impeg¢a a liquidagao da despesa, aquela sera devolvida a CONTRATADA e o pagamento ficara pendente até que a mesma providencie as medidas saneadoras. Nesta hipotese, 0 prazo para pagamento iniciar-se-a apos a regularizacdo da situac¢do ou reapresentagao do documento fiscal, ndo acarretando qualquer 6nus para o BNDES. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
et_source_paragraph('et_ocs_339_2026',18,'4. ACORDO DE NIVEL DE SERVICO').
et_source_item('et_ocs_339_2026',18,'4').
et_source_location('et_ocs_339_2026',18,pages([24])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0018','Anexo I – item 4','4. ACORDO DE NIVEL DE SERVICO').
clause_of('c339_2026_et_0018','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0018','et_ocs_339_2026',paragraphs([18])).
et_provenance_page('c339_2026_et_0018','et_ocs_339_2026',pages([24])).
et_specification('et_ocs_339_2026',18,'z_os_2_5_support_extension','documented_item','4. ACORDO DE NIVEL DE SERVICO').
et_source_paragraph('et_ocs_339_2026',19,'4.1. Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir: Severidade e Descri¢ao Critica Falha critica (ou risco iminente) que comprometa o funcionamento do software incorrendo em: e Indisponibilidade (total ou parcial) do servigo ou ambiente. e Desempenho excepcionalmente abaixo do usual que impossibilite o uso razoavel do software. e Falha que ocasione perda de dados e seja necessaria a recuperacado via copia de seguranga. e Software ou componente indisponivel ou com _ funcionamento comprometido. Alta Falha grave que comprometa o funcionamento do software ou componente incorrendo em: e Impacto moderado no ambiente. e Desempenho abaixo do esperado. Média Problemas com solugao de contorno disponivel e que pouco impactam o uso ou o desempenho do ambiente, por exemplo: e Problemas que criam algumas restrigdes a operagdo do sistema. Baixa Demais assuntos sem impactos ao uso e operacdo do software, incluindo servicos de configura¢do, resolugdo de duvidas e informac¢ées adicionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
et_source_item('et_ocs_339_2026',19,'4.1').
et_source_location('et_ocs_339_2026',19,pages([24])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0019','Anexo I – item 4.1','4.1. Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir: Severidade e Descri¢ao Critica Falha critica (ou risco iminente) que comprometa o funcionamento do software incorrendo em: e Indisponibilidade (total ou parcial) do servigo ou ambiente. e Desempenho excepcionalmente abaixo do usual que impossibilite o uso razoavel do software. e Falha que ocasione perda de dados e seja necessaria a recuperacado via copia de seguranga. e Software ou componente indisponivel ou com _ funcionamento comprometido. Alta Falha grave que comprometa o funcionamento do software ou componente incorrendo em: e Impacto moderado no ambiente. e Desempenho abaixo do esperado. Média Problemas com solugao de contorno disponivel e que pouco impactam o uso ou o desempenho do ambiente, por exemplo: e Problemas que criam algumas restrigdes a operagdo do sistema. Baixa Demais assuntos sem impactos ao uso e operacdo do software, incluindo servicos de configura¢do, resolugdo de duvidas e informac¢ées adicionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
clause_of('c339_2026_et_0019','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0019','et_ocs_339_2026',paragraphs([19])).
et_provenance_page('c339_2026_et_0019','et_ocs_339_2026',pages([24])).
et_specification('et_ocs_339_2026',19,'z_os_2_5_support_extension','documented_item','4.1. Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir: Severidade e Descri¢ao Critica Falha critica (ou risco iminente) que comprometa o funcionamento do software incorrendo em: e Indisponibilidade (total ou parcial) do servigo ou ambiente. e Desempenho excepcionalmente abaixo do usual que impossibilite o uso razoavel do software. e Falha que ocasione perda de dados e seja necessaria a recuperacado via copia de seguranga. e Software ou componente indisponivel ou com _ funcionamento comprometido. Alta Falha grave que comprometa o funcionamento do software ou componente incorrendo em: e Impacto moderado no ambiente. e Desempenho abaixo do esperado. Média Problemas com solugao de contorno disponivel e que pouco impactam o uso ou o desempenho do ambiente, por exemplo: e Problemas que criam algumas restrigdes a operagdo do sistema. Baixa Demais assuntos sem impactos ao uso e operacdo do software, incluindo servicos de configura¢do, resolugdo de duvidas e informac¢ées adicionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0030','Anexo I – item 4.1','4.1. Ao abrir um chamado técnico, o BNDES deve classifica-lo de acordo com a severidade, conforme detalhado na tabela a seguir: Severidade e Descri¢ao Critica Falha critica (ou risco iminente) que comprometa o funcionamento do software incorrendo em: e Indisponibilidade (total ou parcial) do servigo ou ambiente. e Desempenho excepcionalmente abaixo do usual que impossibilite o uso razoavel do software. e Falha que ocasione perda de dados e seja necessaria a recuperacado via copia de seguranga. e Software ou componente indisponivel ou com _ funcionamento comprometido. Alta Falha grave que comprometa o funcionamento do software ou componente incorrendo em: e Impacto moderado no ambiente. e Desempenho abaixo do esperado. Média Problemas com solugao de contorno disponivel e que pouco impactam o uso ou o desempenho do ambiente, por exemplo: e Problemas que criam algumas restrigdes a operagdo do sistema. Baixa Demais assuntos sem impactos ao uso e operacdo do software, incluindo servicos de configura¢do, resolugdo de duvidas e informac¢ées adicionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
clause_of('c339_2026_norm_0030','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0030','et_ocs_339_2026',paragraphs([19])).
et_provenance_page('c339_2026_norm_0030','et_ocs_339_2026',pages([24])).
document_unit_parent('c339_2026_norm_0030','c339_2026_et_0019').
action_type('classify_opened_ticket_by_severity').
action_label('classify_opened_ticket_by_severity','classify opened ticket by severity').
et_legal_relation('c339_2026_norm_0030','duty_to_act','c339_2026_customer','classify_opened_ticket_by_severity','when_opening_ticket','general').
et_action_target('c339_2026_norm_0030','classify_opened_ticket_by_severity','support_ticket').
et_clause_scope('c339_2026_norm_0030','general').
instance_of('c339_2026_lm_0030','duty_to_act').
instance_of('c339_2026_lm_0030','sc_burden_or_lack').
legal_moment_source('c339_2026_lm_0030','c339_2026_norm_0030').
legal_moment_bearer('c339_2026_lm_0030','c339_2026_customer').
legal_moment_action('c339_2026_lm_0030','classify_opened_ticket_by_severity').
legal_moment_condition('c339_2026_lm_0030','when_opening_ticket').
legal_moment_part_of_agreement('c339_2026_lm_0030','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',20,'4.2. A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade Regime | atendimento Resolucado Anual re Ce fess [95 [ators (to feo [os [thos').
et_source_item('et_ocs_339_2026',20,'4.2').
et_source_location('et_ocs_339_2026',20,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0020','Anexo I – item 4.2','4.2. A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade Regime | atendimento Resolucado Anual re Ce fess [95 [ators (to feo [os [thos').
clause_of('c339_2026_et_0020','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0020','et_ocs_339_2026',paragraphs([20])).
et_provenance_page('c339_2026_et_0020','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',20,'z_os_2_5_support_extension','documented_item','4.2. A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade Regime | atendimento Resolucado Anual re Ce fess [95 [ators (to feo [os [thos').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0031','Anexo I – item 4.2','4.2. A CONTRATADA deve garantir os Niveis Minimos de Servico definidos na tabela abaixo para o servico de suporte técnico e telessuporte dos softwares: Inicio para o Limite Severidade Regime | atendimento Resolucado Anual re Ce fess [95 [ators (to feo [os [thos').
clause_of('c339_2026_norm_0031','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0031','et_ocs_339_2026',paragraphs([20])).
et_provenance_page('c339_2026_norm_0031','et_ocs_339_2026',pages([25])).
document_unit_parent('c339_2026_norm_0031','c339_2026_et_0020').
action_type('meet_technical_support_service_levels').
action_label('meet_technical_support_service_levels','meet technical support service levels').
et_legal_relation('c339_2026_norm_0031','duty_to_act','c339_2026_provider','meet_technical_support_service_levels','none','general').
et_action_target('c339_2026_norm_0031','meet_technical_support_service_levels','contracted_technical_support').
et_clause_scope('c339_2026_norm_0031','general').
instance_of('c339_2026_lm_0031','duty_to_act').
instance_of('c339_2026_lm_0031','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0031','c339_2026_norm_0031').
legal_moment_bearer('c339_2026_lm_0031','c339_2026_provider').
legal_moment_action('c339_2026_lm_0031','meet_technical_support_service_levels').
legal_moment_condition('c339_2026_lm_0031','none').
legal_moment_part_of_agreement('c339_2026_lm_0031','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0031','duty_to_act','c339_2026_provider','meet_technical_support_service_levels').
et_source_paragraph('et_ocs_339_2026',21,'4.3. Os Niveis Minimos de Servico serdo apurados pelo BNDES durante a prestagdo do contrato e devem observar que:').
et_source_item('et_ocs_339_2026',21,'4.3').
et_source_location('et_ocs_339_2026',21,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0021','Anexo I – item 4.3','4.3. Os Niveis Minimos de Servico serdo apurados pelo BNDES durante a prestagdo do contrato e devem observar que:').
clause_of('c339_2026_et_0021','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0021','et_ocs_339_2026',paragraphs([21])).
et_provenance_page('c339_2026_et_0021','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',21,'z_os_2_5_support_extension','documented_item','4.3. Os Niveis Minimos de Servico serdo apurados pelo BNDES durante a prestagdo do contrato e devem observar que:').
et_source_paragraph('et_ocs_339_2026',22,'4.3.1. Os prazos de atendimento e resolucdo sao contados a partir da abertura do chamado técnico pelo BNDES.').
et_source_item('et_ocs_339_2026',22,'4.3.1').
et_source_location('et_ocs_339_2026',22,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0022','Anexo I – item 4.3.1','4.3.1. Os prazos de atendimento e resolucdo sao contados a partir da abertura do chamado técnico pelo BNDES.').
clause_of('c339_2026_et_0022','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0022','et_ocs_339_2026',paragraphs([22])).
et_provenance_page('c339_2026_et_0022','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',22,'z_os_2_5_support_extension','documented_item','4.3.1. Os prazos de atendimento e resolucdo sao contados a partir da abertura do chamado técnico pelo BNDES.').
et_source_paragraph('et_ocs_339_2026',23,'4.3.2. Os prazos em regime 24x7 sao contabilizados de forma continua, independente do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (hordario de Brasilia).').
et_source_item('et_ocs_339_2026',23,'4.3.2').
et_source_location('et_ocs_339_2026',23,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0023','Anexo I – item 4.3.2','4.3.2. Os prazos em regime 24x7 sao contabilizados de forma continua, independente do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (hordario de Brasilia).').
clause_of('c339_2026_et_0023','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0023','et_ocs_339_2026',paragraphs([23])).
et_provenance_page('c339_2026_et_0023','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',23,'z_os_2_5_support_extension','documented_item','4.3.2. Os prazos em regime 24x7 sao contabilizados de forma continua, independente do horario, dia da semana ou feriado. Ja os prazos em regime 9x5 sdo contabilizados apenas em dia Uteis (considerando apenas os feriados nacionais), das 10h as 19h (hordario de Brasilia).').
et_source_paragraph('et_ocs_339_2026',24,'4.3.3. Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES - ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 5.1.').
et_source_item('et_ocs_339_2026',24,'4.3.3').
et_source_location('et_ocs_339_2026',24,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0024','Anexo I – item 4.3.3','4.3.3. Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES - ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 5.1.').
clause_of('c339_2026_et_0024','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0024','et_ocs_339_2026',paragraphs([24])).
et_provenance_page('c339_2026_et_0024','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',24,'z_os_2_5_support_extension','documented_item','4.3.3. Os limites anuais se referem ao numero maximo de ocorréncias toleraveis pelo BNDES - ocorréncias acima do tolerado implicaram em ajustes de pagamento adicionais, conforme descrito no item 5.1.').
et_source_paragraph('et_ocs_339_2026',25,'4.3.4. O objetivo dos Niveis Minimos de Servigo e SLA a serem atingidos pela CONTRATADA no periodo de cobertura mensal é o de atender 90% (noventa) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagées sobre o andamento dos chamados através da central de atendimento IBM.').
et_source_item('et_ocs_339_2026',25,'4.3.4').
et_source_location('et_ocs_339_2026',25,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0025','Anexo I – item 4.3.4','4.3.4. O objetivo dos Niveis Minimos de Servigo e SLA a serem atingidos pela CONTRATADA no periodo de cobertura mensal é o de atender 90% (noventa) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagées sobre o andamento dos chamados através da central de atendimento IBM.').
clause_of('c339_2026_et_0025','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0025','et_ocs_339_2026',paragraphs([25])).
et_provenance_page('c339_2026_et_0025','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',25,'z_os_2_5_support_extension','documented_item','4.3.4. O objetivo dos Niveis Minimos de Servigo e SLA a serem atingidos pela CONTRATADA no periodo de cobertura mensal é o de atender 90% (noventa) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagées sobre o andamento dos chamados através da central de atendimento IBM.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0032','Anexo I – item 4.3.4','4.3.4. O objetivo dos Niveis Minimos de Servigo e SLA a serem atingidos pela CONTRATADA no periodo de cobertura mensal é o de atender 90% (noventa) dos chamados dentro do(s) respectivo(s) prazo(s) mencionado(s) no Nivel de Servigo. O BNDES podera obter informagées sobre o andamento dos chamados através da central de atendimento IBM.').
clause_of('c339_2026_norm_0032','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0032','et_ocs_339_2026',paragraphs([25])).
et_provenance_page('c339_2026_norm_0032','et_ocs_339_2026',pages([25])).
document_unit_parent('c339_2026_norm_0032','c339_2026_et_0025').
action_type('meet_monthly_ticket_resolution_sla').
action_label('meet_monthly_ticket_resolution_sla','meet monthly ticket resolution sla').
et_legal_relation('c339_2026_norm_0032','duty_to_act','c339_2026_provider','meet_monthly_ticket_resolution_sla','none','general').
et_action_target('c339_2026_norm_0032','meet_monthly_ticket_resolution_sla','contracted_technical_support').
et_clause_scope('c339_2026_norm_0032','general').
instance_of('c339_2026_lm_0032','duty_to_act').
instance_of('c339_2026_lm_0032','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0032','c339_2026_norm_0032').
legal_moment_bearer('c339_2026_lm_0032','c339_2026_provider').
legal_moment_action('c339_2026_lm_0032','meet_monthly_ticket_resolution_sla').
legal_moment_condition('c339_2026_lm_0032','none').
legal_moment_part_of_agreement('c339_2026_lm_0032','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0032','duty_to_act','c339_2026_provider','meet_monthly_ticket_resolution_sla').
et_source_paragraph('et_ocs_339_2026',26,'5. AJUSTES DE PAGAMENTOS').
et_source_item('et_ocs_339_2026',26,'5').
et_source_location('et_ocs_339_2026',26,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0026','Anexo I – item 5','5. AJUSTES DE PAGAMENTOS').
clause_of('c339_2026_et_0026','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0026','et_ocs_339_2026',paragraphs([26])).
et_provenance_page('c339_2026_et_0026','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',26,'z_os_2_5_support_extension','documented_item','5. AJUSTES DE PAGAMENTOS').
et_source_paragraph('et_ocs_339_2026',27,'5.1. Os ajustes de pagamentos sao devidos na hipdtese de a CONTRATADA deixar de garantir o Acordo de Nivel de Servico previsto na segdo 4 acima.').
et_source_item('et_ocs_339_2026',27,'5.1').
et_source_location('et_ocs_339_2026',27,pages([25])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0027','Anexo I – item 5.1','5.1. Os ajustes de pagamentos sao devidos na hipdtese de a CONTRATADA deixar de garantir o Acordo de Nivel de Servico previsto na segdo 4 acima.').
clause_of('c339_2026_et_0027','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0027','et_ocs_339_2026',paragraphs([27])).
et_provenance_page('c339_2026_et_0027','et_ocs_339_2026',pages([25])).
et_specification('et_ocs_339_2026',27,'z_os_2_5_support_extension','documented_item','5.1. Os ajustes de pagamentos sao devidos na hipdtese de a CONTRATADA deixar de garantir o Acordo de Nivel de Servico previsto na segdo 4 acima.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0033','Anexo I – item 5.1','5.1. Os ajustes de pagamentos sao devidos na hipdtese de a CONTRATADA deixar de garantir o Acordo de Nivel de Servico previsto na segdo 4 acima.').
clause_of('c339_2026_norm_0033','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0033','et_ocs_339_2026',paragraphs([27])).
et_provenance_page('c339_2026_norm_0033','et_ocs_339_2026',pages([25])).
document_unit_parent('c339_2026_norm_0033','c339_2026_et_0027').
action_type('apply_payment_adjustments_for_sla_breach').
action_label('apply_payment_adjustments_for_sla_breach','apply payment adjustments for sla breach').
et_legal_relation('c339_2026_norm_0033','power','c339_2026_customer','apply_payment_adjustments_for_sla_breach','if_service_level_not_met','general').
et_action_target('c339_2026_norm_0033','apply_payment_adjustments_for_sla_breach','contract_price').
et_clause_scope('c339_2026_norm_0033','general').
instance_of('c339_2026_lm_0033','power').
instance_of('c339_2026_lm_0033','sc_entitlement').
legal_moment_source('c339_2026_lm_0033','c339_2026_norm_0033').
legal_moment_bearer('c339_2026_lm_0033','c339_2026_customer').
legal_moment_action('c339_2026_lm_0033','apply_payment_adjustments_for_sla_breach').
legal_moment_condition('c339_2026_lm_0033','if_service_level_not_met').
legal_moment_part_of_agreement('c339_2026_lm_0033','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',28,'5.2. Na hipdtese de a CONTRATADA deixar de garantir 0 acordo nivel de servico previsto na sec¢do 4, ficara sujeita a aplicagdo de desconto na fatura mensal ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO referente ao servigo em que houve descumprimento, conforme os percentuais definidos a seguir: Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias 3% por hora excedente 10% por ocorréncia excedente 2% por hora excedente 10% por ocorréncia excedente 3% por dia util excedente 10% por ocorréncia excedente').
et_source_item('et_ocs_339_2026',28,'5.2').
et_source_location('et_ocs_339_2026',28,pages([25,26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0028','Anexo I – item 5.2','5.2. Na hipdtese de a CONTRATADA deixar de garantir 0 acordo nivel de servico previsto na sec¢do 4, ficara sujeita a aplicagdo de desconto na fatura mensal ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO referente ao servigo em que houve descumprimento, conforme os percentuais definidos a seguir: Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias 3% por hora excedente 10% por ocorréncia excedente 2% por hora excedente 10% por ocorréncia excedente 3% por dia util excedente 10% por ocorréncia excedente').
clause_of('c339_2026_et_0028','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0028','et_ocs_339_2026',paragraphs([28])).
et_provenance_page('c339_2026_et_0028','et_ocs_339_2026',pages([25,26])).
et_specification('et_ocs_339_2026',28,'z_os_2_5_support_extension','documented_item','5.2. Na hipdtese de a CONTRATADA deixar de garantir 0 acordo nivel de servico previsto na sec¢do 4, ficara sujeita a aplicagdo de desconto na fatura mensal ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO referente ao servigo em que houve descumprimento, conforme os percentuais definidos a seguir: Severidade | Desconto aplicavel por Desconto aplicavel por descumprimento do prazo de | descumprimento do numero atendimento ou resolugao maximo de ocorréncias 3% por hora excedente 10% por ocorréncia excedente 2% por hora excedente 10% por ocorréncia excedente 3% por dia util excedente 10% por ocorréncia excedente').
et_source_paragraph('et_ocs_339_2026',29,'5.2.1. Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima.').
et_source_item('et_ocs_339_2026',29,'5.2.1').
et_source_location('et_ocs_339_2026',29,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0029','Anexo I – item 5.2.1','5.2.1. Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima.').
clause_of('c339_2026_et_0029','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0029','et_ocs_339_2026',paragraphs([29])).
et_provenance_page('c339_2026_et_0029','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',29,'z_os_2_5_support_extension','documented_item','5.2.1. Em caso de fragdes de hora ou dia excedente, os descontos estabelecidos serao calculados arredondados para cima.').
et_source_paragraph('et_ocs_339_2026',30,'5.2.2. Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serao aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_339_2026',30,'5.2.2').
et_source_location('et_ocs_339_2026',30,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0030','Anexo I – item 5.2.2','5.2.2. Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serao aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c339_2026_et_0030','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0030','et_ocs_339_2026',paragraphs([30])).
et_provenance_page('c339_2026_et_0030','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',30,'z_os_2_5_support_extension','documented_item','5.2.2. Os tempos de atendimento e resolucdo e, consequentemente, seus descontos serao aplicados de forma independente para cada um dos chamados técnicos, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_paragraph('et_ocs_339_2026',31,'5.2.3. Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a CONTRATADA poderd incorrer nas demais penalidades previstas no contrato.').
et_source_item('et_ocs_339_2026',31,'5.2.3').
et_source_location('et_ocs_339_2026',31,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0031','Anexo I – item 5.2.3','5.2.3. Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a CONTRATADA poderd incorrer nas demais penalidades previstas no contrato.').
clause_of('c339_2026_et_0031','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0031','et_ocs_339_2026',paragraphs([31])).
et_provenance_page('c339_2026_et_0031','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',31,'z_os_2_5_support_extension','documented_item','5.2.3. Os descontos efetuados na fatura mensal do servico serdo limitados em 30% de seu valor. Na hipdtese em que a soma dos ajustes de pagamento exceda este limite, além da aplicagdo de desconto de 30%, a CONTRATADA poderd incorrer nas demais penalidades previstas no contrato.').
et_source_paragraph('et_ocs_339_2026',32,'6. PENALIDADES').
et_source_item('et_ocs_339_2026',32,'6').
et_source_location('et_ocs_339_2026',32,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0032','Anexo I – item 6','6. PENALIDADES').
clause_of('c339_2026_et_0032','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0032','et_ocs_339_2026',paragraphs([32])).
et_provenance_page('c339_2026_et_0032','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',32,'z_os_2_5_support_extension','documented_item','6. PENALIDADES').
et_source_paragraph('et_ocs_339_2026',33,'6.1. Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo justificado, e desde que a CONTRATADA tenha sido previamente notificada e ndo tenha sanado a falha no prazo concedido, a CONTRATADA ficara sujeita as seguintes penalidades:').
et_source_item('et_ocs_339_2026',33,'6.1').
et_source_location('et_ocs_339_2026',33,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0033','Anexo I – item 6.1','6.1. Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo justificado, e desde que a CONTRATADA tenha sido previamente notificada e ndo tenha sanado a falha no prazo concedido, a CONTRATADA ficara sujeita as seguintes penalidades:').
clause_of('c339_2026_et_0033','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0033','et_ocs_339_2026',paragraphs([33])).
et_provenance_page('c339_2026_et_0033','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',33,'z_os_2_5_support_extension','documented_item','6.1. Em caso de descumprimento das exigéncias expressamente formuladas pelo BNDES ou inobservancia de quaisquer obrigacdes contratuais e/ou legais, sem motivo justificado, e desde que a CONTRATADA tenha sido previamente notificada e ndo tenha sanado a falha no prazo concedido, a CONTRATADA ficara sujeita as seguintes penalidades:').
et_source_paragraph('et_ocs_339_2026',34,'6.1.1. Adverténcia;').
et_source_item('et_ocs_339_2026',34,'6.1.1').
et_source_location('et_ocs_339_2026',34,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0034','Anexo I – item 6.1.1','6.1.1. Adverténcia;').
clause_of('c339_2026_et_0034','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0034','et_ocs_339_2026',paragraphs([34])).
et_provenance_page('c339_2026_et_0034','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',34,'z_os_2_5_support_extension','documented_item','6.1.1. Adverténcia;').
et_source_paragraph('et_ocs_339_2026',35,'6.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do contrato; e').
et_source_item('et_ocs_339_2026',35,'6.1.2').
et_source_location('et_ocs_339_2026',35,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0035','Anexo I – item 6.1.2','6.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do contrato; e').
clause_of('c339_2026_et_0035','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0035','et_ocs_339_2026',paragraphs([35])).
et_provenance_page('c339_2026_et_0035','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',35,'z_os_2_5_support_extension','documented_item','6.1.2. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infragdo, incidente sobre o valor global do contrato; e').
et_source_paragraph('et_ocs_339_2026',36,'6.1.3. Suspensdo temporaria de participacado em licitacdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razado da natureza e gravidade da infragao cometida. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO').
et_source_item('et_ocs_339_2026',36,'6.1.3').
et_source_location('et_ocs_339_2026',36,pages([26])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0036','Anexo I – item 6.1.3','6.1.3. Suspensdo temporaria de participacado em licitacdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razado da natureza e gravidade da infragao cometida. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO').
clause_of('c339_2026_et_0036','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0036','et_ocs_339_2026',paragraphs([36])).
et_provenance_page('c339_2026_et_0036','et_ocs_339_2026',pages([26])).
et_specification('et_ocs_339_2026',36,'z_os_2_5_support_extension','documented_item','6.1.3. Suspensdo temporaria de participacado em licitacdo e impedimento de contratar com o BNDES, por prazo nao superior a 2 (dois) anos, apurado em razado da natureza e gravidade da infragao cometida. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servigo AT/DESET/GPRO').
et_source_paragraph('et_ocs_339_2026',37,'6.2. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei.').
et_source_item('et_ocs_339_2026',37,'6.2').
et_source_location('et_ocs_339_2026',37,pages([27])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0037','Anexo I – item 6.2','6.2. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei.').
clause_of('c339_2026_et_0037','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0037','et_ocs_339_2026',paragraphs([37])).
et_provenance_page('c339_2026_et_0037','et_ocs_339_2026',pages([27])).
et_specification('et_ocs_339_2026',37,'z_os_2_5_support_extension','documented_item','6.2. O valor da multa podera ser descontado da Nota Fiscal/fatura ou de crédito existente em favor do BNDES em relacdo a CONTRATADA. Caso o valor da multa seja superior ao crédito existente, a diferenca sera cobrada na forma da lei.').
et_source_paragraph('et_ocs_339_2026',38,'6.3. Em qualquer hipdtese de aplicagdo de sangdes sera assegurado a CONTRATADA ocontraditorio e a ampla defesa.').
et_source_item('et_ocs_339_2026',38,'6.3').
et_source_location('et_ocs_339_2026',38,pages([27])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0038','Anexo I – item 6.3','6.3. Em qualquer hipdtese de aplicagdo de sangdes sera assegurado a CONTRATADA ocontraditorio e a ampla defesa.').
clause_of('c339_2026_et_0038','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0038','et_ocs_339_2026',paragraphs([38])).
et_provenance_page('c339_2026_et_0038','et_ocs_339_2026',pages([27])).
et_specification('et_ocs_339_2026',38,'z_os_2_5_support_extension','documented_item','6.3. Em qualquer hipdtese de aplicagdo de sangdes sera assegurado a CONTRATADA ocontraditorio e a ampla defesa.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0034','Anexo I – item 6.3','6.3. Em qualquer hipdtese de aplicagdo de sangdes sera assegurado a CONTRATADA ocontraditorio e a ampla defesa.').
clause_of('c339_2026_norm_0034','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0034','et_ocs_339_2026',paragraphs([38])).
et_provenance_page('c339_2026_norm_0034','et_ocs_339_2026',pages([27])).
document_unit_parent('c339_2026_norm_0034','c339_2026_et_0038').
action_type('ensure_adversarial_proceeding_and_full_defense').
action_label('ensure_adversarial_proceeding_and_full_defense','ensure adversarial proceeding and full defense').
et_legal_relation('c339_2026_norm_0034','duty_to_act','c339_2026_customer','ensure_adversarial_proceeding_and_full_defense','if_sanction_applied','general').
et_action_target('c339_2026_norm_0034','ensure_adversarial_proceeding_and_full_defense','sanctions_proceeding').
et_clause_scope('c339_2026_norm_0034','general').
instance_of('c339_2026_lm_0034','duty_to_act').
instance_of('c339_2026_lm_0034','sc_burden_or_lack').
legal_moment_source('c339_2026_lm_0034','c339_2026_norm_0034').
legal_moment_bearer('c339_2026_lm_0034','c339_2026_customer').
legal_moment_action('c339_2026_lm_0034','ensure_adversarial_proceeding_and_full_defense').
legal_moment_condition('c339_2026_lm_0034','if_sanction_applied').
legal_moment_part_of_agreement('c339_2026_lm_0034','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',39,'6.4. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato.').
et_source_item('et_ocs_339_2026',39,'6.4').
et_source_location('et_ocs_339_2026',39,pages([27])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0039','Anexo I – item 6.4','6.4. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato.').
clause_of('c339_2026_et_0039','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0039','et_ocs_339_2026',paragraphs([39])).
et_provenance_page('c339_2026_et_0039','et_ocs_339_2026',pages([27])).
et_specification('et_ocs_339_2026',39,'z_os_2_5_support_extension','documented_item','6.4. O total das multas aplicadas ndo podera exceder a 10% (dez por cento) do valor global do contrato.').
et_source_paragraph('et_ocs_339_2026',40,'6.5. A aplicagdo das sangdes previstas ndo impede a extingdo do contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_item('et_ocs_339_2026',40,'6.5').
et_source_location('et_ocs_339_2026',40,pages([27])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0040','Anexo I – item 6.5','6.5. A aplicagdo das sangdes previstas ndo impede a extingdo do contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento.').
clause_of('c339_2026_et_0040','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0040','et_ocs_339_2026',paragraphs([40])).
et_provenance_page('c339_2026_et_0040','et_ocs_339_2026',pages([27])).
et_specification('et_ocs_339_2026',40,'z_os_2_5_support_extension','documented_item','6.5. A aplicagdo das sangdes previstas ndo impede a extingdo do contrato pelo BNDES, nas hipoteses legalmente previstas e conforme estabelecido naquele instrumento.').
et_source_paragraph('et_ocs_339_2026',41,'7. REAJUSTE').
et_source_item('et_ocs_339_2026',41,'7').
et_source_location('et_ocs_339_2026',41,pages([27])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0041','Anexo I – item 7','7. REAJUSTE').
clause_of('c339_2026_et_0041','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0041','et_ocs_339_2026',paragraphs([41])).
et_provenance_page('c339_2026_et_0041','et_ocs_339_2026',pages([27])).
et_specification('et_ocs_339_2026',41,'z_os_2_5_support_extension','documented_item','7. REAJUSTE').
et_source_paragraph('et_ocs_339_2026',42,'7.1. A CONTRATADA podera requerer reajuste de precos, na forma prevista na legislagdo, apds periodo de 12 (doze) meses, contados da data de apresentacado da proposta comercial, adotando-se para tanto a aplicacdo do indice Custo da Tecnologia da Informagao - ICTI, sobre o valor global do contrato.').
et_source_item('et_ocs_339_2026',42,'7.1').
et_source_location('et_ocs_339_2026',42,pages([27])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0042','Anexo I – item 7.1','7.1. A CONTRATADA podera requerer reajuste de precos, na forma prevista na legislagdo, apds periodo de 12 (doze) meses, contados da data de apresentacado da proposta comercial, adotando-se para tanto a aplicacdo do indice Custo da Tecnologia da Informagao - ICTI, sobre o valor global do contrato.').
clause_of('c339_2026_et_0042','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0042','et_ocs_339_2026',paragraphs([42])).
et_provenance_page('c339_2026_et_0042','et_ocs_339_2026',pages([27])).
et_specification('et_ocs_339_2026',42,'z_os_2_5_support_extension','documented_item','7.1. A CONTRATADA podera requerer reajuste de precos, na forma prevista na legislagdo, apds periodo de 12 (doze) meses, contados da data de apresentacado da proposta comercial, adotando-se para tanto a aplicacdo do indice Custo da Tecnologia da Informagao - ICTI, sobre o valor global do contrato.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0035','Anexo I – item 7.1','7.1. A CONTRATADA podera requerer reajuste de precos, na forma prevista na legislagdo, apds periodo de 12 (doze) meses, contados da data de apresentacado da proposta comercial, adotando-se para tanto a aplicacdo do indice Custo da Tecnologia da Informagao - ICTI, sobre o valor global do contrato.').
clause_of('c339_2026_norm_0035','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0035','et_ocs_339_2026',paragraphs([42])).
et_provenance_page('c339_2026_norm_0035','et_ocs_339_2026',pages([27])).
document_unit_parent('c339_2026_norm_0035','c339_2026_et_0042').
action_type('request_price_adjustment').
action_label('request_price_adjustment','request price adjustment').
et_legal_relation('c339_2026_norm_0035','permission_to_act','c339_2026_provider','request_price_adjustment','after_twelve_months','general').
et_action_target('c339_2026_norm_0035','request_price_adjustment','contract_price').
et_clause_scope('c339_2026_norm_0035','general').
instance_of('c339_2026_lm_0035','permission_to_act').
instance_of('c339_2026_lm_0035','hsp_entitlement').
legal_moment_source('c339_2026_lm_0035','c339_2026_norm_0035').
legal_moment_bearer('c339_2026_lm_0035','c339_2026_provider').
legal_moment_action('c339_2026_lm_0035','request_price_adjustment').
legal_moment_condition('c339_2026_lm_0035','after_twelve_months').
legal_moment_part_of_agreement('c339_2026_lm_0035','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',43,'8. DOCUMENTAGAO PARA ACEITAGAO DA PROPOSTA DE PRECO').
et_source_item('et_ocs_339_2026',43,'8').
et_source_location('et_ocs_339_2026',43,pages([27])).
et_tender_requirement('et_ocs_339_2026',43,'8. DOCUMENTAGAO PARA ACEITAGAO DA PROPOSTA DE PRECO').
et_source_paragraph('et_ocs_339_2026',44,'8.1. A CONTRATADA deve apresentar Planilha de Precos, conforme modelo apresentado a seguir: Valor Valor Total Mensal Servico de extensdo de suporte ao z/OS (AO) 12 meses (A=12xA0) 2.5 e componentes').
et_source_item('et_ocs_339_2026',44,'8.1').
et_source_location('et_ocs_339_2026',44,pages([27])).
et_tender_requirement('et_ocs_339_2026',44,'8.1. A CONTRATADA deve apresentar Planilha de Precos, conforme modelo apresentado a seguir: Valor Valor Total Mensal Servico de extensdo de suporte ao z/OS (AO) 12 meses (A=12xA0) 2.5 e componentes').
et_source_paragraph('et_ocs_339_2026',45,'8.2. Nos precos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a prestacdo dos servigos.').
et_source_item('et_ocs_339_2026',45,'8.2').
et_source_location('et_ocs_339_2026',45,pages([27])).
et_tender_requirement('et_ocs_339_2026',45,'8.2. Nos precos cotados devem estar incluidas todas as despesas com salarios, encargos sociais, fiscais e comerciais, impostos, taxas e quaisquer outros tributos, quando aplicaveis, necessarios ao integral cumprimento do objeto contratado. Deverdo estar contidos ainda todos os custos marginais referentes a prestacdo dos servigos.').
et_source_paragraph('et_ocs_339_2026',46,'8.3. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expressdes técnicas de uso corrente, com clareza, sem emendas, rasuras ou ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condigao que induza o julgamento a ter mais de um resultado, com todos os precos expressos em Reais (RS).').
et_source_item('et_ocs_339_2026',46,'8.3').
et_source_location('et_ocs_339_2026',46,pages([27,28])).
et_tender_requirement('et_ocs_339_2026',46,'8.3. A Proposta de Prego devera ser redigida em lingua portuguesa, salvo quanto as expressdes técnicas de uso corrente, com clareza, sem emendas, rasuras ou ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO entrelinhas, devidamente datada, sem alternativas de precos ou qualquer outra condigao que induza o julgamento a ter mais de um resultado, com todos os precos expressos em Reais (RS).').
et_source_paragraph('et_ocs_339_2026',47,'9. GARANTIA CONTRATUAL').
et_source_item('et_ocs_339_2026',47,'9').
et_source_location('et_ocs_339_2026',47,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0047','Anexo I – item 9','9. GARANTIA CONTRATUAL').
clause_of('c339_2026_et_0047','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0047','et_ocs_339_2026',paragraphs([47])).
et_provenance_page('c339_2026_et_0047','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',47,'z_os_2_5_support_extension','documented_item','9. GARANTIA CONTRATUAL').
et_source_paragraph('et_ocs_339_2026',48,'9.1. |. ACONTRATADA deverd prestar garantia contratual, no prazo de até 10 dias Uteis apos a convocacao pelo Gestor do contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 12 da Lei n& 13.303/2016.').
et_source_item('et_ocs_339_2026',48,'9.1').
et_source_location('et_ocs_339_2026',48,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0048','Anexo I – item 9.1','9.1. |. ACONTRATADA deverd prestar garantia contratual, no prazo de até 10 dias Uteis apos a convocacao pelo Gestor do contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 12 da Lei n& 13.303/2016.').
clause_of('c339_2026_et_0048','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0048','et_ocs_339_2026',paragraphs([48])).
et_provenance_page('c339_2026_et_0048','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',48,'z_os_2_5_support_extension','documented_item','9.1. |. ACONTRATADA deverd prestar garantia contratual, no prazo de até 10 dias Uteis apos a convocacao pelo Gestor do contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 12 da Lei n& 13.303/2016.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0036','Anexo I – item 9.1','9.1. |. ACONTRATADA deverd prestar garantia contratual, no prazo de até 10 dias Uteis apos a convocacao pelo Gestor do contrato, prorrogaveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 12 da Lei n& 13.303/2016.').
clause_of('c339_2026_norm_0036','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0036','et_ocs_339_2026',paragraphs([48])).
et_provenance_page('c339_2026_norm_0036','et_ocs_339_2026',pages([28])).
document_unit_parent('c339_2026_norm_0036','c339_2026_et_0048').
action_type('provide_contract_performance_guarantee').
action_label('provide_contract_performance_guarantee','provide contract performance guarantee').
et_legal_relation('c339_2026_norm_0036','duty_to_act','c339_2026_provider','provide_contract_performance_guarantee','following_convocation','general').
et_action_target('c339_2026_norm_0036','provide_contract_performance_guarantee','contract_performance_guarantee').
et_clause_scope('c339_2026_norm_0036','general').
instance_of('c339_2026_lm_0036','duty_to_act').
instance_of('c339_2026_lm_0036','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0036','c339_2026_norm_0036').
legal_moment_bearer('c339_2026_lm_0036','c339_2026_provider').
legal_moment_action('c339_2026_lm_0036','provide_contract_performance_guarantee').
legal_moment_condition('c339_2026_lm_0036','following_convocation').
legal_moment_part_of_agreement('c339_2026_lm_0036','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',49,'10. OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_339_2026',49,'10').
et_source_location('et_ocs_339_2026',49,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0049','Anexo I – item 10','10. OBRIGAGOES ESPECIAIS DA CONTRATADA').
clause_of('c339_2026_et_0049','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0049','et_ocs_339_2026',paragraphs([49])).
et_provenance_page('c339_2026_et_0049','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',49,'z_os_2_5_support_extension','documented_item','10. OBRIGAGOES ESPECIAIS DA CONTRATADA').
et_source_paragraph('et_ocs_339_2026',50,'10.1. Constituem obrigacgdes especiais da CONTRATADA:').
et_source_item('et_ocs_339_2026',50,'10.1').
et_source_location('et_ocs_339_2026',50,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0050','Anexo I – item 10.1','10.1. Constituem obrigacgdes especiais da CONTRATADA:').
clause_of('c339_2026_et_0050','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0050','et_ocs_339_2026',paragraphs([50])).
et_provenance_page('c339_2026_et_0050','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',50,'z_os_2_5_support_extension','documented_item','10.1. Constituem obrigacgdes especiais da CONTRATADA:').
et_source_paragraph('et_ocs_339_2026',51,'10.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, ndo podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugdo do servigo.').
et_source_item('et_ocs_339_2026',51,'10.1.1').
et_source_location('et_ocs_339_2026',51,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0051','Anexo I – item 10.1.1','10.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, ndo podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugdo do servigo.').
clause_of('c339_2026_et_0051','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0051','et_ocs_339_2026',paragraphs([51])).
et_provenance_page('c339_2026_et_0051','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',51,'z_os_2_5_support_extension','documented_item','10.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, ndo podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugdo do servigo.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0037','Anexo I – item 10.1.1','10.1.1. Assumir inteira responsabilidade técnica e administrativa pelo respectivo objeto contratado, ndo podendo, em qualquer hipotese, transferir a outras empresas a responsabilidade por problemas ocorridos na execugdo do servigo.').
clause_of('c339_2026_norm_0037','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0037','et_ocs_339_2026',paragraphs([51])).
et_provenance_page('c339_2026_norm_0037','et_ocs_339_2026',pages([28])).
document_unit_parent('c339_2026_norm_0037','c339_2026_et_0051').
action_type('retain_technical_and_administrative_responsibility_for_service').
action_label('retain_technical_and_administrative_responsibility_for_service','retain technical and administrative responsibility for service').
et_legal_relation('c339_2026_norm_0037','duty_to_act','c339_2026_provider','retain_technical_and_administrative_responsibility_for_service','none','general').
et_action_target('c339_2026_norm_0037','retain_technical_and_administrative_responsibility_for_service','contracted_scope').
et_clause_scope('c339_2026_norm_0037','general').
instance_of('c339_2026_lm_0037','duty_to_act').
instance_of('c339_2026_lm_0037','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0037','c339_2026_norm_0037').
legal_moment_bearer('c339_2026_lm_0037','c339_2026_provider').
legal_moment_action('c339_2026_lm_0037','retain_technical_and_administrative_responsibility_for_service').
legal_moment_condition('c339_2026_lm_0037','none').
legal_moment_part_of_agreement('c339_2026_lm_0037','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0037','duty_to_act','c339_2026_provider','retain_technical_and_administrative_responsibility_for_service').
et_source_paragraph('et_ocs_339_2026',52,'10.1.2. Indicar um profissional para a fungdo de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES.').
et_source_item('et_ocs_339_2026',52,'10.1.2').
et_source_location('et_ocs_339_2026',52,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0052','Anexo I – item 10.1.2','10.1.2. Indicar um profissional para a fungdo de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c339_2026_et_0052','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0052','et_ocs_339_2026',paragraphs([52])).
et_provenance_page('c339_2026_et_0052','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',52,'z_os_2_5_support_extension','documented_item','10.1.2. Indicar um profissional para a fungdo de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0038','Anexo I – item 10.1.2','10.1.2. Indicar um profissional para a fungdo de preposto da CONTRATADA, sendo este seu interlocutor junto ao BNDES para os assuntos relativos ao cumprimento das obrigagdes contratuais, e para participar de reunides de acompanhamento, sempre que solicitado pelo BNDES.').
clause_of('c339_2026_norm_0038','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0038','et_ocs_339_2026',paragraphs([52])).
et_provenance_page('c339_2026_norm_0038','et_ocs_339_2026',pages([28])).
document_unit_parent('c339_2026_norm_0038','c339_2026_et_0052').
et_legal_relation('c339_2026_norm_0038','duty_to_act','c339_2026_provider','appoint_contract_representative','none','general').
et_action_target('c339_2026_norm_0038','appoint_contract_representative','contract_management').
et_clause_scope('c339_2026_norm_0038','general').
instance_of('c339_2026_lm_0038','duty_to_act').
instance_of('c339_2026_lm_0038','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0038','c339_2026_norm_0038').
legal_moment_bearer('c339_2026_lm_0038','c339_2026_provider').
legal_moment_action('c339_2026_lm_0038','appoint_contract_representative').
legal_moment_condition('c339_2026_lm_0038','none').
legal_moment_part_of_agreement('c339_2026_lm_0038','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0038','duty_to_act','c339_2026_provider','appoint_contract_representative').
et_source_paragraph('et_ocs_339_2026',53,'10.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, ndo tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratacgdo, sendo vedada a divulgacdo das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicac¢ao publicos e/ou privados.').
et_source_item('et_ocs_339_2026',53,'10.1.3').
et_source_location('et_ocs_339_2026',53,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0053','Anexo I – item 10.1.3','10.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, ndo tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratacgdo, sendo vedada a divulgacdo das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicac¢ao publicos e/ou privados.').
clause_of('c339_2026_et_0053','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0053','et_ocs_339_2026',paragraphs([53])).
et_provenance_page('c339_2026_et_0053','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',53,'z_os_2_5_support_extension','documented_item','10.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, ndo tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratacgdo, sendo vedada a divulgacdo das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicac¢ao publicos e/ou privados.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0039','Anexo I – item 10.1.3','10.1.3. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificagdes técnicas ou comerciais e demais informagées, ndo tornadas publicas pelo BNDES, de que venha a ter conhecimento em virtude da contratacgdo, sendo vedada a divulgacdo das informagées obtidas a terceiros em geral, e em especial a quaisquer meios de comunicac¢ao publicos e/ou privados.').
clause_of('c339_2026_norm_0039','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0039','et_ocs_339_2026',paragraphs([53])).
et_provenance_page('c339_2026_norm_0039','et_ocs_339_2026',pages([28])).
document_unit_parent('c339_2026_norm_0039','c339_2026_et_0053').
et_legal_relation('c339_2026_norm_0039','duty_to_act','c339_2026_provider','maintain_confidentiality','if_accessed','general').
et_action_target('c339_2026_norm_0039','maintain_confidentiality','customer_confidential_data').
et_clause_scope('c339_2026_norm_0039','general').
instance_of('c339_2026_lm_0039','duty_to_act').
instance_of('c339_2026_lm_0039','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0039','c339_2026_norm_0039').
legal_moment_bearer('c339_2026_lm_0039','c339_2026_provider').
legal_moment_action('c339_2026_lm_0039','maintain_confidentiality').
legal_moment_condition('c339_2026_lm_0039','if_accessed').
legal_moment_part_of_agreement('c339_2026_lm_0039','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',54,'10.1.4. Apresentar, antes do inicio da prestacdéo dos servicos, Termo de Confidencialidade assinado por seus representantes legais.').
et_source_item('et_ocs_339_2026',54,'10.1.4').
et_source_location('et_ocs_339_2026',54,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0054','Anexo I – item 10.1.4','10.1.4. Apresentar, antes do inicio da prestacdéo dos servicos, Termo de Confidencialidade assinado por seus representantes legais.').
clause_of('c339_2026_et_0054','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0054','et_ocs_339_2026',paragraphs([54])).
et_provenance_page('c339_2026_et_0054','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',54,'z_os_2_5_support_extension','documented_item','10.1.4. Apresentar, antes do inicio da prestacdéo dos servicos, Termo de Confidencialidade assinado por seus representantes legais.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0040','Anexo I – item 10.1.4','10.1.4. Apresentar, antes do inicio da prestacdéo dos servicos, Termo de Confidencialidade assinado por seus representantes legais.').
clause_of('c339_2026_norm_0040','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0040','et_ocs_339_2026',paragraphs([54])).
et_provenance_page('c339_2026_norm_0040','et_ocs_339_2026',pages([28])).
document_unit_parent('c339_2026_norm_0040','c339_2026_et_0054').
action_type('submit_signed_representative_confidentiality_term').
action_label('submit_signed_representative_confidentiality_term','submit signed representative confidentiality term').
et_legal_relation('c339_2026_norm_0040','duty_to_act','c339_2026_provider','submit_signed_representative_confidentiality_term','before_service_start','general').
et_action_target('c339_2026_norm_0040','submit_signed_representative_confidentiality_term','representative_confidentiality_term').
et_clause_scope('c339_2026_norm_0040','general').
instance_of('c339_2026_lm_0040','duty_to_act').
instance_of('c339_2026_lm_0040','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0040','c339_2026_norm_0040').
legal_moment_bearer('c339_2026_lm_0040','c339_2026_provider').
legal_moment_action('c339_2026_lm_0040','submit_signed_representative_confidentiality_term').
legal_moment_condition('c339_2026_lm_0040','before_service_start').
legal_moment_part_of_agreement('c339_2026_lm_0040','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',55,'10.1.5. Apresentar, antes do inicio da prestagéo dos servicos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade assinado pelos profissionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
et_source_item('et_ocs_339_2026',55,'10.1.5').
et_source_location('et_ocs_339_2026',55,pages([28])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0055','Anexo I – item 10.1.5','10.1.5. Apresentar, antes do inicio da prestagéo dos servicos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade assinado pelos profissionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
clause_of('c339_2026_et_0055','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0055','et_ocs_339_2026',paragraphs([55])).
et_provenance_page('c339_2026_et_0055','et_ocs_339_2026',pages([28])).
et_specification('et_ocs_339_2026',55,'z_os_2_5_support_extension','documented_item','10.1.5. Apresentar, antes do inicio da prestagéo dos servicos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade assinado pelos profissionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0041','Anexo I – item 10.1.5','10.1.5. Apresentar, antes do inicio da prestagéo dos servicos e a cada novo profissional a ser alocado para atendimento ao BNDES, Termo de Confidencialidade assinado pelos profissionais. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
clause_of('c339_2026_norm_0041','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0041','et_ocs_339_2026',paragraphs([55])).
et_provenance_page('c339_2026_norm_0041','et_ocs_339_2026',pages([28])).
document_unit_parent('c339_2026_norm_0041','c339_2026_et_0055').
et_legal_relation('c339_2026_norm_0041','duty_to_act','c339_2026_provider','submit_professionals_signed_confidentiality_terms','before_service_start_and_if_new_professional','general').
et_action_target('c339_2026_norm_0041','submit_professionals_signed_confidentiality_terms','professional_confidentiality_terms').
et_clause_scope('c339_2026_norm_0041','general').
instance_of('c339_2026_lm_0041','duty_to_act').
instance_of('c339_2026_lm_0041','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0041','c339_2026_norm_0041').
legal_moment_bearer('c339_2026_lm_0041','c339_2026_provider').
legal_moment_action('c339_2026_lm_0041','submit_professionals_signed_confidentiality_terms').
legal_moment_condition('c339_2026_lm_0041','before_service_start_and_if_new_professional').
legal_moment_part_of_agreement('c339_2026_lm_0041','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',56,'10.1.6. Adotar medidas de seguranc¢a adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no item 10.1.4.').
et_source_item('et_ocs_339_2026',56,'10.1.6').
et_source_location('et_ocs_339_2026',56,pages([29])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0056','Anexo I – item 10.1.6','10.1.6. Adotar medidas de seguranc¢a adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no item 10.1.4.').
clause_of('c339_2026_et_0056','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0056','et_ocs_339_2026',paragraphs([56])).
et_provenance_page('c339_2026_et_0056','et_ocs_339_2026',pages([29])).
et_specification('et_ocs_339_2026',56,'z_os_2_5_support_extension','documented_item','10.1.6. Adotar medidas de seguranc¢a adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no item 10.1.4.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0042','Anexo I – item 10.1.6','10.1.6. Adotar medidas de seguranc¢a adequadas, no ambito das atividades sob seu controle, para a manutencao do sigilo referido no item 10.1.4.').
clause_of('c339_2026_norm_0042','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0042','et_ocs_339_2026',paragraphs([56])).
et_provenance_page('c339_2026_norm_0042','et_ocs_339_2026',pages([29])).
document_unit_parent('c339_2026_norm_0042','c339_2026_et_0056').
action_type('adopt_appropriate_measures_to_preserve_confidentiality').
action_label('adopt_appropriate_measures_to_preserve_confidentiality','adopt appropriate measures to preserve confidentiality').
et_legal_relation('c339_2026_norm_0042','duty_to_act','c339_2026_provider','adopt_appropriate_measures_to_preserve_confidentiality','none','general').
et_action_target('c339_2026_norm_0042','adopt_appropriate_measures_to_preserve_confidentiality','customer_confidential_data').
et_clause_scope('c339_2026_norm_0042','general').
instance_of('c339_2026_lm_0042','duty_to_act').
instance_of('c339_2026_lm_0042','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0042','c339_2026_norm_0042').
legal_moment_bearer('c339_2026_lm_0042','c339_2026_provider').
legal_moment_action('c339_2026_lm_0042','adopt_appropriate_measures_to_preserve_confidentiality').
legal_moment_condition('c339_2026_lm_0042','none').
legal_moment_part_of_agreement('c339_2026_lm_0042','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0042','duty_to_act','c339_2026_provider','adopt_appropriate_measures_to_preserve_confidentiality').
et_source_paragraph('et_ocs_339_2026',57,'10.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
et_source_item('et_ocs_339_2026',57,'10.1.7').
et_source_location('et_ocs_339_2026',57,pages([29])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0057','Anexo I – item 10.1.7','10.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c339_2026_et_0057','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0057','et_ocs_339_2026',paragraphs([57])).
et_provenance_page('c339_2026_et_0057','et_ocs_339_2026',pages([29])).
et_specification('et_ocs_339_2026',57,'z_os_2_5_support_extension','documented_item','10.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0043','Anexo I – item 10.1.7','10.1.7. Prestar todos os esclarecimentos que lhe forem solicitados pelo BNDES.').
clause_of('c339_2026_norm_0043','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0043','et_ocs_339_2026',paragraphs([57])).
et_provenance_page('c339_2026_norm_0043','et_ocs_339_2026',pages([29])).
document_unit_parent('c339_2026_norm_0043','c339_2026_et_0057').
action_type('provide_requested_clarifications').
action_label('provide_requested_clarifications','provide requested clarifications').
et_legal_relation('c339_2026_norm_0043','duty_to_act','c339_2026_provider','provide_requested_clarifications','if_customer_requests','general').
et_action_target('c339_2026_norm_0043','provide_requested_clarifications','contracted_scope').
et_clause_scope('c339_2026_norm_0043','general').
instance_of('c339_2026_lm_0043','duty_to_act').
instance_of('c339_2026_lm_0043','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0043','c339_2026_norm_0043').
legal_moment_bearer('c339_2026_lm_0043','c339_2026_provider').
legal_moment_action('c339_2026_lm_0043','provide_requested_clarifications').
legal_moment_condition('c339_2026_lm_0043','if_customer_requests').
legal_moment_part_of_agreement('c339_2026_lm_0043','contrato_ocs_339_2026').
et_source_paragraph('et_ocs_339_2026',58,'10.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagdéo no cumprimento do objeto contratado.').
et_source_item('et_ocs_339_2026',58,'10.1.8').
et_source_location('et_ocs_339_2026',58,pages([29])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0058','Anexo I – item 10.1.8','10.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagdéo no cumprimento do objeto contratado.').
clause_of('c339_2026_et_0058','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0058','et_ocs_339_2026',paragraphs([58])).
et_provenance_page('c339_2026_et_0058','et_ocs_339_2026',pages([29])).
et_specification('et_ocs_339_2026',58,'z_os_2_5_support_extension','documented_item','10.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagdéo no cumprimento do objeto contratado.').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0044','Anexo I – item 10.1.8','10.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagdéo no cumprimento do objeto contratado.').
clause_of('c339_2026_norm_0044','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0044','et_ocs_339_2026',paragraphs([58])).
et_provenance_page('c339_2026_norm_0044','et_ocs_339_2026',pages([29])).
document_unit_parent('c339_2026_norm_0044','c339_2026_et_0058').
et_legal_relation('c339_2026_norm_0044','duty_to_act','c339_2026_provider','allow_customer_inspection','none','general').
et_action_target('c339_2026_norm_0044','allow_customer_inspection','contract_execution').
et_clause_scope('c339_2026_norm_0044','general').
instance_of('c339_2026_lm_0044','duty_to_act').
instance_of('c339_2026_lm_0044','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0044','c339_2026_norm_0044').
legal_moment_bearer('c339_2026_lm_0044','c339_2026_provider').
legal_moment_action('c339_2026_lm_0044','allow_customer_inspection').
legal_moment_condition('c339_2026_lm_0044','none').
legal_moment_part_of_agreement('c339_2026_lm_0044','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0044','duty_to_act','c339_2026_provider','allow_customer_inspection').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0045','Anexo I – item 10.1.8','10.1.8. Aceitar, por parte do BNDES, em todos os aspectos, a fiscalizagdéo no cumprimento do objeto contratado.').
clause_of('c339_2026_norm_0045','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0045','et_ocs_339_2026',paragraphs([58])).
et_provenance_page('c339_2026_norm_0045','et_ocs_339_2026',pages([29])).
document_unit_parent('c339_2026_norm_0045','c339_2026_et_0058').
et_legal_relation('c339_2026_norm_0045','right_to_action','c339_2026_customer','audit_contract_execution','none','general').
et_action_target('c339_2026_norm_0045','audit_contract_execution','contract_execution').
et_clause_scope('c339_2026_norm_0045','general').
instance_of('c339_2026_lm_0045','right_to_action').
instance_of('c339_2026_lm_0045','sc_entitlement').
legal_moment_source('c339_2026_lm_0045','c339_2026_norm_0045').
legal_moment_bearer('c339_2026_lm_0045','c339_2026_customer').
legal_moment_action('c339_2026_lm_0045','audit_contract_execution').
legal_moment_condition('c339_2026_lm_0045','none').
legal_moment_part_of_agreement('c339_2026_lm_0045','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0045','right_to_action','c339_2026_customer','audit_contract_execution').
et_source_paragraph('et_ocs_339_2026',59,'10.1.9. Responder pelos danos diretos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execuc¢ao do objeto contratado, limitada essa responsabilidade ao valor global do contrato. A fiscalizagéo ou 0 acompanhamento do BNDES néo excluira ou reduzira essa responsabilidade da CONTRATADA. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
et_source_item('et_ocs_339_2026',59,'10.1.9').
et_source_location('et_ocs_339_2026',59,pages([29])).
contract_clause('contrato_ocs_339_2026','c339_2026_et_0059','Anexo I – item 10.1.9','10.1.9. Responder pelos danos diretos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execuc¢ao do objeto contratado, limitada essa responsabilidade ao valor global do contrato. A fiscalizagéo ou 0 acompanhamento do BNDES néo excluira ou reduzira essa responsabilidade da CONTRATADA. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
clause_of('c339_2026_et_0059','contrato_ocs_339_2026').
et_provenance('c339_2026_et_0059','et_ocs_339_2026',paragraphs([59])).
et_provenance_page('c339_2026_et_0059','et_ocs_339_2026',pages([29])).
et_specification('et_ocs_339_2026',59,'z_os_2_5_support_extension','documented_item','10.1.9. Responder pelos danos diretos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execuc¢ao do objeto contratado, limitada essa responsabilidade ao valor global do contrato. A fiscalizagéo ou 0 acompanhamento do BNDES néo excluira ou reduzira essa responsabilidade da CONTRATADA. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0046','Anexo I – item 10.1.9','10.1.9. Responder pelos danos diretos comprovadamente causados ao BNDES ou a terceiros, decorrentes de sua culpa ou dolo, quando da execuc¢ao do objeto contratado, limitada essa responsabilidade ao valor global do contrato. A fiscalizagéo ou 0 acompanhamento do BNDES néo excluira ou reduzira essa responsabilidade da CONTRATADA. ‘Sergio Oddone Gedir Fabiano de Moraes Goncalves Analisa de Sistemas ATUDESET/GPRO Coordenador de Servico AT/DESETIGPRO').
clause_of('c339_2026_norm_0046','contrato_ocs_339_2026').
et_provenance('c339_2026_norm_0046','et_ocs_339_2026',paragraphs([59])).
et_provenance_page('c339_2026_norm_0046','et_ocs_339_2026',pages([29])).
document_unit_parent('c339_2026_norm_0046','c339_2026_et_0059').
action_type('repair_proven_direct_damage_caused_by_fault_or_intent').
action_label('repair_proven_direct_damage_caused_by_fault_or_intent','repair proven direct damage caused by fault or intent').
et_legal_relation('c339_2026_norm_0046','duty_to_act','c339_2026_provider','repair_proven_direct_damage_caused_by_fault_or_intent','if_damage_caused','general').
et_action_target('c339_2026_norm_0046','repair_proven_direct_damage_caused_by_fault_or_intent','customer_or_third_party_assets').
et_clause_scope('c339_2026_norm_0046','general').
instance_of('c339_2026_lm_0046','duty_to_act').
instance_of('c339_2026_lm_0046','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0046','c339_2026_norm_0046').
legal_moment_bearer('c339_2026_lm_0046','c339_2026_provider').
legal_moment_action('c339_2026_lm_0046','repair_proven_direct_damage_caused_by_fault_or_intent').
legal_moment_condition('c339_2026_lm_0046','if_damage_caused').
legal_moment_part_of_agreement('c339_2026_lm_0046','contrato_ocs_339_2026').
contract_annex('contrato_ocs_339_2026',1,'Termo de Referência / Especificações Técnicas',pages(22,29),'onboarded').
contract_annex('contrato_ocs_339_2026',2,'Proposta',pages(30,40),'supplementary_onboarding').
onboarding_scope('doc_ocs_339_2026',pages(30,40),'commercial_proposal').
annex_document_status('contrato_ocs_339_2026',2,'executed_contract_annex').
annex_source_unit('doc_ocs_339_2026',2,'pagina_30',[30],'Technology Lifecycle Services Be eeeS (TLS) IBM SSS =7 =e : IBM BRASIL — Industria, Anexo Planejamento Maquinas e Servicos Ltda. Este Planejamento contém uma lista das Maquinas e/ou Servigos Elegiveis nos Locais Especificados identificados neste documento para os quais a IBM ira fornecer os Servicos identificados ao Cliente conforme descrito nos documentos referenciados e em quaisquer Declarag6es de Trabalho, Descrig6es de Servigo e Autorizagées de Mudanga referenciadas- Nome e Enderego do Cliente: Endereco da IBM: BANCO NACIONAL DE DESENVOLVIME NTO IBM BRASIL — Industria, Maquinas e Servigos Ltda. ECONOMICO E SOCIAL Av. Republica do Chile, 330 AV REPUBLICA DO CHILE 100 11 andar, Bloco 2, Sala 1101, parte, 20031-917 RIO DE JANEIRO Bairro Centro 20031-170 Rio de Janeiro - RJ Numero de cliente: 052700 Numero do Planejamento: 00558869 Data de Emissao: 21/05/2026 Data de inicio do contrato: 01/10/2026 Confirmagao do prazo inicial: 12 meses Data de encerramento do 30/09/2027 Renovagao Automatica: Nao contrato: Numero do Contrato: AG-00380467 Numero do Anexo TSA: TSA-00380468, Esta oferta é valida até: 17/09/2026 A IBM deve receber o aceite do Cliente deste Planejamento por assinatura eletrénica, ordem de compra ou outros meios até a data de validade da oferta ou o Cliente podera solicitar um novo Planejamento posteriormente. Encargos totais de servico de 01/10/2026 a 30/09/2027 BRL 1,894,301.72 Faturado mensalmente Faturamento em atraso Se a data de inicio do contrato for anterior a data de sua assinatura, a primeira fatura podera refletir um periodo de faturamento ajustado. Caso a data de assinatura do contrato seja posterior a data de inicio indicada acima, os efeitos do contrato retroagem a data de inicio do contrato, para todos os efeitos. Os encargos sao baseados no inventario atual e nos servicos identificados neste Planejamento. Os encargos reais podem variar com quaisquer adigées, exclus6es ou mudangas no inventario ou nos servicos. Para uma Maquina sujeita a encargos adicionais de uso, além da Taxa de Servigo aqui identificada, o Cliente sera cobrado separadamente pelo uso de acordo com as taxas aplicaveis e o ciclo de faturamento. O objetivo de SLA a ser atingido pela IBM no periodo de cobertura 6 o de atender 90% (noventa por cento) dos cases dentro do(s) prazo(s) mencionado(s) no Nivel de Servigo. O Cliente podera obter informagées sobre o andamento do case (chamado) através da central de atendimento IBM. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 1 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_31',[31],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Resumo Encargos relativos ao Encargos periodo de 01/10/2026 a 30/09/2027 Encargos com Manutengao 0.00 Encargos com Servicos 1,894,301.72 Encargos Unicos 0.00 Total: 1,894,301.72 — Totais por Numero de Enderego de Instalacao do Cliente — Namero de En) ite 1D ; Encargos relativos ao + a Nome e Enderego de Instalacao Encargo Unico |periodo de 01/10/2026 a de Instalagao | (Localizagao) CONTaEIPH do Cliente 052700 ‘8029787877 BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICO E SOCIAL, 0.00 1,894,301.72 AV REPUBLICA DO CHILE 100, RIO DE JANEIRO 20031-917, RJ Total: 0.00 1,894,301.72 ~ Totais por Numero de Endereco de Faturamento do Cliente — Numero de En- A ‘dereco ; Encargos relativos ao Nome e Enderego de Faturamento Encargo Unico | periodo de 01/10/2026 a de Faturamento fi 30/09/2027 do Cliente 052700 BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICO E SOCIAL, AV 0.00 1,894,301.72 REPUBLICA DO CHILE 100 - 1 SUBSO LO, RIO DE JANEIRO 20031-917, RJ Total: 0.00 1,894,301.72 Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 2 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_32',[32],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Lista de Maquinas/Servigos Numero de Endereco de Instalacao do Cliente: 052700 Numero de Endereco de Faturamento do Cliente: 052700 Encargos ; ; Descrigdo do Nivel de |QUAN-| Data de Data de | ‘elativos ao Descrigao da Oferta Descrigdo do Produto Servico* Ti- | Iniciodo |Cessa¢aodo|cedigo’| periodo de jervigo DADE] Servigo | Servico® 01/10/2026 a 30/09/2027 Tipo/Modelo/Numero de Série/Site ID (Localizagao): 3932 / A02 / 82C5F38 / 029787877 IBM Service Extension for z/OS v2.5 Defect only sup- Normal business hours 1 01/10/2026 1,295,325.56 208 Software Defect Support port - 129-214 MSU Tipo/Modelo/Numero de Série/Site ID (Localizagao): 3932 / A02 / 82C5F48 / S029787877 IBM Service Extension for z/OS v2.5 Defect only sup- Normal business hours 1 01/10/2026 256,802.69 208 Software Defect Support port - 12-21 MSU IBM Service Extension for Z z/OS v2.5 Usage only sup- Normal business hours 1 01/10/2026 342,173.47 products Software port Consultar a Legenda para obter Detalhes Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 3 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_33',[33],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Legendas 1 Os ajustes de alteragdes relacionados com as alteragdes ao inventdrio e ao Servigo sero acumulados e faturados no proximo ciclo de faturamento ao cliente (podera ser mais cedo para planos de pagamento anuais ou semi anuais). 2 Codigo: A Campo Serial Indica uma designagao de agrupamento com uma sequéncia de IDs do grupo para corresponder a guia Anexo c Fungao Critica ou Importante da DORA Designada pelo Cliente E Término do servigo/Mudanga no nivel de suporte H Indica uma Maquina em um contrato existente L Suporte Condicionado ° Encargo Unico Pp ETS w Maquina coberta pela Garantia 3 A data de Cessacao de Encargos apresentadas 6 uma data que difere da Data de Fim do Contrato. 4 Descricao do nivel de servigo: ORT Objetivo de resposta no local sD Mesmo dia util SBD Mesmo dia util (excluindo fins de semana e feriados) NBD Dia util seguinte (excluindo feriados) CNT Tempo de Contacto BD Dia Util D Dia PAT Objectivo de Chegada de Pegas 5 Servigos Essenciais de Valor Agregado 6 Adicionado Upgrade de nivel de servico SALVO INDICAGAO EM CONTRARIO, OS NIVEIS DE SERVICO SAO APENAS OBJETIVO. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 4 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_34',[34],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Condigées Comerciais 1. REAJUSTE DE PRECOS 1.1. Os Pregos dos Servigos serao reajustados a cada 12 (doze) meses a partir da data de inicio do Contrato, com base na variagao dos indices estabelecidos no subitem (a) abaixo, ocorrida a partir de dois meses antes do inicio do contrato até os 12 (doze) meses subsequentes. a) os indices escolhidos sao: indice Geral de Precos de Mercado, da Fundacéo Getulio Vargas (IGP-M/FGV) Indice de Pregos ao Consumidor Amplo do Instituto Brasileiro de Geografia e Estatistica IPCA (IBGE) b) Reajuste: O Indice de Reajuste ("IR") sera calculado pela média ponderada das variacées dos indices escolhidos conforme formula abaixo: IR = {55 % (cinqiienta e cinco por cento) da variagao do IGP-M (FGV) + 45 % (quarenta e cinco por cento) da variagao do IPCA (IBGE)} c) Periodicidade do Reajuste: Caso, durante a vigéncia deste Planejamento, em decorréncia de alteragao na legislagao vigente, venha a ser possivel 0 reajuste dos encargos e taxas em periodicidade inferior a 12 (doze) meses, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, mantidas as demais condigées previstas nesta seco. d) Extingdo dos Indices: Caso um ou ambos indices que integram o indice composto, mencionados na letra "a" acima, sejam extintos, venham a se tornar inaplicaveis em virtude de disposigao legal ou, por qualquer outro motivo, seja impossivel a sua utilizagao, as Partes concordam na utilizagao de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. Exemplo: se a data de inicio do Contrato é 1° de janeiro de 2023, o primeiro reajuste ocorre a partir do més de janeiro de 2024, considerando a variagao cumulada dos indices entre os meses de Novembro de 2022 a Outubro de 2023. 2. TRIBUTOS 2.1. Os encargos/pregos dos Servigos e/ou Produtos, objeto deste Contrato, incluem todos os tributos incidentes na data-base, de responsabilidade da IBM, com excegao do IBS (Imposto sobre Bens e Servigos) eda CBS (Contribuigado sobre Bens e Servigos), que serao cobrados por ocasiao do faturamento e destacadosseparadamente na Nota Fiscal, conforme a legislagao aplicavel. 2.2. AIBM eo CLIENTE reconhecem que eventuais alteragdes na legislagao tributaria, inclusive decorrentesda Reforma Tributaria, como mudangas nas aliquotas, bases ou formas de calculo e recolhimento de tributos,quanto a tributagao dos itens que integram o custo dos servigos/produtos, ou quanto a qualquer outro aspectolegal, inclusive resultantes de decisGes judiciais ou criagdo e incidéncia de novos tributos, assim comoalteragées relativas a origem/destino dos Produtos, locais de prestagao dos Servigos, formas decomercializagao ou classificagao tributaria, implicarao a alteragao dos precos contratados, de forma a refletir oaumento ou a diminuigao efetivamente ocorrido, garantindo o equilibrio econédmico-financeiro. 2.3. Nos contratos de servigos nao devera ser deduzido do valor a pagar junto a IBM qualquer retencaoefetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal‘ 16/03 ou norma posterior que altere as regras de retengao que devem ser observadas pelos Municipios naedigao de regras de retengao de ISS. 3. ENCARGOS 3.1. Os pregos indicados neste Planejamento estao sujeitos a alteragdes caso ocorram atos ou fatos que impliquem na variagao de prego dos insumos e componentes, bem como de qualquer outro fator que resulte em aumento de custos na prestagao dos Servigos de Suporte Técnico contratados. Na ocorréncia de tais atos ou fatos, a IBM e o Cliente, de comum acordo determinarao os novos valores aplicaveis. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 5 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_35',[35],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento 4. ENCARGOS POR DESPESAS ADICIONAIS 4.1. Dependendo do Servico ou circunstancias particulares, poderao ser aplicados encargos adicionais, como por exemplo, despesas locais e de viagem. Tais despesas compreendem: despesas com alimentagao, hospedagem, estacionamento, quilometragem, bem como transporte aéreo e terrestre, as quais serao reembolsadas pelo Cliente, através da emissao de NFF (Nota Fiscal Fatura), pela IBM, quando da cobranga dos valores previstos neste Planejamento ou mediante a emissao de faturamento complementar, desde que a despesa tenha sido previamente solicitada pelo Cliente e/ou, se necessaria em razao dos Servigos, sera comunicado pela IBM e autorizada pelo Cliente. A estes encargos serao adicionados todos os tributos incidentes ou que venham a incidir sobre tais faturamentos, em conformidade com a legislagao vigente. Caso o Cliente necessite de copia dos comprovantes de tais despesas, a IBM os apresentara em até 30 (Trinta) dias da respectiva solicitagao. 5. PAGAMENTO 5.1. O pagamento sera devido contra apresentagao da Nota Fiscal Fatura (NFF) ou Fatura Comercial ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que s6 havera incidéncia de encargos moratérios, caso o referido pagamento nao seja efetivado no prazo previsto nos ENCARGOS MORATORIOS, secao 6. abaixo. 5.2. Todos os pagamentos deverdao ser efetuados nos bancos autorizados ou a pessoa a quem a IBM conferir procuragao especifica. 5.3. A IBM podera caso necessario segmentar o faturamento e emissdo de documentos fiscais, de forma proporcional, com base na participagao do estabelecimento IBM fornecedor dos bens e/ou Servigos, visando atender a legislagao tributaria. 5.4. Dessa forma, poderao participar das atividades de execucao do objeto do presente Planejamento as seguintes filiais da IBM: [mame [eee [ae | . saa72 Travessa Padre Eutiquio, 1379 (parte . 0000232 337 Rua Maria Luiza Santiago, 200, parte 1, Jaguaré ‘ 33.3722 SCN Quadra 04 bloco "B" n? 100 33352002 — " uv =—_ 333722 Av. Marechal Deodoro, 717 - 10° 0-3 5 Andar = Centro a _— we 333722 Avenida Desembargador Moreira, 5 heathen es . “we _ Rod Jornalista Francisco Aguirre Hortolindia 33,372.251/0032-52 Proenca, S/N SP 101 KM 09, Chacara } SP 13186-900 748318470110 Assay Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 6 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_36',[36],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Rod Jornalista Francisco Aguirre Hortolindia 33.372.251/0062-78 Proenca, S/N SP 101 KM 09, Chacara } SP 13186-900 748000503112 Assay saa702 Avenida Torquato Tapajés, 1290, cane tes bemete ™ _ _ Av. Sul Governador Cid Sampaio Recife 33.372.251/0012-09 2.9993, Galp(oes OCDE, Cl e C2, PE 1160-000 035199458 Imbiribeira ‘Av, Repiblica do Chile, n 330, 11 Rio de Janeiro 33,372.251/0128-39 andar, Bloco 2, Sala 1101, parte, 20031-170 81213534 Bairro Centro [semi [roomie [aenammaonnne | [ase [ome | Salvador 33.372.251/0072-40 ahi aeteatrasarrstiha BA 41295-195 (00124085 Galpin 10, Piraja ‘ 33.372.251/0126-77 R Tutoia, 1157, $ PT 1/4 PT Si8 Santana de 43.399 251/003 Estrada dos Romeiros, 943, KM 5309515 32 Notupariny * “— —_a Avenida 2, n® 50, Quadra G1, Gleba Vinhedo 33.372.251/0033-33 IB, Parte A, Distrito Industrial sp 13280-000 714150015110 Benedito Storani 5372 Rua Presbitero Plinio Alves de Souza, 5 OBS: O quadro de filiais acima pode estar sujeito a alteragées societarias durante a vigéncia contratual. 6. ENCARGOS MORATORIOS 6.1. Os encargos moratorios passarao a incidir a partir de 30 (trinta) dias contados da data de emissao da NFF ou Fatura Comercial, inclusive. 6.2. O nao pagamento de quaisquer valores devidos pelo Cliente no prazo acima mencionado implicara na incidéncia dos seguintes encargos moratdorios, até a data do efetivo pagamento: Corregao Monetaria com base na evolugéo do IGP-M (FGV), mais juros de mora de 1% (um por cento) ao Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 7 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_37',[37],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento més, ambos calculados "pro rata die"; e multa moratoria de 2% (dois por cento) sobre o saldo devedor em atraso. 6.3. Caso o IGP-M (FGV) seja extinto, venha a se tornar inaplicavel em virtude de disposigado legal ou, por qualquer outro motivo, seja impossivel a sua utilizagéo, as Partes concordam na utilizacdo do indice de Pregos ao Consumidor da Fundacao Instituto de Pesquisas Econémicas (IPC-FIPE). 6.4. Os encargos moratdorios constaréo no documento de cobranga e deverao ser pagos através desse documento enquanto a fatura permanecer em cobranga bancaria. 7. ENCARGOS POR CANCELAMENTO 7.1, Cancelamento dos servicos para Maquinas/Produtos IBM: 7.1.1. O Cliente nao podera rescindir um Contrato cuja vigéncia seja de 12 (doze) meses, e caso rescinda tera que pagar todos os valores que seriam devidos caso 0 contrato vigorasse por todo 0 prazo originalmente contratado. Caso a vigéncia do Contrato seja superior a 12 (doze) meses, o Cliente podera rescindir sem 6nus os Servigos de Suporte Técnico para uma ou mais Maquinas IBM e/ou Produtos Suportados Elegiveis IBM cobertos por este Planejamento, com aviso prévio e por escrito de 60 dias, caso tenha cumprido 2/3 (dois tergos) do periodo contratado 7.1.2. Ocorrendo a rescisao em um prazo inferior ao mencionado acima, para os casos de Maquinas IBM, o Cliente concorda em pagar um encargo por cancelamento correspondente a 3 (trés) vezes o Prego Mensal de Servigos em vigor, para casos de faturamento mensal.. Tais encargos deverao ser pagos dentro de 30 (trinta) dias corridos da data de emissdo da fatura. Para os casos de faturamento antecipado, os valores pagos antecipadamente pelo Cliente referente ao periodo remanescente serao devolvidos de forma proporcional, descontado-se o encargo por cancelamento proporcional a 3 (trés) meses e excluidos os impostos. O Cliente nado incorrera nestes encargos por cancelamento caso venha, de fato, tirar a(s) Maquina(s) e/ou Produto(s) Suportado(s) Elegivel(is) de uso produtivo dentro da sua Empresa. 7.1.3. A IBM podera rescindir o Servigo de Manutencao para uma ou mais Maquinas e/ou Produtos Suportados Elegiveis com aviso prévio e por escrito de 90 (noventa) dias, desde que a(s) Maquina(s) e/ou Produto(s) Suportado(s) Elegivel(is) tenha(m) estado sob cobertura deste Planejamento por pelo menos 12 (doze) meses. 7.2, Cancelamento dos servicos para Maquinas/Produtos néo-IBM: 7.2.1. O Cliente podera rescindir os Servigos para uma ou mais Maquinas nao fabricadas pela IBM cobertas por este Planejamento, com aviso prévio e por escrito de 90 (noventa) dias. Ocorrendo a rescisdo, em caso de faturamento mensal, 0 Cliente concorda em pagar um encargo por cancelamento correspondente a diferenga entre o valor total relativo aos Servigos, menos os valores efetivamente pagos até a data de rescisao deste Planejamento. Tal encargo devera ser pago dentro de 30 (trinta) dias corridos da data de emissdo da fatura. Em caso de faturamento antecipado nao havera devolugao de valores correspondentes aos meses contratados, relativo a(s) Maquina(s) em questao constante(s) na Relagao de Maquinas do(s) Planejamento (s) aplicavel(is). 7.2.2. A IBM podera rescindir 0 Servigo de Manutengao para uma Maquina nao fabricada pela IBM com aviso prévio e por escrito de 90 (noventa) dias, devido a falta de suporte técnico do fabricante e indisponibilidade de pecas para reparo, atualizagdes de programas e/ou documentagao de suporte. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 8 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_38',[38],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Protegdo de Processamento de Dados - Se o Cliente tiver negociado termos de processamento de dados com a IBM que se aplicam a esta transacgao, esses termos negociados serao aplicados; caso contrario, o Adendo de Processamento de Dados (DPA) da IBM, disponivel em http://ibm.com/dpa, e o Anexo do DPA, disponivel em www.ibm.com/terms/?id=DPA-Exhibit TSS, aplicam-se ao processamento de dados pessoais realizado pela IBM em nome do Cliente. Eventos pandémicos - As partes reconhecem e concordam que eventos pandémicos estao além do controle razoavel das partes e nao é possivel prever (nem é aconselhavel tentar prever) a sua duracgdo, o seu impacto ou a sua extensao (incluindo medidas e recomendagdes que possam ser colocadas em pratica pelos reguladores). Assim, quando as obrigagdes nao monetarias de uma parte nao forem cumpridas, ou forem afetadas e/ou atrasadas e isso for atribuido a um evento pandémico ou aos seus impactos relacionados, sem prejuizo de qualquer outra disposigado no contrato, as partes agiraéo razoavelmente para discutir as obrigagées afetadas, possiveis solugdes alternativas e questées relacionadas de boa fé e documentarao quaisquer mudangas mutuamente acordadas no contrato. Esta 1) Planejamento, 2) as Declaragdes de Trabalho e/ou Descrigées de Servigo referenciadas abaixo ("SOW"), 3) o Anexo e 4) o Contrato especificado neste documento constituem o contrato completo referente aos Servigos e substituem quaisquer comunicag6es prévias, verbais ou por escrito, entre o Cliente e a IBM. Consequentemente, nenhuma das partes esta confiando em qualquer declaragao que nao esteja especificada no contrato completo, incluindo, sem limitagao, quaisquer declaragées relativas a 1) niveis de servigo, horas ou encargos para fornecer qualquer Servico; 2) as experiéncias de outros clientes; ou 3) resultados ou economias que o Cliente possa alcancar. Ao aceitar este Documento de Transa¢ao, o Cliente concorda que recebeu, leu e concorda em ficar vinculado aos termos que compdem o contrato completo, conforme listado aqui. O Cliente aceita os termos deste Documento de Transagao ao 1) solicitar, pagar ou usar o Servigo referenciado neste documento ou ao 2) assina-lo (ou qualquer outro documento que o incorpore por referéncia) manual ou eletronicamente, quando reconhecido por lei, caso a assinatura seja necessaria para qualquer uma das partes. O Cliente aceita cada um dos Documentos Incorporados listados abaixo como se cada um fosse assinado individualmente. O Cliente concorda ainda que os Documentos Incorporados listados abaixo também se aplicam aos Servigos que o Cliente esta adquirindo que estao no escopo deste Planejamento. As partes concordam que sera aplicada a versao dos Documentos Incorporados indicados abaixo e em vigor na data em que a pagina de assinatura foi criada (conforme especificado no rodapé). O Cliente é responsavel por reter uma copia completa dos termos aplicaveis para cada transagao. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 9 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_39',[39],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Documentos Incorporados: Se o Cliente tiver um Contrato de Relacionamento com o Cliente (CRA) ou contrato equivalente em vigor entre a IBM e 0 Cliente, ele regera esta transagao. Caso contrario, o CRA para Servigos neste link aplica-se a esta transagdo e é, por este meio, incorporado ao contrato completo, conforme indicado acima: Acordo de Relacionamento com o Cliente para Servicos 2126-6555 Anexo de Servigos Técnicos para Ofertas de Servicos de Suporte de Tecnologia (TSS) para o 2126-9315 Estado e Governos Locais Declaragao de Trabalho (SOW): Declaragao de Trabalho (SOW) - Extensdo de Suporte de Software 2126-9278 As Descrigdes de Servigo acima podem ser localizadas nos links fornecidos acima. Ao visualizar os Documentos de Transacgao mencionados acima, os equivalentes locais dos documentos correspondentes podem ser visualizados selecionando o pais/idioma local do Cliente, se necessario. Caso algum dos documentos referenciados nao esteja acessivel, solicite uma cépia ao contato de vendas do Cliente. Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 10 of 11').
annex_source_unit('doc_ocs_339_2026',2,'pagina_40',[40],'Technology Lifecycle Services (TLS) IBM Anexo Planejamento Aceite por: Aceite por: BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICOE —_IBM BRASIL ~ Industria, Maquinas e Servigos Ltda. (IBM) SOCIAL (Cliente) Por: Por: Assinatura autorizada / Assinatura Testemunha Assinatura autorizada / Assinatura Testemunha Nome: Nome: Data de assinatura: Data de assinatura: Aceite por: Aceite por: BANCO NACIONAL DE DESENVOLVIME NTO ECONOMICOE —_IBM BRASIL ~ Industria, Maquinas e Servigos Ltda. (IBM) SOCIAL (Cliente) Por: Por: Assinatura autorizada / Assinatura Testemunha Assinatura autorizada / Assinatura Testemunha Nome: Nome: Data de assinatura: Data de assinatura: Contract: ID-00558869 (prepared on 2026-05-21).pdf Page 11 of 11').
contract_annex('contrato_ocs_339_2026',3,'Matriz de Riscos',pages(41,42),'supplementary_onboarding').
onboarding_scope('doc_ocs_339_2026',pages(41,42),'risk_matrix').
annex_document_status('contrato_ocs_339_2026',3,'executed_contract_annex').
annex_source_unit('doc_ocs_339_2026',3,'pagina_41',[41],'Classificação: Ostensivo - Lei nº 13.303/2016 Unidade Gestora: ATI/DESET Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Período sem Diligência da Contratada do objeto contratual cobertura dos Contratada na por culpa da serviços de execução Contratada. suporte e contratual. orientação técnica e aplicação de penalidades. Fatos retardadores ou Período sem Planejamento Contratada impeditivos da cobertura dos empresarial. execução do Contrato serviços de Risco Atinente próprios do risco suporte e Ao Tempo da ordinário da atividade orientação Execução empresarial ou da técnica. execução. Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES serviços de das atividades suporte e necessárias a orientação regular técnica. execução contratual. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do execução do Contrato produto e/ou do que não estejam na serviço. sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. Elaborado por: Revisado por: Sergio Oddone Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 10857-0 Matr. 11816-8 Matr. 09510-9').
annex_source_unit('doc_ocs_339_2026',3,'pagina_42',[42],'Classificação: Ostensivo - Lei nº 13.303/2016 Unidade Gestora: ATI/DESET Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária. Risco da Atividade Variação cambial Aumento do Instrumentos Contratada Empresarial custo do financeiros produto e/ou de proteção cambial do serviço. (hedge). Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição do reajuste anual. índice de custo do reajuste; produto e/ou Contratada, do serviço. se acima do índice de reajuste. Impossibilidade Problemas na Mapeamento de BNDES instalação de operação do customizações e Risco Técnico atualização e/ou software planejamento na e/ou Operacional correção fornecida implementação de nos termos dos melhorias do serviços de suporte, software em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço Responsabilização do Débito ou Ressarcimento, Contratada BNDES por crédito tributário pela Contratada, recolhimento indevido ou fiscal (não ou retenção de em valor menor ou tributário). pagamento e maior que o compensação Risco Tributário necessário, ou ainda com valores a e Fiscal (não de ausência de esta devidos, da tributário). recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. Elaborado por: Revisado por: Sergio Oddone Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO Matr. 10857-0 Matr. 11816-8 Matr. 09510-9').
contract_annex('contrato_ocs_339_2026',4,'Termo de Confidencialidade para Representante Legal',pages(43,46),'supplementary_onboarding').
onboarding_scope('doc_ocs_339_2026',pages(43,46),'representative_confidentiality_term').
annex_source_unit('doc_ocs_339_2026',4,'pagina_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 339/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido, ressalvadas as hipóteses de divulgação exigida por lei ou por ordem de autoridade competente, caso em que o RESPONSÁVEL, sempre que legalmente admitido, comunicará previamente as EMPRESAS do SISTEMA BNDES Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas que estejam marcadas ou identificadas como sigilosas pelas EMPRESAS DO SISTEMA BNDES ou que, por sua natureza, sejam claramente sigilosas, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES 43').
annex_source_unit('doc_ocs_339_2026',4,'pagina_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES IV. Valores e informações de natureza operacional, financeira, administrativa, contábil V. Dados pessoais, especialmente de pessoa natural identificada ou identificável VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 339/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 339/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 339/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 44').
annex_source_unit('doc_ocs_339_2026',4,'pagina_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 339/2026, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão Contrato OCS nº 339/2026 unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 45').
annex_source_unit('doc_ocs_339_2026',4,'pagina_46',[46],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. Cláusula Oitava As obrigações a que alude este instrumento perdurarão pelo prazo de 5 (cinco) anos contados da divulgação de cada informação, inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 339/2026, e abrangem as informações presentes e futuras. Cláusula Nona O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 339/2026. De Acordo, RESPONSÁVEL 46').
contract_annex('contrato_ocs_339_2026',5,'Minuta de Termo de Confidencialidade para Profissionais',pages(47,50),'supplementary_onboarding').
onboarding_scope('doc_ocs_339_2026',pages(47,50),'professional_confidentiality_template').
annex_source_unit('doc_ocs_339_2026',5,'pagina_47',[47],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 339/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido, ressalvadas as hipóteses de divulgação exigida por lei ou por ordem de autoridade competente, caso em que o RESPONSÁVEL, sempre que legalmente admitido, comunicará previamente as EMPRESAS do SISTEMA BNDES Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas que estejam marcadas ou identificadas como sigilosas pelas EMPRESAS DO SISTEMA BNDES ou que, por sua natureza, sejam claramente sigilosas, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, 47').
annex_source_unit('doc_ocs_339_2026',5,'pagina_48',[48],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES IV. Valores e informações de natureza operacional, financeira, administrativa, contábil V. VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 339/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 339/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 339/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. 48').
annex_source_unit('doc_ocs_339_2026',5,'pagina_49',[49],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 339/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. Cláusula Oitava As obrigações a que alude este instrumento perdurarão pelo prazo de 5 (cinco) anos contados da divulgação de cada informação, inclusive após a cessação da prestação 49').
annex_source_unit('doc_ocs_339_2026',5,'pagina_50',[50],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 de serviços objeto do Contrato OCS nº 339/2026, e abrangem as informações presentes e futuras. De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 50').
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_41_104','Risco atinente ao tempo da execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('c339_2026_risk_41_104','doc_ocs_339_2026',41,104).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_41_112','Risco atinente ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('c339_2026_risk_41_112','doc_ocs_339_2026',41,112).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_41_120','Risco atinente ao tempo da execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('c339_2026_risk_41_120','doc_ocs_339_2026',41,120).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_41_128','Risco atinente ao tempo da execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('c339_2026_risk_41_128','doc_ocs_339_2026',41,128).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_42_101','Risco da atividade empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('c339_2026_risk_42_101','doc_ocs_339_2026',42,101).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_42_103','Risco da atividade empresarial','Variação cambial','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('c339_2026_risk_42_103','doc_ocs_339_2026',42,103).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_42_106','Risco da atividade empresarial','Variação da inflação.','Aumento ou diminuição do custo do produto e/ou do serviço.','Previsão de reajuste anual.','BNDES, até o índice de reajuste; Contratada, se acima do índice de reajuste.').
contract_risk_allocation_source('c339_2026_risk_42_106','doc_ocs_339_2026',42,106).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_42_107','Riscos técnicos e operacionais','Impossibilidade instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('c339_2026_risk_42_107','doc_ocs_339_2026',42,107).
contract_risk_allocation('contrato_ocs_339_2026','c339_2026_risk_42_201','Riscos tributários e fiscais','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('c339_2026_risk_42_201','doc_ocs_339_2026',42,201).
annex_document_status('contrato_ocs_339_2026',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_339_2026',4,'clausula_primeira',[43],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 339/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido, ressalvadas as hipóteses de divulgação exigida por lei ou por ordem de autoridade competente, caso em que o RESPONSÁVEL, sempre que legalmente admitido, comunicará previamente as EMPRESAS do SISTEMA BNDES').
annex_documentary_assertion('contrato_ocs_339_2026',4,'clausula_primeira','c339_2026_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_339_2026','c339_2026_annex_iv_clause_1','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 339/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido, ressalvadas as hipóteses de divulgação exigida por lei ou por ordem de autoridade competente, caso em que o RESPONSÁVEL, sempre que legalmente admitido, comunicará previamente as EMPRESAS do SISTEMA BNDES').
clause_of('c339_2026_annex_iv_clause_1','contrato_ocs_339_2026').
annex_provenance('c339_2026_annex_iv_clause_1','doc_ocs_339_2026',4,'clausula_primeira',[43]).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0047','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 339/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido, ressalvadas as hipóteses de divulgação exigida por lei ou por ordem de autoridade competente, caso em que o RESPONSÁVEL, sempre que legalmente admitido, comunicará previamente as EMPRESAS do SISTEMA BNDES').
clause_of('c339_2026_norm_0047','contrato_ocs_339_2026').
annex_provenance('c339_2026_norm_0047','doc_ocs_339_2026',4,'clausula_primeira',[43]).
document_unit_parent('c339_2026_norm_0047','c339_2026_annex_iv_clause_1').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c339_2026_norm_0047','duty_to_act','c339_2026_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c339_2026_norm_0047','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
instance_of('c339_2026_lm_0047','duty_to_act').
instance_of('c339_2026_lm_0047','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0047','c339_2026_norm_0047').
legal_moment_bearer('c339_2026_lm_0047','c339_2026_provider').
legal_moment_action('c339_2026_lm_0047','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c339_2026_lm_0047','none').
legal_moment_part_of_agreement('c339_2026_lm_0047','contrato_ocs_339_2026').
legal_relation_instance('c339_2026_norm_0047','duty_to_act','c339_2026_provider','maintain_confidentiality_of_private_bndes_system_information').
annex_source_unit('doc_ocs_339_2026',2,'protecao_de_processamento_de_dados',[38],'Protegdo de Processamento de Dados - Se o Cliente tiver negociado termos de processamento de dados com a IBM que se aplicam a esta transacgao, esses termos negociados serao aplicados; caso contrario, o Adendo de Processamento de Dados (DPA) da IBM, disponivel em http://ibm.com/dpa, e o Anexo do DPA, disponivel em www.ibm.com/terms/?id=DPA-Exhibit TSS, aplicam-se ao processamento de dados pessoais realizado pela IBM em nome do Cliente.').
contract_clause('contrato_ocs_339_2026','c339_2026_annex_ii_dpa','Anexo II – Proteção de Processamento de Dados (OCR)','Protegdo de Processamento de Dados - Se o Cliente tiver negociado termos de processamento de dados com a IBM que se aplicam a esta transacgao, esses termos negociados serao aplicados; caso contrario, o Adendo de Processamento de Dados (DPA) da IBM, disponivel em http://ibm.com/dpa, e o Anexo do DPA, disponivel em www.ibm.com/terms/?id=DPA-Exhibit TSS, aplicam-se ao processamento de dados pessoais realizado pela IBM em nome do Cliente.').
clause_of('c339_2026_annex_ii_dpa','contrato_ocs_339_2026').
annex_provenance('c339_2026_annex_ii_dpa','doc_ocs_339_2026',2,'protecao_de_processamento_de_dados',[38]).
contract_clause('contrato_ocs_339_2026','c339_2026_norm_0048','Anexo II – Proteção de Processamento de Dados (OCR)','Protegdo de Processamento de Dados - Se o Cliente tiver negociado termos de processamento de dados com a IBM que se aplicam a esta transacgao, esses termos negociados serao aplicados; caso contrario, o Adendo de Processamento de Dados (DPA) da IBM, disponivel em http://ibm.com/dpa, e o Anexo do DPA, disponivel em www.ibm.com/terms/?id=DPA-Exhibit TSS, aplicam-se ao processamento de dados pessoais realizado pela IBM em nome do Cliente.').
clause_of('c339_2026_norm_0048','contrato_ocs_339_2026').
annex_provenance('c339_2026_norm_0048','doc_ocs_339_2026',2,'protecao_de_processamento_de_dados',[38]).
document_unit_parent('c339_2026_norm_0048','c339_2026_annex_ii_dpa').
action_type('apply_applicable_data_processing_terms').
action_label('apply_applicable_data_processing_terms','apply applicable data processing terms').
annex_legal_relation('c339_2026_norm_0048','duty_to_act','c339_2026_provider','apply_applicable_data_processing_terms','if_personal_data_processed_on_customer_behalf','general').
annex_action_target('c339_2026_norm_0048','apply_applicable_data_processing_terms','personal_data').
instance_of('c339_2026_lm_0048','duty_to_act').
instance_of('c339_2026_lm_0048','hsp_burden_or_lack').
legal_moment_source('c339_2026_lm_0048','c339_2026_norm_0048').
legal_moment_bearer('c339_2026_lm_0048','c339_2026_provider').
legal_moment_action('c339_2026_lm_0048','apply_applicable_data_processing_terms').
legal_moment_condition('c339_2026_lm_0048','if_personal_data_processed_on_customer_behalf').
legal_moment_part_of_agreement('c339_2026_lm_0048','contrato_ocs_339_2026').
% Não se afirma execução de obrigações, incidência de risco ou acesso efetivo.
% Matriz de riscos: cenários legíveis selecionados; demais linhas preservadas nas páginas documentais.
