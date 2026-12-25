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

% === ABox: OCS 257/2026 ===
% Fonte exclusiva: documento contratual e seus anexos; TBox congelada.
% Transcrição normalizada; OCR identificado por página. Posições reificadas selecionadas, não exaustivas.
onboarding_ontology('KOA_Service_Contract_TBox.pl','e2db51bbfa979f503f3566069a1d5c7614b84c4bb88cb116a30b46b8550f9e21').
onboarding_source('doc_ocs_257_2026','Contrato_OCS_257_2026.pdf','c226991d8f48a73586def47233dc5638be5958ab4dd9e2857e57c80c989dd554',46).
fkm_document_for_contract('doc_ocs_257_2026','contrato_ocs_257_2026').
source_page('doc_ocs_257_2026',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CONTRATO OCS Nº 257/2026 CONTRATO SAP Nº 4400007101 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede na Rodovia Jornalista Francisco Aguirre Proença, SP 101 – Km 9 – Chácara Assay, Hortolândia/SP – CEP: 13.186-525, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento da Inexigibilidade de Licitação nº 048/2026 - BNDES, autorizado em 02/07/2026, por intermédio da IP ATI/DESET nº 21/2026 de 26/06/2026, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº ccti1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação de serviços de subscrição da solução IBM EntireX for z/OS, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura. 1 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor global de até R$ 1.897.177,26 (um milhão, oitocentos e noventa e sete mil cento e setenta e sete reais e vinte e seis centavos), que serão pagos em 03 (três) parcelas anuais de R$ 632.392,42 (seiscentos e trinta e dois mil trezentos e noventa e dois reais e quarenta e dois centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. 2 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, em 03 (três) parcelas anuais, , por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Para fins de esclarecimento, a rejeição do documento de cobrança ou o desconto de penalidades tributárias não exime o BNDES da obrigação de pagamento da contraprestação devida ao CONTRATADO pelos serviços efetivamente prestados e aceitos pelo BNDES. Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato. Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato; II. número do pedido SAP, a ser informado pelo Gestor do Contrato; III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; 3 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. descrição detalhada do objeto executado e dos respectivos valores; V. período de referência da execução do objeto; VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de contratação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; IX. CNPJ do tomador do serviço: 33.657.248/0001-89; X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Sexto O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de contratação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Sétimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso; II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e 4 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Oitavo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. Parágrafo Nono Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Primeiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará notificação por escrito ao CONTRATADO, descrevendo o inadimplemento identificado e concedendo prazo razoável para que o CONTRATADO sane a irregularidade ou apresente defesa. Não sanado o inadimplemento no prazo concedido, o BNDES poderá solicitar, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias úteis, contados da data da solicitação de devolução, sob pena de pagamento de multa de 0,5% (meio por cento) sobre os valores antecipados, por dia de atraso, até o limite de 10% (dez por cento) do valor global do contrato. Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. 5 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 25/03/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; 6 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 94.858,86 (noventa e quatro mil oitocentos e cinquenta e oito reais e oitenta e seis centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; 7 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado de 10 dias úteis. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. 8 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; 9 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal; XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusiv honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo; XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES; XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato; 10 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. 11 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO e ao BNDES (cada um, "Parte Receptora", e a outra, "Parte Divulgadora") cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 5 (cinco) anos contados da data de divulgação de cada Informação Sigilosa à Parte Receptora: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas; III. sempre que tiver acesso às Informações Sigilosas: a) manter sigilo das Informações Sigilosas, dispensando-lhes o mesmo grau de cuidado que aplica às suas próprias Informações Sigilosas, mas em nenhum caso inferior a um grau razoável de cuidado, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às Informações Sigilosas aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das Informações Sigilosas e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente à Parte Divulgadora qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, 12 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações da Parte Divulgadora para remediar a violação. A Parte Receptora será responsável exclusivamente pelos danos diretos comprovados decorrentes do uso ou apropriação indevida das Informações Sigilosas; IV. entregar à Parte Divulgadora, ao término da vigência deste Contrato, todo e qualquer material de propriedade da Parte Divulgadora, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer Informação sigilosa a que teve acesso no âmbito deste Contrato; V. a parte Receptora deve apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão Informações Sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias 13 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.No que for aplicável, os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. 14 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. 15 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. Parágrafo Sétimo A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, o empregado Daniel da Cunha Schmidt; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e 16 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição. Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. 17 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, sem motivo justificado, e desde que o CONTRATADO tenha sido previamente notificado e não tenha sanado a falha no prazo concedido, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada a 10% (dez por cento) do valor global do contrato. 18 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. Parágrafo Nono As penalidades previstas neste Contrato somente poderão ser aplicadas mediante comprovação do dolo ou da culpa da CONTRATADA pela inexecução contratual, mediante processo administrativo em que sejam assegurados o contraditório e a ampla defesa, nos termos do art. 83 da Lei nº 13.303/2016. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à 19 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais, hipótese em que ficará o BNDES obrigado a ressarcir os custos já dispendidos e comprovados pelo CONTRATADO a título de desmobilização; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação e não tenha providenciado sua atualização em prazo razoável após notificação por escrito por parte do BNDES; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o 20 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. 21 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA Testemunhas: ______________________________ ______________________________ 22 Contrato OCS nº 257/2026 Contratante: BNDES Contratado: IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
source_page('doc_ocs_257_2026',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 1. OBJETO 1.1. Contratação de serviço de subscrição para a solução IBM EntireX for z/OS, para os data centers principal e secundário, conforme as condições constantes destas Especificações Técnicas. 1.2. Além do direito de uso da solução, a subscrição contempla o serviço de suporte técnico e atualização para a solução EntireX for z/OS. 1.3. A solução deve contemplar os softwares conhecidos em contratações anteriores como EntireX e EntireX Developer. O primeiro instalado no mainframe, e o segundo em servidor do ambiente distribuído. 1.4. O quantitativo contratado para o IBM EntireX for Z/OS será de 58 RVU (Resource Value Unit). Este quantitativo deve ser suficiente para o software de mainframe executar em equipamento com 1.146 MIPS. O software instalado no ambiente distribuído deve permitir capacidade máxima de utilização de 22 usuários concorrentes. 1.5. A tabela abaixo destaca o produto, sua quantidade e métrica utilizada: Part Number Produto licenciado Quantidade Métrica D0QMMZX IBM EntireX for z/OS Resource Value Unit 58 RVU Subscription License 2. ESPECIFICAÇÃO DO OBJETO 2.1. O serviço de suporte técnico e atualização contempla: a. Registrar chamados técnicos por telefone e pela internet, por sistema disponibilizado pela CONTRATADA, em caso de problemas de funcionamento ou dúvidas relacionados aos produtos licenciados; b. Receber as últimas versões dos produtos e códigos para correção de erros dos produtos licenciados; c. Atualizar os produtos licenciados para a última versão disponível. Data center Alternativo 2.2. O BNDES utiliza um mainframe de contingência do tipo IBM Z, modelo Z16-A02- 3932-A01, licenciado como CBU (Capacity BackUp), por isso os produtos devem permitir o uso em contingência, quando: 23 Elaborado por: Revisado por: Alexandre Britto Goulart Daniel da Cunha Schmidt Marcio dos Santos Fernandes Coordenador de Serviços David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS a. O mainframe de contingência for ativado para substituir o principal temporariamente, ou seja, em caso de indisponibilidade do mainframe principal, o mainframe CBU pode ser ativado para que todo o processamento seja realizado nele; b. O mainframe de contingência for ativado para testes temporários de contingência. 2.3. O licenciamento do produto no data center alternativo deve permitir a replicação síncrona dos dados do ambiente de produção para uso em caso de indisponibilidade do data center principal (modelo Hot Standby). 2.4. O contrato permite que o BNDES realize tantos testes de recuperação de desastres quanto necessários, sem que haja qualquer limitação quanto à duração de cada teste. 2.5. Os produtos da solução instalados no ambiente distribuído relacionados ao serviço de suporte técnico e atualização seguem a mesma regra de utilização em contingência que os produtos da plataforma de mainframe. Manutenção das licenças perpétuas 2.6. O serviço objeto desta contratação refere-se às licenças no modelo de subscrição do produto IBM EntireX for z/OS. 2.7. Independente da contratação do licenciamento por subscrição, o BNDES mantém suas licenças perpétuas já adquiridas. 3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO 3.1. O contrato terá vigência de 36 meses a contar da data de sua assinatura. 3.2. A prestação do serviço de suporte técnico e atualização iniciará imediatamente após o início da vigência do contrato. 24 Elaborado por: Revisado por: Alexandre Britto Goulart Daniel da Cunha Schmidt Marcio dos Santos Fernandes Coordenador de Serviços David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 4. NÍVEIS DE SERVIÇO 4.1. A CONTRATADA deverá observar os níveis de serviços apresentados no quadro a seguir: Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o funcionamento de Disponibilidade: 24x7 software ou componente crítico, incorrendo em: Início de atendimento: em • Indisponibilidade (total ou até 2 (duas) horas parcial) do ambiente CORRIDAS. • Desempenho do ambiente comprometido Alta (2) Problemas graves que prejudiquem o Disponibilidade: dias úteis funcionamento de software ou (horário comercial das 9h componente, incorrendo em: às 18h) • Software ou componente indisponível ou com Início de atendimento: em funcionamento comprometido. até 2 (duas) horas úteis. • Impacto moderado no ambiente. Média (3) Problemas que criam algumas Disponibilidade: dias úteis restrições à operação do sistema. (horário comercial das 9h às 18h) Início de atendimento: em até 2 (duas) horas úteis. Baixa (4) • Problemas com pouco ou Disponibilidade: dias úteis nenhum impacto (horário comercial das 9h • Serviços de configuração, às 18h) resolução de dúvidas e informações adicionais. Início de atendimento: em até 2 (duas) horas úteis. 4.2. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática. 4.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro. 4.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação. 4.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original. 4.6. O relatório de andamento do atendimento pode ser feito através de relato do andamento no portal que a CONTRATADA disponibilizar para abertura e acompanhamento dos chamados ou encaminhado por e-mail. 25 Elaborado por: Revisado por: Alexandre Britto Goulart Daniel da Cunha Schmidt Marcio dos Santos Fernandes Coordenador de Serviços David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS 4.7. A CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de relatório, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. 4.8. A CONTRATADA deverá facultar ao BNDES acesso aos meios de apuração dos níveis de serviço alcançados, inclusive aos sistemas eletrônicos que os registrem. 5. AJUSTES DE PAGAMENTO 5.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente 5.2. Em caso de frações de hora ou dia, os valores estabelecidos na tabela acima serão calculados proporcionalmente. 5.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes. 5.4. Na hipótese em que a soma dos ressarcimentos exceda o limite de 15% do valor anual, além da aplicação deste percentual, a CONTRATADA poderá incorrer nas penalidades previstas no item 8.1.b. 5.5. Após o pagamento antecipado correspondente ao último período de 12 meses de vigência do contrato, e na ausência de pagamento posterior por parte do BNDES, a CONTRATADA estará sujeita à penalidade descrita no item 8.1.d, por hora de atraso no atendimento dos chamados, sem prejuízo da aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 5.1. 6. CONDIÇÕES DE PAGAMENTO 6.1. O BNDES efetuará o pagamento referente ao serviço de subscrição em prestações anuais e antecipadas, no início da prestação do serviço, observados os limites e condições previstos no Contrato, conforme abaixo: 6.1.1.Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12 26 Elaborado por: Revisado por: Alexandre Britto Goulart Daniel da Cunha Schmidt Marcio dos Santos Fernandes Coordenador de Serviços David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES; 6.1.2.Segundo ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES; 6.1.3.Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES. 6.2. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações por ela prestadas. 6.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA. 7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA 7.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constitui obrigação da CONTRATADA: a. Conforme exposto no item 4.7, a CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de planilha, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando- se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. Abaixo segue a sugestão de modelo de tabela: (A) # INC (B) DESCRIÇÃO (C) SEVERIDADE (D) DT/HR ABERTURA (E) DT/HR RESPOSTA (F) TEMPO DE REAÇÃO (G) SLA OK? 999999.... XXX..... 1, 2 OU 3 DD/MM/AAAA HH:MM DD/MM/AAAA HH:MM (E) - (D) S/N 8. PENALIDADES 8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a 27 Elaborado por: Revisado por: Alexandre Britto Goulart Daniel da Cunha Schmidt Marcio dos Santos Fernandes Coordenador de Serviços David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',28,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS CONTRATADA ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato: a. Advertência; b. Multa de 0,1% sobre o valor global do contrato, por hora de atraso no atendimento dos chamados, até o limite de 10% sobre o valor global do contrato, caso seja ultrapassado o limite previsto no item 5.4; c. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidindo sobre o valor global do contrato, no caso de outros inadimplementos contratuais não previstos no item anterior; d. Multa, conforme o cálculo do item 5.1, para o caso de descumprimento dos níveis de serviço ocorridos no último ano de vigência contratual, em caso de ausência de pagamento posterior por parte do BNDES, conforme o item 5.5. 8.2. O total das multas aplicadas não poderá exceder o montante de 10% (dez por cento) do valor global do Contrato durante a vigência contratual. 9. EQUILÍBRIO ECONÔMICO-FINANCEIRO 9.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001. 9.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES. 10. GARANTIA CONTRATUAL 10.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor global do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. 11. CONFIDENCIALIDADE 11.1. Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, a CONTRATADA deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, 28 Elaborado por: Revisado por: Alexandre Britto Goulart Daniel da Cunha Schmidt Marcio dos Santos Fernandes Coordenador de Serviços David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',29,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO I – ESPECIFICAÇÕES TÉCNICAS necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal. 29 Elaborado por: Revisado por: Alexandre Britto Goulart Daniel da Cunha Schmidt Marcio dos Santos Fernandes Coordenador de Serviços David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Analista de Sistemas ATI/DESET/GPRO ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',30,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 30').
source_page('doc_ocs_257_2026',31,'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 CONTRATO INTERNACIONAL PASSPORT ADVANTAGE IBM CARTA PEDIDO Ao Cliente: BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL Cédigo de Cliente IBM (ICN): 052700 Enderego: AV REPUBLICA DO CHILE, 100 20031-917— RIO DE JANEIRO - RJ CNPJ: 33.657.248/0001-89 Data Base dos Precos 01/03/2026 Data de emissdo deste instrumento: 25/03/2026 Referéncia: Site Passport Advantage IBM N2 7154024 Carta Pedido N2: 21681989 Assunto: Cessdo de Uso de Licenga de Programas IBM Se o presente Documento n@o for entregue assinado a IBM até 24-Abr-2026, esta se reserva 0 direito de recusé-lo. Prezados Senhores, Ratificando nossos entendimentos anteriores, apresentamos as condigdes acordadas para a cessdo de uso de Licenga dos Programas IBM abaixo relacionados: 1. CONFIGURACAO DE PROGRAMAS (*) A IBM envidarad esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relacao a previsdo de entrega. Cédigo do — Prego Total = Vigéncia da Produto Descrigao Qtd. Cobrancga (RS) Renovacgao Assinatura IBM EntireX for z/OS Expira no DOQMMZX Resource Value Unit 58 Anual 1.897.177,26 Término da 36 meses Subscription License Assinatura VALOR TOTAL DA CONFIGURACAO R$ | 1.897.177,26 Carta Pedido N°: 21681989 Pagina 1 de 5 MPC 2011069').
source_page('doc_ocs_257_2026',32,'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 2. TRIBUTOS 2.1 Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tributos incidentes na data-base, de responsabilidade da IBM, com excecdo do IBS (Imposto sobre Bens e Servicos) e da CBS (Contribuigéo sobre Bens e Servicos), que seréo cobrados por ocasido do faturamento e destacados separadamente na Nota Fiscal, conforme a legislacdo aplicavel. 2.2 A IBM e o CLIENTE reconhecem que eventuais alteracdes na legislagdo tributaria, inclusive decorrentes da Reforma Tributaria, como mudangas nas aliquotas, bases ou formas de calculo e recolhimento de tributos, quanto a tributacdo dos itens que integram o custo dos servicos/produtos, ou quanto a qualquer outro aspecto legal, inclusive resultantes de decisdes judiciais ou criagdo e incidéncia de novos tributos, assim como alteracgdes relativas 4 origem/destino dos Produtos, locais de prestagdo dos Servicgos, formas de comercializagdo ou classificagdo tributaria, implicardo a alteragdo dos precos contratados, de forma a refletir 0 aumento ou a diminuigdo efetivamente ocorrido, garantindo o equilibrio econdmico-financeiro. 2.3 Nos contratos de servicos nado devera ser deduzido do valor a pagar junto a IBM qualquer retencgao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de retencdo que devem ser observadas pelos Municipios na edic¢do de regras de retencado de ISS. 2.4 A CONTRATADA realizaré o LICENCIAMENTO e/ou CESSAO DO USO DE SOFTWARE E SEU RESPECTIVO FATURAMENTO pelo seu estabelecimento no Municipio de Hortolandia - Rodovia Jornalista Francisco Aguirre Proenca, S/N , SP-101, KM 09, Chacaréa Assay, inscrita no CNPJ sob 0 n2 33.372.251/0062-78. 3. FATURAMENTO E PAGAMENTO O pagamento dos encargos/precos indicados na clausula 1 acima sera devido contra apresentacao da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que so havera incidéncia de encargos morat6rios caso o referido pagamento nao seja efetivado no periodo abaixo. 3.1. Os encargos moratorios passardo a incidir apds 30 (trinta) dias da data de emissdo da NFF ou Fatura, inclusive. O nao pagamento de quaisquer valores devidos pelo Cliente no periodo acima mencionado implicara a incidéncia dos seguintes encargos moratorios, até a data do efetivo pagamento: * Corregdo Monetaria com base na evolugao do IGP-M (FGV), mais juros de mora de 1% (hum por cento) ao més, ambos calculados "pro rata die"; e * Multa moratéria de 2% (dois por cento) sobre o saldo devedor em atraso. 3.2. As Partes se comprometem a rever o equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposigado de um énus excessivo para qualquer uma delas, refletido nos valores e pregos envolvidos neste Contrato. Entre outros, considera-se caracterizado 0 6nus excessivo quando o valor do Dolar Norte Americano acumular uma variacao positiva ou negativa igual ou superior a 5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior a emissdo do presente instrumento e o dia imediatamente anterior 4 data do faturamento. A variagdo sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informagées do Banco Central do Brasil (SISBACEN), transac¢do PTAX. Carta Pedido N°: 21681989 Pagina 2 de 5 MPC 2011069').
source_page('doc_ocs_257_2026',33,'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 Para efeitos de aplicagado desta clausula, a parte que se considerar em desequilibrio contratual devera notificar a outra até o dia imediatamente anterior 4 emissao da fatura, apresentando as raz6es que justifiquem seu pedido de revisdo. Apds essa data, o desequilibrio contratual ndo mais podera ser invocado em relacao a fatura emitida. Caso as Partes néo cheguem a um acordo quanto aos novos valores e ndo encontrem outra solucdo satisfatéria em 5 (cinco) dias Uteis, contados da data da notificagdo de uma das Partes da ocorréncia do desequilibrio contratual e da caracterizacdo do 6nus excessivo, este instrumento podera ser rescindido por qualquer das Partes, mediante aviso escrito com noventa dias de antecedéncia, aplicando-se os encargos remanescentes devidos. Nos termos da Lei de Liberdade Econémica (Lei n2 13.874/2019) e observada a plena autonomia e vontade das partes, fica reconhecido que a clausula acima, bem como todo o contetdo deste instrumento, foram devidamente discutidos e aprovados durante o processo de negocia¢ao, e refletem a racionalidade econdmica das partes, a liberdade contratual, a paridade, a simetria e os riscos assumidos por cada uma das partes. Dessa forma, toda discussao (judicial, inclusive) devera considerar as disposigdes expressas nesse instrumento e os termos da Lei de Liberdade Econémica (Lei n°? 13.874/2019). 3.3. Os Precos serdo reajustados a cada 12 (doze) meses a partir da data de assinatura deste Contrato, com base na variacdo do {ndice de Precos ao Consumidor Amplo (IPCA) - do Instituto Brasileiro de Geografia e Estatistica (IBGE) ocorrida entre o més anterior 4 Data Base dos Precos e o més anterior ao més em que o reajuste for aplicado. 3.3.1 Caso, durante a vigéncia do presente Instrumento, em decorréncia de alteracao na legislagao vigente, venha a ser possivel o reajuste dos Precos em periodicidade inferior aquela ora pactuada, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, com base na variagdo do IPCA (IBGE) e mantidas as demais condic¢ées previstas neste instrumento. 3.3.2. Caso o IPCA seja extinto, venha a se tornar inaplicavel em virtude de disposi¢do legal ou, por qualquer outro motivo, seja impossivel a sua utilizag&o, as Partes concordam na utilizag&o do [ndice de Precos ao Consumidor da Fundacao Instituto de Pesquisas Econémicas (IPC-FIPE) e caso este também venha a ser extinto ou se torne por qualquer razdo inaplicavel, as Partes concordam na utilizagao de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. 4. CONDICOES CONTRATUAIS 4.1. As condi¢ées da licenga de uso dos Programas IBM objeto do presente encontram-se detalhadas na verséo disponivel, na data de emissdo deste instrumento, dos documentos listados a seguir (i) 0 Acordo Internacional de Licenciamento de Programa (“IPLA"), publicado em https://www.ibm.com/support/customer/csol/terms/?ref=i125-3301-15-10-2021-zz-pt-br ; (ii) os Documentos denominados “Informagao da Licenga” (ou em inglés “IBM License Information Document”) que acompanham os Programas e que podem ser pesquisados por nome dos Programas IBM em http://www- 03.ibm.com/software/sla/sladb.nsf/search/ ;e (iii) 0 Contrato IBM Internacional Passport Advantage ("IBM International Passport Advantage Agreement" ou “IPAA”), publicado em http://www-01.ibm.com/software/passportadvantage/pa_agreements.html. 4.2. Mediante a assinatura do contrato de que trata o item 4.5 o Cliente (i) declara ter tido acesso e ter lido os termos e condigdes do IPLA, da(s) Informagao(des) da Licenca aplicavel(is) e do IPAA; e (ii) reconhece que os Programas IBM licenciados sob o presente instrumento sujeitam-se as disposi¢des do IPLA, da(s) Informacao(des) da Licenga aplicavel(is) e do IPAA. Carta Pedido N°: 21681989 Pagina 3 de 5 MPC 2011069').
source_page('doc_ocs_257_2026',34,'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 4.3. Para os Programas IBM elegiveis 4 subcapacidade, na forma descrita no IPLA, na(s) Informagao(des) da Licencga aplicavel(is) e no IPAA, e conforme detalhado em http:/Awww.ibm.com/software/lotus/passportadvantage/subcaplicensing.html, o Cliente reconhece como condic&o da licenga de uso de mencionados Programas IBM o quanto segue: (i) os Programas IBM elegiveis devem estar contidos na lista dos sistemas operacionais previstos para um ambiente de virtualizagdo e tecnologia de virtualizacdo elegiveis, conforme publicado no site da IBM anteriormente mencionado; e (ii) o ILMT (IBM License Metric Tool) fornecido pela IBM é executavel, conforme informado no site da IBM anteriormente mencionado. “Pei 4.3.1. Os Programas que nao se enquadrarem nos critérios de Capacidade Total. acima, sdo licenciados utilizando os termos 4.3.2. O Cliente realizara a instalagéo da versdo mais recente do ILMT dentro de 90 (noventa) dias apds a assinatura do contrato de que trata 0 item 4.5, para permitir a coleta dos dados de Capacidade de Virtualizacéo pelo Produto de Subcapacidade Elegivel e a geracgdo de Relatdrios de Auditoria de acordo com os termos da Licenga de Subcapacidade, tudo em conformidade com o disposto no IPAA 4.4. Caso seja verificado que o Cliente tenha utilizado qualquer Programa excedendo seu uso autorizado ou se nao estiver em conformidade com os Termos do IPAA, a IBM notificara o Cliente, por escrito, a respeito. O Cliente reconhece que nesta hipétese serdo devidos pelo Cliente os encargos/precos relacionados a: 1) qualquer uso em excesso, 2) Suporte e Subscri¢do de Programas para tal uso em excesso para o menor periodo entre a duracdo de tal uso em excesso ou dois anos e 3) quaisquer encargos adicionais e outras obrigacdes apurados, nos termos das disposicgdes aplicaveis do IPAA. 4.5. Apés a aceitagdo deste Instrumento, o Cliente devera emitir e enviar um contrato, com base neste documento, para assinatura da IBM. 4.5.1. Nos termos da lei aplicavel, incluindo mas nao se limitando a Lei 8.666/93, o contrato ser emitido pelo Cliente refletiré as condigdes deste Instrumento, incorporando-o como parte integrante do contrato especialmente no que diz respeito as condi¢gdes da cessdo de uso das licengas do(s) Programa(s), e incluira as clausulas sobre a completa qualificacao das partes, a forma de contratacao (referéncia ao processo administrativo de licitagdo, dispensa ou inexigibilidade), aceitagdo dos servicos (compativel com o objeto), crédito pelo qual correra a despesa (dotagado orgamentaria e emissdo de nota de empenho), direitos e responsabilidades das partes, casos de rescisdo que poderdo apenas citar o artigo prdprio da lei aplicavel, a legislacdo aplicavel e o foro. 4.5.2. A IBM obriga-se a manter durante toda a execucdo do contrato, a compatibilidade com as suas obrigagdes assumidas e todas as condicdes de habilitagdo e qualificagéo comprovadas quando da assinatura do contrato. 4.5.3. A IBM sera responsavel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos do art. 70 da Lei 8.666/93. Ficam excluidos os danos indiretos, como por exemplo, perda de lucros ou de receita. 4.5.4 A IBM obriga-se a aceitar o aumento ou diminuigdo do valor total do contrato corrigido anualmente até o limite de 25% (vinte e cinco por cento) nos termos da lei aplicavel. 4.6. O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicaveis sdo aplicados a dados pessoais contidos no Conteudo, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protegdo de dados identificadas em Carta Pedido N°: 21681989 Pagina 4 de 5 MPC 2011069').
source_page('doc_ocs_257_2026',35,'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicavel ao Servico pode ser encontrado NO LINK: http://www-03.ibm.com/software/sla/sladb.nsf/sla/dpa/ 5. DISPOSIGOES FINAIS 5.1. Os termos e condic¢ées do presente, em especial aqueles relacionados na clausula 4 acima e os do Suplemento de Garantia Estendida constituem o Acordo completo relativo a cessdo de uso da licencga dos Programas acima e substituem qualquer comunicacao prévia, verbal ou escrita anterior trocada entre as partes. As Partes concordam que este Instrumento podera ser assinado mediante a utilizagdo de assinatura digital, com certificado emitido no padrao ICP-Brasil ou assinatura eletrénica, em conformidade com as disposi¢gées do § 22 do artigo 10 da MP n2 2.200-2 sendo, em qualquer uma das hipoteses, plenamente valida e aceita pelas Partes. de de De Acordo: De Acordo: BNDES: BANCO NACIONAL DE IBM Brasil — Industria, Maquinas e DESENVOLVIMENTO ECONOMICO E Servicgos LTDA. SOCIAL Por, Por, Representante Legal Representante Legal Nome (legivel): Nome (legivel): CPF: CPF: TESTEMUNHAS: Assinatura Assinatura Nome (legivel): Nome (legivel): CPF: CPF: Carta Pedido N°: 21681989 Pagina 5 de 5 MPC 2011069').
source_page('doc_ocs_257_2026',36,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Período sem Diligência da Contratada do objeto contratual cobertura dos Contratada na por culpa da serviços de execução Contratada. suporte e contratual. orientação técnica e aplicação de penalidades. Fatos retardadores ou Período sem Planejamento Contratada impeditivos da cobertura dos empresarial. execução do Contrato serviços de próprios do risco suporte e ordinário da atividade orientação Risco Atinente empresarial ou da técnica. Ao Tempo da execução. Execução Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES serviços de das atividades suporte e necessárias a orientação regular técnica. execução contratual. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do execução do Contrato produto e/ou do que não estejam na serviço. sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 36 Elaborado por: Revisado por: Daniel da Cunha Schmidt Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',37,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência Risco da tributária. Atividade Variação cambial Aumento do Instrumentos Contratada Empresarial financeiros custo do produto e/ou de proteção cambial do serviço. (hedge). Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição do reajuste anual. índice de custo do reajuste; produto e/ou Contratada, do serviço. se acima do índice de reajuste. Impossibilidade Problemas na Mapeamento de BNDES instalação de operação do customizações e atualização e/ou software planejamento na correção fornecida implementação de Risco Técnico nos termos dos melhorias do e/ou Operacional serviços de suporte, software em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço Responsabilização do Débito ou Ressarcimento, Contratada BNDES por crédito tributário pela Contratada, recolhimento indevido ou fiscal (não ou retenção de em valor menor ou tributário). pagamento e Risco Tributário maior que o compensação e Fiscal (não necessário, ou ainda com valores a tributário). de ausência de esta devidos, da recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. 37 Elaborado por: Revisado por: Daniel da Cunha Schmidt Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
source_page('doc_ocs_257_2026',38,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 257/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 38').
source_page('doc_ocs_257_2026',39,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 257/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 257/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 257/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 257/2026, a observância do presente Termo, adotando todas 39').
source_page('doc_ocs_257_2026',40,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 40').
source_page('doc_ocs_257_2026',41,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. Cláusula Oitava As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. Cláusula Nona O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 257/2026. De Acordo, RESPONSÁVEL 41').
source_page('doc_ocs_257_2026',42,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 257/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 42').
source_page('doc_ocs_257_2026',43,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 257/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 257/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 257/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. 43').
source_page('doc_ocs_257_2026',44,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 257/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. Cláusula Oitava As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 257/2026, e abrangem as informações presentes e futuras. 44').
source_page('doc_ocs_257_2026',45,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 45').
source_page('doc_ocs_257_2026',46,'Lista de Assinaturas Sistema SMD / Trâmite: 222788').
source_page_extraction_method('doc_ocs_257_2026',31,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_257_2026',32,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_257_2026',33,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_257_2026',34,'ocr_english_language_model_portuguese_document').
source_page_extraction_method('doc_ocs_257_2026',35,'ocr_english_language_model_portuguese_document').
instance_of('contrato_ocs_257_2026','legal_service_agreement').
instance_of('c257_2026_provider','agent').
instance_of('c257_2026_customer','agent').
contract('contrato_ocs_257_2026').
plays_role('c257_2026_provider','hired_service_provider_role','contrato_ocs_257_2026').
plays_role('c257_2026_customer','service_customer_role','contrato_ocs_257_2026').
contract_metadata('contrato_ocs_257_2026','numero_ocs','257/2026').
contract_metadata_source('contrato_ocs_257_2026','numero_ocs','doc_ocs_257_2026',1).
contract_metadata('contrato_ocs_257_2026','numero_sap','4400007101').
contract_metadata_source('contrato_ocs_257_2026','numero_sap','doc_ocs_257_2026',1).
contract_metadata('contrato_ocs_257_2026','contratado','IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA.').
contract_metadata_source('contrato_ocs_257_2026','contratado','doc_ocs_257_2026',1).
contract_metadata('contrato_ocs_257_2026','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_257_2026','contratante','doc_ocs_257_2026',1).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00001','Preambulo','CONTRATO SAP Nº 4400007101').
clause_of('c257_2026_main_00001','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',1,'Preambulo','CONTRATO SAP Nº 4400007101').
contract_source_location('doc_ocs_257_2026',1,pages([1])).
contract_provenance('c257_2026_main_00001','doc_ocs_257_2026',paragraphs([1])).
contract_provenance_page('c257_2026_main_00001','doc_ocs_257_2026',pages([1])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00002','Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., NA FORMA ABAIXO:').
clause_of('c257_2026_main_00002','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',2,'Preambulo','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_257_2026',2,pages([1])).
contract_provenance('c257_2026_main_00002','doc_ocs_257_2026',paragraphs([2])).
contract_provenance_page('c257_2026_main_00002','doc_ocs_257_2026',pages([1])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00003','Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede na Rodovia Jornalista Francisco Aguirre Proença, SP 101 – Km 9 – Chácara Assay, Hortolândia/SP – CEP: 13.186-525, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento da Inexigibilidade de Licitação nº 048/2026 - BNDES, autorizado em 02/07/2026, por intermédio da IP ATI/DESET nº 21/2026 de 26/06/2026, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº ccti1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c257_2026_main_00003','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',3,'Preambulo','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., com sede na Rodovia Jornalista Francisco Aguirre Proença, SP 101 – Km 9 – Chácara Assay, Hortolândia/SP – CEP: 13.186-525, inscrito(a) no Cadastro Nacional de Pessoas Jurídicas sob o nº 33.372.251/0062-78, doravante denominado(a) simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento da Inexigibilidade de Licitação nº 048/2026 - BNDES, autorizado em 02/07/2026, por intermédio da IP ATI/DESET nº 21/2026 de 26/06/2026, conforme previsão orçamentária sob rubrica n° 3101700020, centro de custo nº ccti1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_257_2026',3,pages([1])).
contract_provenance('c257_2026_main_00003','doc_ocs_257_2026',paragraphs([3])).
contract_provenance_page('c257_2026_main_00003','doc_ocs_257_2026',pages([1])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de subscrição da solução IBM EntireX for z/OS, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c257_2026_main_00004','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de subscrição da solução IBM EntireX for z/OS, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_257_2026',4,pages([1])).
contract_provenance('c257_2026_main_00004','doc_ocs_257_2026',paragraphs([4])).
contract_provenance_page('c257_2026_main_00004','doc_ocs_257_2026',pages([1])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura.').
clause_of('c257_2026_main_00005','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 36 (trinta e seis) meses, a contar da data de sua assinatura.').
contract_source_location('doc_ocs_257_2026',5,pages([1])).
contract_provenance('c257_2026_main_00005','doc_ocs_257_2026',paragraphs([5])).
contract_provenance_page('c257_2026_main_00005','doc_ocs_257_2026',pages([1])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00006','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c257_2026_main_00006','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',6,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_257_2026',6,pages([2])).
contract_provenance('c257_2026_main_00006','doc_ocs_257_2026',paragraphs([6])).
contract_provenance_page('c257_2026_main_00006','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00007','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c257_2026_main_00007','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',7,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_257_2026',7,pages([2])).
contract_provenance('c257_2026_main_00007','doc_ocs_257_2026',paragraphs([7])).
contract_provenance_page('c257_2026_main_00007','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c257_2026_main_00008','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_257_2026',8,pages([2])).
contract_provenance('c257_2026_main_00008','doc_ocs_257_2026',paragraphs([8])).
contract_provenance_page('c257_2026_main_00008','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00009','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c257_2026_main_00009','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',9,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor com o apoio do Fiscal do Contrato, mencionados na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_257_2026',9,pages([2])).
contract_provenance('c257_2026_main_00009','doc_ocs_257_2026',paragraphs([9])).
contract_provenance_page('c257_2026_main_00009','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00010','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor global de até R$ 1.897.177,26 (um milhão, oitocentos e noventa e sete mil cento e setenta e sete reais e vinte e seis centavos), que serão pagos em 03 (três) parcelas anuais de R$ 632.392,42 (seiscentos e trinta e dois mil trezentos e noventa e dois reais e quarenta e dois centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c257_2026_main_00010','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',10,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor global de até R$ 1.897.177,26 (um milhão, oitocentos e noventa e sete mil cento e setenta e sete reais e vinte e seis centavos), que serão pagos em 03 (três) parcelas anuais de R$ 632.392,42 (seiscentos e trinta e dois mil trezentos e noventa e dois reais e quarenta e dois centavos), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_257_2026',10,pages([2])).
contract_provenance('c257_2026_main_00010','doc_ocs_257_2026',paragraphs([10])).
contract_provenance_page('c257_2026_main_00010','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00011','CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c257_2026_main_00011','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',11,'CLÁUSULA SEXTA – PREÇO','Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_257_2026',11,pages([2])).
contract_provenance('c257_2026_main_00011','doc_ocs_257_2026',paragraphs([11])).
contract_provenance_page('c257_2026_main_00011','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00012','CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c257_2026_main_00012','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',12,'CLÁUSULA SEXTA – PREÇO','Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_257_2026',12,pages([2])).
contract_provenance('c257_2026_main_00012','doc_ocs_257_2026',paragraphs([12])).
contract_provenance_page('c257_2026_main_00012','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00013','CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c257_2026_main_00013','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',13,'CLÁUSULA SEXTA – PREÇO','Parágrafo Terceiro O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_257_2026',13,pages([2])).
contract_provenance('c257_2026_main_00013','doc_ocs_257_2026',paragraphs([13])).
contract_provenance_page('c257_2026_main_00013','doc_ocs_257_2026',pages([2])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00014','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em 03 (três) parcelas anuais, , por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c257_2026_main_00014','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',14,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, em 03 (três) parcelas anuais, , por meio de crédito em conta bancária, em até 10 (dez) dias úteis a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa desta: fatura, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_257_2026',14,pages([3])).
contract_provenance('c257_2026_main_00014','doc_ocs_257_2026',paragraphs([14])).
contract_provenance_page('c257_2026_main_00014','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00015','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c257_2026_main_00015','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',15,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento dos tributos, se a legislação tributária assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_257_2026',15,pages([3])).
contract_provenance('c257_2026_main_00015','doc_ocs_257_2026',paragraphs([15])).
contract_provenance_page('c257_2026_main_00015','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00016','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Para fins de esclarecimento, a rejeição do documento de cobrança ou o desconto de penalidades tributárias não exime o BNDES da obrigação de pagamento da contraprestação devida ao CONTRATADO pelos serviços efetivamente prestados e aceitos pelo BNDES.').
clause_of('c257_2026_main_00016','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',16,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Para fins de esclarecimento, a rejeição do documento de cobrança ou o desconto de penalidades tributárias não exime o BNDES da obrigação de pagamento da contraprestação devida ao CONTRATADO pelos serviços efetivamente prestados e aceitos pelo BNDES.').
contract_source_location('doc_ocs_257_2026',16,pages([3])).
contract_provenance('c257_2026_main_00016','doc_ocs_257_2026',paragraphs([16])).
contract_provenance_page('c257_2026_main_00016','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00017','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
clause_of('c257_2026_main_00017','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',17,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Terceiro Para toda efetivação de pagamento, o Contratado deverá protocolar o documento fiscal ou equivalente em meio digital em sistema eletrônico próprio do BNDES, observadas as orientações vigentes do Contratante. Documentos em meio físico não serão aceitos, salvo previsão expressa no instrumento convocatório ou no contrato.').
contract_source_location('doc_ocs_257_2026',17,pages([3])).
contract_provenance('c257_2026_main_00017','doc_ocs_257_2026',paragraphs([17])).
contract_provenance_page('c257_2026_main_00017','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00018','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c257_2026_main_00018','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',18,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quarto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_257_2026',18,pages([3])).
contract_provenance('c257_2026_main_00018','doc_ocs_257_2026',paragraphs([18])).
contract_provenance_page('c257_2026_main_00018','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00019','CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
clause_of('c257_2026_main_00019','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',19,'CLÁUSULA SÉTIMA – PAGAMENTO','I. número da Ordem de Compra/Serviço – OCS ou número SAP do Contrato;').
contract_source_location('doc_ocs_257_2026',19,pages([3])).
contract_provenance('c257_2026_main_00019','doc_ocs_257_2026',paragraphs([19])).
contract_provenance_page('c257_2026_main_00019','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00020','CLÁUSULA SÉTIMA – PAGAMENTO','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c257_2026_main_00020','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',20,'CLÁUSULA SÉTIMA – PAGAMENTO','II. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_257_2026',20,pages([3])).
contract_provenance('c257_2026_main_00020','doc_ocs_257_2026',paragraphs([20])).
contract_provenance_page('c257_2026_main_00020','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00021','CLÁUSULA SÉTIMA – PAGAMENTO','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c257_2026_main_00021','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',21,'CLÁUSULA SÉTIMA – PAGAMENTO','III. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_257_2026',21,pages([3])).
contract_provenance('c257_2026_main_00021','doc_ocs_257_2026',paragraphs([21])).
contract_provenance_page('c257_2026_main_00021','doc_ocs_257_2026',pages([3])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00022','CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c257_2026_main_00022','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',22,'CLÁUSULA SÉTIMA – PAGAMENTO','IV. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_257_2026',22,pages([4])).
contract_provenance('c257_2026_main_00022','doc_ocs_257_2026',paragraphs([22])).
contract_provenance_page('c257_2026_main_00022','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00023','CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
clause_of('c257_2026_main_00023','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',23,'CLÁUSULA SÉTIMA – PAGAMENTO','V. período de referência da execução do objeto;').
contract_source_location('doc_ocs_257_2026',23,pages([4])).
contract_provenance('c257_2026_main_00023','doc_ocs_257_2026',paragraphs([23])).
contract_provenance_page('c257_2026_main_00023','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00024','CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de contratação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c257_2026_main_00024','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',24,'CLÁUSULA SÉTIMA – PAGAMENTO','VI. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de contratação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_257_2026',24,pages([4])).
contract_provenance('c257_2026_main_00024','doc_ocs_257_2026',paragraphs([24])).
contract_provenance_page('c257_2026_main_00024','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00025','CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c257_2026_main_00025','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',25,'CLÁUSULA SÉTIMA – PAGAMENTO','VII. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_257_2026',25,pages([4])).
contract_provenance('c257_2026_main_00025','doc_ocs_257_2026',paragraphs([25])).
contract_provenance_page('c257_2026_main_00025','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00026','CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c257_2026_main_00026','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',26,'CLÁUSULA SÉTIMA – PAGAMENTO','VIII. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_257_2026',26,pages([4])).
contract_provenance('c257_2026_main_00026','doc_ocs_257_2026',paragraphs([26])).
contract_provenance_page('c257_2026_main_00026','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00027','CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c257_2026_main_00027','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',27,'CLÁUSULA SÉTIMA – PAGAMENTO','IX. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_257_2026',27,pages([4])).
contract_provenance('c257_2026_main_00027','doc_ocs_257_2026',paragraphs([27])).
contract_provenance_page('c257_2026_main_00027','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00028','CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c257_2026_main_00028','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',28,'CLÁUSULA SÉTIMA – PAGAMENTO','X. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_257_2026',28,pages([4])).
contract_provenance('c257_2026_main_00028','doc_ocs_257_2026',paragraphs([28])).
contract_provenance_page('c257_2026_main_00028','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00029','CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
clause_of('c257_2026_main_00029','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',29,'CLÁUSULA SÉTIMA – PAGAMENTO','XI. código do serviço, nos termos da legislação vigente, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; e').
contract_source_location('doc_ocs_257_2026',29,pages([4])).
contract_provenance('c257_2026_main_00029','doc_ocs_257_2026',paragraphs([29])).
contract_provenance_page('c257_2026_main_00029','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00030','CLÁUSULA SÉTIMA – PAGAMENTO','XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c257_2026_main_00030','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',30,'CLÁUSULA SÉTIMA – PAGAMENTO','XII. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_257_2026',30,pages([4])).
contract_provenance('c257_2026_main_00030','doc_ocs_257_2026',paragraphs([30])).
contract_provenance_page('c257_2026_main_00030','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00031','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c257_2026_main_00031','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',31,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Quinto Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_257_2026',31,pages([4])).
contract_provenance('c257_2026_main_00031','doc_ocs_257_2026',paragraphs([31])).
contract_provenance_page('c257_2026_main_00031','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00032','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de contratação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c257_2026_main_00032','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',32,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sexto O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação tributária onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de contratação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_257_2026',32,pages([4])).
contract_provenance('c257_2026_main_00032','doc_ocs_257_2026',paragraphs([32])).
contract_provenance_page('c257_2026_main_00032','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00033','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c257_2026_main_00033','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',33,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Sétimo Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_257_2026',33,pages([4])).
contract_provenance('c257_2026_main_00033','doc_ocs_257_2026',paragraphs([33])).
contract_provenance_page('c257_2026_main_00033','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00034','CLÁUSULA SÉTIMA – PAGAMENTO','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c257_2026_main_00034','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',34,'CLÁUSULA SÉTIMA – PAGAMENTO','I. declaração assinada por um representante legal de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_257_2026',34,pages([4])).
contract_provenance('c257_2026_main_00034','doc_ocs_257_2026',paragraphs([34])).
contract_provenance_page('c257_2026_main_00034','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00035','CLÁUSULA SÉTIMA – PAGAMENTO','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c257_2026_main_00035','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',35,'CLÁUSULA SÉTIMA – PAGAMENTO','II. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_257_2026',35,pages([4])).
contract_provenance('c257_2026_main_00035','doc_ocs_257_2026',paragraphs([35])).
contract_provenance_page('c257_2026_main_00035','doc_ocs_257_2026',pages([4])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00036','CLÁUSULA SÉTIMA – PAGAMENTO','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c257_2026_main_00036','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',36,'CLÁUSULA SÉTIMA – PAGAMENTO','III. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_257_2026',36,pages([5])).
contract_provenance('c257_2026_main_00036','doc_ocs_257_2026',paragraphs([36])).
contract_provenance_page('c257_2026_main_00036','doc_ocs_257_2026',pages([5])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00037','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c257_2026_main_00037','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',37,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Oitavo Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_257_2026',37,pages([5])).
contract_provenance('c257_2026_main_00037','doc_ocs_257_2026',paragraphs([37])).
contract_provenance_page('c257_2026_main_00037','doc_ocs_257_2026',pages([5])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00038','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c257_2026_main_00038','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',38,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Nono Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_257_2026',38,pages([5])).
contract_provenance('c257_2026_main_00038','doc_ocs_257_2026',paragraphs([38])).
contract_provenance_page('c257_2026_main_00038','doc_ocs_257_2026',pages([5])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00039','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c257_2026_main_00039','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',39,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_257_2026',39,pages([5])).
contract_provenance('c257_2026_main_00039','doc_ocs_257_2026',paragraphs([39])).
contract_provenance_page('c257_2026_main_00039','doc_ocs_257_2026',pages([5])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00040','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará notificação por escrito ao CONTRATADO, descrevendo o inadimplemento identificado e concedendo prazo razoável para que o CONTRATADO sane a irregularidade ou apresente defesa. Não sanado o inadimplemento no prazo concedido, o BNDES poderá solicitar, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias úteis, contados da data da solicitação de devolução, sob pena de pagamento de multa de 0,5% (meio por cento) sobre os valores antecipados, por dia de atraso, até o limite de 10% (dez por cento) do valor global do contrato.').
clause_of('c257_2026_main_00040','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',40,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Primeiro No caso de inadimplemento total ou parcial do presente Contrato, o BNDES enviará notificação por escrito ao CONTRATADO, descrevendo o inadimplemento identificado e concedendo prazo razoável para que o CONTRATADO sane a irregularidade ou apresente defesa. Não sanado o inadimplemento no prazo concedido, o BNDES poderá solicitar, conforme o caso, a devolução total ou proporcional dos valores antecipados, que deverá ocorrer no prazo de até 10 (dez) dias úteis, contados da data da solicitação de devolução, sob pena de pagamento de multa de 0,5% (meio por cento) sobre os valores antecipados, por dia de atraso, até o limite de 10% (dez por cento) do valor global do contrato.').
contract_source_location('doc_ocs_257_2026',40,pages([5])).
contract_provenance('c257_2026_main_00040','doc_ocs_257_2026',paragraphs([40])).
contract_provenance_page('c257_2026_main_00040','doc_ocs_257_2026',pages([5])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00041','CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c257_2026_main_00041','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',41,'CLÁUSULA SÉTIMA – PAGAMENTO','Parágrafo Décimo Segundo Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_257_2026',41,pages([5])).
contract_provenance('c257_2026_main_00041','doc_ocs_257_2026',paragraphs([41])).
contract_provenance_page('c257_2026_main_00041','doc_ocs_257_2026',pages([5])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00042','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c257_2026_main_00042','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',42,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_257_2026',42,pages([5])).
contract_provenance('c257_2026_main_00042','doc_ocs_257_2026',paragraphs([42])).
contract_provenance_page('c257_2026_main_00042','doc_ocs_257_2026',pages([5])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00043','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 25/03/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c257_2026_main_00043','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',43,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 25/03/2026, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice Custo da Tecnologia da Informação - ICTI, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_257_2026',43,pages([6])).
contract_provenance('c257_2026_main_00043','doc_ocs_257_2026',paragraphs([43])).
contract_provenance_page('c257_2026_main_00043','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00044','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c257_2026_main_00044','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',44,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_257_2026',44,pages([6])).
contract_provenance('c257_2026_main_00044','doc_ocs_257_2026',paragraphs([44])).
contract_provenance_page('c257_2026_main_00044','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00045','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c257_2026_main_00045','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',45,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_257_2026',45,pages([6])).
contract_provenance('c257_2026_main_00045','doc_ocs_257_2026',paragraphs([45])).
contract_provenance_page('c257_2026_main_00045','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00046','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c257_2026_main_00046','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',46,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_257_2026',46,pages([6])).
contract_provenance('c257_2026_main_00046','doc_ocs_257_2026',paragraphs([46])).
contract_provenance_page('c257_2026_main_00046','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00047','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c257_2026_main_00047','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',47,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_257_2026',47,pages([6])).
contract_provenance('c257_2026_main_00047','doc_ocs_257_2026',paragraphs([47])).
contract_provenance_page('c257_2026_main_00047','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00048','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c257_2026_main_00048','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',48,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_257_2026',48,pages([6])).
contract_provenance('c257_2026_main_00048','doc_ocs_257_2026',paragraphs([48])).
contract_provenance_page('c257_2026_main_00048','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00049','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c257_2026_main_00049','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',49,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_257_2026',49,pages([6])).
contract_provenance('c257_2026_main_00049','doc_ocs_257_2026',paragraphs([49])).
contract_provenance_page('c257_2026_main_00049','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00050','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c257_2026_main_00050','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',50,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_257_2026',50,pages([6])).
contract_provenance('c257_2026_main_00050','doc_ocs_257_2026',paragraphs([50])).
contract_provenance_page('c257_2026_main_00050','doc_ocs_257_2026',pages([6])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c257_2026_main_00051','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_257_2026',51,pages([7])).
contract_provenance('c257_2026_main_00051','doc_ocs_257_2026',paragraphs([51])).
contract_provenance_page('c257_2026_main_00051','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c257_2026_main_00052','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_257_2026',52,pages([7])).
contract_provenance('c257_2026_main_00052','doc_ocs_257_2026',paragraphs([52])).
contract_provenance_page('c257_2026_main_00052','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c257_2026_main_00053','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, não fará jus aos efeitos retroativos ou, caso o Contrato esteja encerrado, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_257_2026',53,pages([7])).
contract_provenance('c257_2026_main_00053','doc_ocs_257_2026',paragraphs([53])).
contract_provenance_page('c257_2026_main_00053','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00054','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c257_2026_main_00054','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',54,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_257_2026',54,pages([7])).
contract_provenance('c257_2026_main_00054','doc_ocs_257_2026',paragraphs([54])).
contract_provenance_page('c257_2026_main_00054','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00055','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c257_2026_main_00055','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',55,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_257_2026',55,pages([7])).
contract_provenance('c257_2026_main_00055','doc_ocs_257_2026',paragraphs([55])).
contract_provenance_page('c257_2026_main_00055','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00056','CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c257_2026_main_00056','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',56,'CLÁUSULA NONA – MATRIZ DE RISCOS','Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_257_2026',56,pages([7])).
contract_provenance('c257_2026_main_00056','doc_ocs_257_2026',paragraphs([56])).
contract_provenance_page('c257_2026_main_00056','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00057','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 94.858,86 (noventa e quatro mil oitocentos e cinquenta e oito reais e oitenta e seis centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c257_2026_main_00057','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',57,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 94.858,86 (noventa e quatro mil oitocentos e cinquenta e oito reais e oitenta e seis centavos), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_257_2026',57,pages([7])).
contract_provenance('c257_2026_main_00057','doc_ocs_257_2026',paragraphs([57])).
contract_provenance_page('c257_2026_main_00057','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00058','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c257_2026_main_00058','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',58,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_257_2026',58,pages([7])).
contract_provenance('c257_2026_main_00058','doc_ocs_257_2026',paragraphs([58])).
contract_provenance_page('c257_2026_main_00058','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00059','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
clause_of('c257_2026_main_00059','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',59,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO;').
contract_source_location('doc_ocs_257_2026',59,pages([7])).
contract_provenance('c257_2026_main_00059','doc_ocs_257_2026',paragraphs([59])).
contract_provenance_page('c257_2026_main_00059','doc_ocs_257_2026',pages([7])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00060','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c257_2026_main_00060','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',60,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_257_2026',60,pages([8])).
contract_provenance('c257_2026_main_00060','doc_ocs_257_2026',paragraphs([60])).
contract_provenance_page('c257_2026_main_00060','doc_ocs_257_2026',pages([8])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00061','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c257_2026_main_00061','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',61,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_257_2026',61,pages([8])).
contract_provenance('c257_2026_main_00061','doc_ocs_257_2026',paragraphs([61])).
contract_provenance_page('c257_2026_main_00061','doc_ocs_257_2026',pages([8])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00062','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c257_2026_main_00062','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',62,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_257_2026',62,pages([8])).
contract_provenance('c257_2026_main_00062','doc_ocs_257_2026',paragraphs([62])).
contract_provenance_page('c257_2026_main_00062','doc_ocs_257_2026',pages([8])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00063','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c257_2026_main_00063','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',63,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_257_2026',63,pages([8])).
contract_provenance('c257_2026_main_00063','doc_ocs_257_2026',paragraphs([63])).
contract_provenance_page('c257_2026_main_00063','doc_ocs_257_2026',pages([8])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00064','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado de 10 dias úteis.').
clause_of('c257_2026_main_00064','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',64,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado de 10 dias úteis.').
contract_source_location('doc_ocs_257_2026',64,pages([8])).
contract_provenance('c257_2026_main_00064','doc_ocs_257_2026',paragraphs([64])).
contract_provenance_page('c257_2026_main_00064','doc_ocs_257_2026',pages([8])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00065','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c257_2026_main_00065','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',65,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_257_2026',65,pages([8])).
contract_provenance('c257_2026_main_00065','doc_ocs_257_2026',paragraphs([65])).
contract_provenance_page('c257_2026_main_00065','doc_ocs_257_2026',pages([8])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00066','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
clause_of('c257_2026_main_00066','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',66,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Quinto A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_257_2026',66,pages([9])).
contract_provenance('c257_2026_main_00066','doc_ocs_257_2026',paragraphs([66])).
contract_provenance_page('c257_2026_main_00066','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00067','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c257_2026_main_00067','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',67,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_257_2026',67,pages([9])).
contract_provenance('c257_2026_main_00067','doc_ocs_257_2026',paragraphs([67])).
contract_provenance_page('c257_2026_main_00067','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00068','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c257_2026_main_00068','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',68,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_257_2026',68,pages([9])).
contract_provenance('c257_2026_main_00068','doc_ocs_257_2026',paragraphs([68])).
contract_provenance_page('c257_2026_main_00068','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c257_2026_main_00069','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',69,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_257_2026',69,pages([9])).
contract_provenance('c257_2026_main_00069','doc_ocs_257_2026',paragraphs([69])).
contract_provenance_page('c257_2026_main_00069','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c257_2026_main_00070','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_257_2026',70,pages([9])).
contract_provenance('c257_2026_main_00070','doc_ocs_257_2026',paragraphs([70])).
contract_provenance_page('c257_2026_main_00070','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c257_2026_main_00071','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_257_2026',71,pages([9])).
contract_provenance('c257_2026_main_00071','doc_ocs_257_2026',paragraphs([71])).
contract_provenance_page('c257_2026_main_00071','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c257_2026_main_00072','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_257_2026',72,pages([9])).
contract_provenance('c257_2026_main_00072','doc_ocs_257_2026',paragraphs([72])).
contract_provenance_page('c257_2026_main_00072','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c257_2026_main_00073','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_257_2026',73,pages([9])).
contract_provenance('c257_2026_main_00073','doc_ocs_257_2026',paragraphs([73])).
contract_provenance_page('c257_2026_main_00073','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c257_2026_main_00074','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_257_2026',74,pages([9])).
contract_provenance('c257_2026_main_00074','doc_ocs_257_2026',paragraphs([74])).
contract_provenance_page('c257_2026_main_00074','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00075','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c257_2026_main_00075','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',75,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_257_2026',75,pages([9])).
contract_provenance('c257_2026_main_00075','doc_ocs_257_2026',paragraphs([75])).
contract_provenance_page('c257_2026_main_00075','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00076','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c257_2026_main_00076','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',76,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_257_2026',76,pages([9])).
contract_provenance('c257_2026_main_00076','doc_ocs_257_2026',paragraphs([76])).
contract_provenance_page('c257_2026_main_00076','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00077','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c257_2026_main_00077','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',77,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','II. comunicar a imposição, de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_257_2026',77,pages([9])).
contract_provenance('c257_2026_main_00077','doc_ocs_257_2026',paragraphs([77])).
contract_provenance_page('c257_2026_main_00077','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00078','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
clause_of('c257_2026_main_00078','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',78,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução ou de materiais empregados;').
contract_source_location('doc_ocs_257_2026',78,pages([9])).
contract_provenance('c257_2026_main_00078','doc_ocs_257_2026',paragraphs([78])).
contract_provenance_page('c257_2026_main_00078','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00079','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c257_2026_main_00079','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',79,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_257_2026',79,pages([9])).
contract_provenance('c257_2026_main_00079','doc_ocs_257_2026',paragraphs([79])).
contract_provenance_page('c257_2026_main_00079','doc_ocs_257_2026',pages([9])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00080','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c257_2026_main_00080','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',80,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_257_2026',80,pages([10])).
contract_provenance('c257_2026_main_00080','doc_ocs_257_2026',paragraphs([80])).
contract_provenance_page('c257_2026_main_00080','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00081','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c257_2026_main_00081','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',81,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_257_2026',81,pages([10])).
contract_provenance('c257_2026_main_00081','doc_ocs_257_2026',paragraphs([81])).
contract_provenance_page('c257_2026_main_00081','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00082','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c257_2026_main_00082','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',82,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_257_2026',82,pages([10])).
contract_provenance('c257_2026_main_00082','doc_ocs_257_2026',paragraphs([82])).
contract_provenance_page('c257_2026_main_00082','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00083','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c257_2026_main_00083','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',83,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_257_2026',83,pages([10])).
contract_provenance('c257_2026_main_00083','doc_ocs_257_2026',paragraphs([83])).
contract_provenance_page('c257_2026_main_00083','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00084','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c257_2026_main_00084','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',84,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_257_2026',84,pages([10])).
contract_provenance('c257_2026_main_00084','doc_ocs_257_2026',paragraphs([84])).
contract_provenance_page('c257_2026_main_00084','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c257_2026_main_00085','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_257_2026',85,pages([10])).
contract_provenance('c257_2026_main_00085','doc_ocs_257_2026',paragraphs([85])).
contract_provenance_page('c257_2026_main_00085','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c257_2026_main_00086','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_257_2026',86,pages([10])).
contract_provenance('c257_2026_main_00086','doc_ocs_257_2026',paragraphs([86])).
contract_provenance_page('c257_2026_main_00086','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
clause_of('c257_2026_main_00087','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_257_2026',87,pages([10])).
contract_provenance('c257_2026_main_00087','doc_ocs_257_2026',paragraphs([87])).
contract_provenance_page('c257_2026_main_00087','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusiv honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
clause_of('c257_2026_main_00088','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIII. garantir que o objeto do Contrato não infringe quaisquer direitos autorais, patentes ou registros, inclusive marcas, know-how ou trade-secrets, sendo responsável pelos prejuízos, inclusiv honorários de advogado, custas e despesas decorrentes de qualquer medida ou processo judicial ou administrativo iniciado em face do BNDES, por acusação da espécie, podendo o CONTRATADO ser instado a intervir no processo;').
contract_source_location('doc_ocs_257_2026',88,pages([10])).
contract_provenance('c257_2026_main_00088','doc_ocs_257_2026',paragraphs([88])).
contract_provenance_page('c257_2026_main_00088','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
clause_of('c257_2026_main_00089','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XIV. responsabilizar-se pelo cumprimento das normas de segurança das dependências do BNDES por parte dos profissionais alocados na execução dos serviços, quanto ao porte de identificação e à utilização dos acessos indicados pelo BNDES;').
contract_source_location('doc_ocs_257_2026',89,pages([10])).
contract_provenance('c257_2026_main_00089','doc_ocs_257_2026',paragraphs([89])).
contract_provenance_page('c257_2026_main_00089','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c257_2026_main_00090','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
contract_source_location('doc_ocs_257_2026',90,pages([10])).
contract_provenance('c257_2026_main_00090','doc_ocs_257_2026',paragraphs([90])).
contract_provenance_page('c257_2026_main_00090','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00091','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c257_2026_main_00091','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',91,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_257_2026',91,pages([11])).
contract_provenance('c257_2026_main_00091','doc_ocs_257_2026',paragraphs([91])).
contract_provenance_page('c257_2026_main_00091','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00092','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c257_2026_main_00092','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',92,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_257_2026',92,pages([11])).
contract_provenance('c257_2026_main_00092','doc_ocs_257_2026',paragraphs([92])).
contract_provenance_page('c257_2026_main_00092','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00093','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c257_2026_main_00093','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',93,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_257_2026',93,pages([11])).
contract_provenance('c257_2026_main_00093','doc_ocs_257_2026',paragraphs([93])).
contract_provenance_page('c257_2026_main_00093','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00094','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c257_2026_main_00094','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',94,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_257_2026',94,pages([11])).
contract_provenance('c257_2026_main_00094','doc_ocs_257_2026',paragraphs([94])).
contract_provenance_page('c257_2026_main_00094','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00095','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c257_2026_main_00095','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',95,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_257_2026',95,pages([11])).
contract_provenance('c257_2026_main_00095','doc_ocs_257_2026',paragraphs([95])).
contract_provenance_page('c257_2026_main_00095','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00096','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c257_2026_main_00096','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',96,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_257_2026',96,pages([11])).
contract_provenance('c257_2026_main_00096','doc_ocs_257_2026',paragraphs([96])).
contract_provenance_page('c257_2026_main_00096','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00097','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c257_2026_main_00097','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',97,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_257_2026',97,pages([11])).
contract_provenance('c257_2026_main_00097','doc_ocs_257_2026',paragraphs([97])).
contract_provenance_page('c257_2026_main_00097','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00098','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c257_2026_main_00098','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',98,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_257_2026',98,pages([11])).
contract_provenance('c257_2026_main_00098','doc_ocs_257_2026',paragraphs([98])).
contract_provenance_page('c257_2026_main_00098','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00099','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c257_2026_main_00099','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',99,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_257_2026',99,pages([11])).
contract_provenance('c257_2026_main_00099','doc_ocs_257_2026',paragraphs([99])).
contract_provenance_page('c257_2026_main_00099','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00100','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c257_2026_main_00100','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',100,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_257_2026',100,pages([11])).
contract_provenance('c257_2026_main_00100','doc_ocs_257_2026',paragraphs([100])).
contract_provenance_page('c257_2026_main_00100','doc_ocs_257_2026',pages([11])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00101','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c257_2026_main_00101','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',101,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_257_2026',101,pages([12])).
contract_provenance('c257_2026_main_00101','doc_ocs_257_2026',paragraphs([101])).
contract_provenance_page('c257_2026_main_00101','doc_ocs_257_2026',pages([12])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00102','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c257_2026_main_00102','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',102,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_257_2026',102,pages([12])).
contract_provenance('c257_2026_main_00102','doc_ocs_257_2026',paragraphs([102])).
contract_provenance_page('c257_2026_main_00102','doc_ocs_257_2026',pages([12])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00103','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c257_2026_main_00103','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',103,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_257_2026',103,pages([12])).
contract_provenance('c257_2026_main_00103','doc_ocs_257_2026',paragraphs([103])).
contract_provenance_page('c257_2026_main_00103','doc_ocs_257_2026',pages([12])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00104','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO e ao BNDES (cada um, "Parte Receptora", e a outra, "Parte Divulgadora") cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 5 (cinco) anos contados da data de divulgação de cada Informação Sigilosa à Parte Receptora:').
clause_of('c257_2026_main_00104','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',104,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO e ao BNDES (cada um, "Parte Receptora", e a outra, "Parte Divulgadora") cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão pelo prazo de 5 (cinco) anos contados da data de divulgação de cada Informação Sigilosa à Parte Receptora:').
contract_source_location('doc_ocs_257_2026',104,pages([12])).
contract_provenance('c257_2026_main_00104','doc_ocs_257_2026',paragraphs([104])).
contract_provenance_page('c257_2026_main_00104','doc_ocs_257_2026',pages([12])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00105','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c257_2026_main_00105','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',105,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_257_2026',105,pages([12])).
contract_provenance('c257_2026_main_00105','doc_ocs_257_2026',paragraphs([105])).
contract_provenance_page('c257_2026_main_00105','doc_ocs_257_2026',pages([12])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00106','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas;').
clause_of('c257_2026_main_00106','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',106,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','II. não acessar Informações Sigilosas da Parte Divulgadora, salvo quando previamente autorizado por escrito. Para fins deste Contrato, consideram-se "Informações Sigilosas" aquelas que estejam marcadas ou identificadas como sigilosas pela Parte Divulgadora, ou que, pela sua natureza, sejam claramente sigilosas;').
contract_source_location('doc_ocs_257_2026',106,pages([12])).
contract_provenance('c257_2026_main_00106','doc_ocs_257_2026',paragraphs([106])).
contract_provenance_page('c257_2026_main_00106','doc_ocs_257_2026',pages([12])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00107','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às Informações Sigilosas: a) manter sigilo das Informações Sigilosas, dispensando-lhes o mesmo grau de cuidado que aplica às suas próprias Informações Sigilosas, mas em nenhum caso inferior a um grau razoável de cuidado, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às Informações Sigilosas aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das Informações Sigilosas e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente à Parte Divulgadora qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão,').
clause_of('c257_2026_main_00107','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',107,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','III. sempre que tiver acesso às Informações Sigilosas: a) manter sigilo das Informações Sigilosas, dispensando-lhes o mesmo grau de cuidado que aplica às suas próprias Informações Sigilosas, mas em nenhum caso inferior a um grau razoável de cuidado, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às Informações Sigilosas aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das Informações Sigilosas e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente à Parte Divulgadora qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão,').
contract_source_location('doc_ocs_257_2026',107,pages([12])).
contract_provenance('c257_2026_main_00107','doc_ocs_257_2026',paragraphs([107])).
contract_provenance_page('c257_2026_main_00107','doc_ocs_257_2026',pages([12])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00108','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações da Parte Divulgadora para remediar a violação. A Parte Receptora será responsável exclusivamente pelos danos diretos comprovados decorrentes do uso ou apropriação indevida das Informações Sigilosas;').
clause_of('c257_2026_main_00108','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',108,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações da Parte Divulgadora para remediar a violação. A Parte Receptora será responsável exclusivamente pelos danos diretos comprovados decorrentes do uso ou apropriação indevida das Informações Sigilosas;').
contract_source_location('doc_ocs_257_2026',108,pages([13])).
contract_provenance('c257_2026_main_00108','doc_ocs_257_2026',paragraphs([108])).
contract_provenance_page('c257_2026_main_00108','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00109','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar à Parte Divulgadora, ao término da vigência deste Contrato, todo e qualquer material de propriedade da Parte Divulgadora, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer Informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c257_2026_main_00109','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',109,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','IV. entregar à Parte Divulgadora, ao término da vigência deste Contrato, todo e qualquer material de propriedade da Parte Divulgadora, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer Informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_257_2026',109,pages([13])).
contract_provenance('c257_2026_main_00109','doc_ocs_257_2026',paragraphs([109])).
contract_provenance_page('c257_2026_main_00109','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00110','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. a parte Receptora deve apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão Informações Sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c257_2026_main_00110','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',110,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','V. a parte Receptora deve apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão Informações Sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_257_2026',110,pages([13])).
contract_provenance('c257_2026_main_00110','doc_ocs_257_2026',paragraphs([110])).
contract_provenance_page('c257_2026_main_00110','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00111','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c257_2026_main_00111','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',111,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_257_2026',111,pages([13])).
contract_provenance('c257_2026_main_00111','doc_ocs_257_2026',paragraphs([111])).
contract_provenance_page('c257_2026_main_00111','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00112','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c257_2026_main_00112','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',112,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_257_2026',112,pages([13])).
contract_provenance('c257_2026_main_00112','doc_ocs_257_2026',paragraphs([112])).
contract_provenance_page('c257_2026_main_00112','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00113','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c257_2026_main_00113','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',113,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_257_2026',113,pages([13])).
contract_provenance('c257_2026_main_00113','doc_ocs_257_2026',paragraphs([113])).
contract_provenance_page('c257_2026_main_00113','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00114','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c257_2026_main_00114','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',114,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_257_2026',114,pages([13])).
contract_provenance('c257_2026_main_00114','doc_ocs_257_2026',paragraphs([114])).
contract_provenance_page('c257_2026_main_00114','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00115','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c257_2026_main_00115','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',115,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_257_2026',115,pages([13])).
contract_provenance('c257_2026_main_00115','doc_ocs_257_2026',paragraphs([115])).
contract_provenance_page('c257_2026_main_00115','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00116','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias').
clause_of('c257_2026_main_00116','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',116,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias').
contract_source_location('doc_ocs_257_2026',116,pages([13])).
contract_provenance('c257_2026_main_00116','doc_ocs_257_2026',paragraphs([116])).
contract_provenance_page('c257_2026_main_00116','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00117','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c257_2026_main_00117','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',117,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_257_2026',117,pages([14])).
contract_provenance('c257_2026_main_00117','doc_ocs_257_2026',paragraphs([117])).
contract_provenance_page('c257_2026_main_00117','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00118','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c257_2026_main_00118','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',118,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_257_2026',118,pages([14])).
contract_provenance('c257_2026_main_00118','doc_ocs_257_2026',paragraphs([118])).
contract_provenance_page('c257_2026_main_00118','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00119','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c257_2026_main_00119','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',119,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_257_2026',119,pages([14])).
contract_provenance('c257_2026_main_00119','doc_ocs_257_2026',paragraphs([119])).
contract_provenance_page('c257_2026_main_00119','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00120','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.No que for aplicável, os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c257_2026_main_00120','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',120,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.No que for aplicável, os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_257_2026',120,pages([14])).
contract_provenance('c257_2026_main_00120','doc_ocs_257_2026',paragraphs([120])).
contract_provenance_page('c257_2026_main_00120','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00121','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c257_2026_main_00121','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',121,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_257_2026',121,pages([14])).
contract_provenance('c257_2026_main_00121','doc_ocs_257_2026',paragraphs([121])).
contract_provenance_page('c257_2026_main_00121','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00122','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c257_2026_main_00122','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',122,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_257_2026',122,pages([14])).
contract_provenance('c257_2026_main_00122','doc_ocs_257_2026',paragraphs([122])).
contract_provenance_page('c257_2026_main_00122','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00123','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c257_2026_main_00123','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',123,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_257_2026',123,pages([14])).
contract_provenance('c257_2026_main_00123','doc_ocs_257_2026',paragraphs([123])).
contract_provenance_page('c257_2026_main_00123','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00124','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c257_2026_main_00124','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',124,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_257_2026',124,pages([14])).
contract_provenance('c257_2026_main_00124','doc_ocs_257_2026',paragraphs([124])).
contract_provenance_page('c257_2026_main_00124','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00125','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c257_2026_main_00125','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',125,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_257_2026',125,pages([14])).
contract_provenance('c257_2026_main_00125','doc_ocs_257_2026',paragraphs([125])).
contract_provenance_page('c257_2026_main_00125','doc_ocs_257_2026',pages([14])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00126','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c257_2026_main_00126','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',126,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_257_2026',126,pages([15])).
contract_provenance('c257_2026_main_00126','doc_ocs_257_2026',paragraphs([126])).
contract_provenance_page('c257_2026_main_00126','doc_ocs_257_2026',pages([15])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00127','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c257_2026_main_00127','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',127,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_257_2026',127,pages([15])).
contract_provenance('c257_2026_main_00127','doc_ocs_257_2026',paragraphs([127])).
contract_provenance_page('c257_2026_main_00127','doc_ocs_257_2026',pages([15])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00128','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c257_2026_main_00128','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',128,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_257_2026',128,pages([15])).
contract_provenance('c257_2026_main_00128','doc_ocs_257_2026',paragraphs([128])).
contract_provenance_page('c257_2026_main_00128','doc_ocs_257_2026',pages([15])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00129','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c257_2026_main_00129','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',129,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_257_2026',129,pages([15])).
contract_provenance('c257_2026_main_00129','doc_ocs_257_2026',paragraphs([129])).
contract_provenance_page('c257_2026_main_00129','doc_ocs_257_2026',pages([15])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00130','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c257_2026_main_00130','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',130,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_257_2026',130,pages([15])).
contract_provenance('c257_2026_main_00130','doc_ocs_257_2026',paragraphs([130])).
contract_provenance_page('c257_2026_main_00130','doc_ocs_257_2026',pages([15])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00131','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c257_2026_main_00131','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',131,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_257_2026',131,pages([15])).
contract_provenance('c257_2026_main_00131','doc_ocs_257_2026',paragraphs([131])).
contract_provenance_page('c257_2026_main_00131','doc_ocs_257_2026',pages([15])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00132','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c257_2026_main_00132','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',132,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_257_2026',132,pages([16])).
contract_provenance('c257_2026_main_00132','doc_ocs_257_2026',paragraphs([132])).
contract_provenance_page('c257_2026_main_00132','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00133','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c257_2026_main_00133','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',133,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_257_2026',133,pages([16])).
contract_provenance('c257_2026_main_00133','doc_ocs_257_2026',paragraphs([133])).
contract_provenance_page('c257_2026_main_00133','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00134','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sétimo A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
clause_of('c257_2026_main_00134','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',134,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','Parágrafo Sétimo A transferência internacional de dados deve se dar em caráter excepcional e na estrita observância da legislação, especialmente, dos artigos 33 a 36 da Lei n° 13.709/2018 e nos normativos do Banco Central do Brasil relativos ao processamento e armazenamento de dados das instituições financeiras, e dependerá de autorização prévia do BNDES ao CONTRATADO.').
contract_source_location('doc_ocs_257_2026',134,pages([16])).
contract_provenance('c257_2026_main_00134','doc_ocs_257_2026',paragraphs([134])).
contract_provenance_page('c257_2026_main_00134','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00135','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c257_2026_main_00135','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',135,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_257_2026',135,pages([16])).
contract_provenance('c257_2026_main_00135','doc_ocs_257_2026',paragraphs([135])).
contract_provenance_page('c257_2026_main_00135','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00136','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c257_2026_main_00136','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',136,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_257_2026',136,pages([16])).
contract_provenance('c257_2026_main_00136','doc_ocs_257_2026',paragraphs([136])).
contract_provenance_page('c257_2026_main_00136','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00137','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c257_2026_main_00137','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',137,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_257_2026',137,pages([16])).
contract_provenance('c257_2026_main_00137','doc_ocs_257_2026',paragraphs([137])).
contract_provenance_page('c257_2026_main_00137','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00138','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, o empregado Daniel da Cunha Schmidt;').
clause_of('c257_2026_main_00138','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',138,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, o empregado Daniel da Cunha Schmidt;').
contract_source_location('doc_ocs_257_2026',138,pages([16])).
contract_provenance('c257_2026_main_00138','doc_ocs_257_2026',paragraphs([138])).
contract_provenance_page('c257_2026_main_00138','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00139','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c257_2026_main_00139','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',139,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_257_2026',139,pages([16])).
contract_provenance('c257_2026_main_00139','doc_ocs_257_2026',paragraphs([139])).
contract_provenance_page('c257_2026_main_00139','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00140','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c257_2026_main_00140','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',140,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_257_2026',140,pages([16])).
contract_provenance('c257_2026_main_00140','doc_ocs_257_2026',paragraphs([140])).
contract_provenance_page('c257_2026_main_00140','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00141','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c257_2026_main_00141','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',141,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_257_2026',141,pages([16])).
contract_provenance('c257_2026_main_00141','doc_ocs_257_2026',paragraphs([141])).
contract_provenance_page('c257_2026_main_00141','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00142','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c257_2026_main_00142','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',142,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_257_2026',142,pages([16])).
contract_provenance('c257_2026_main_00142','doc_ocs_257_2026',paragraphs([142])).
contract_provenance_page('c257_2026_main_00142','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00143','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c257_2026_main_00143','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',143,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_257_2026',143,pages([16])).
contract_provenance('c257_2026_main_00143','doc_ocs_257_2026',paragraphs([143])).
contract_provenance_page('c257_2026_main_00143','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00144','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c257_2026_main_00144','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',144,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_257_2026',144,pages([17])).
contract_provenance('c257_2026_main_00144','doc_ocs_257_2026',paragraphs([144])).
contract_provenance_page('c257_2026_main_00144','doc_ocs_257_2026',pages([17])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00145','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
clause_of('c257_2026_main_00145','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',145,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça, etnia ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e/ou de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, ou, ainda, de outros que caracterizem assédio moral ou sexual, violência contra a mulher, idoso ou pessoa com deficiência ou importem em crime contra o meio ambiente ou proveito criminoso da prostituição.').
contract_source_location('doc_ocs_257_2026',145,pages([17])).
contract_provenance('c257_2026_main_00145','doc_ocs_257_2026',paragraphs([145])).
contract_provenance_page('c257_2026_main_00145','doc_ocs_257_2026',pages([17])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00146','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c257_2026_main_00146','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',146,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_257_2026',146,pages([17])).
contract_provenance('c257_2026_main_00146','doc_ocs_257_2026',paragraphs([146])).
contract_provenance_page('c257_2026_main_00146','doc_ocs_257_2026',pages([17])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00147','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c257_2026_main_00147','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',147,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_257_2026',147,pages([17])).
contract_provenance('c257_2026_main_00147','doc_ocs_257_2026',paragraphs([147])).
contract_provenance_page('c257_2026_main_00147','doc_ocs_257_2026',pages([17])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00148','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c257_2026_main_00148','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',148,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_257_2026',148,pages([17])).
contract_provenance('c257_2026_main_00148','doc_ocs_257_2026',paragraphs([148])).
contract_provenance_page('c257_2026_main_00148','doc_ocs_257_2026',pages([17])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00149','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c257_2026_main_00149','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',149,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_257_2026',149,pages([18])).
contract_provenance('c257_2026_main_00149','doc_ocs_257_2026',paragraphs([149])).
contract_provenance_page('c257_2026_main_00149','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00150','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c257_2026_main_00150','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',150,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_257_2026',150,pages([18])).
contract_provenance('c257_2026_main_00150','doc_ocs_257_2026',paragraphs([150])).
contract_provenance_page('c257_2026_main_00150','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00151','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c257_2026_main_00151','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',151,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_257_2026',151,pages([18])).
contract_provenance('c257_2026_main_00151','doc_ocs_257_2026',paragraphs([151])).
contract_provenance_page('c257_2026_main_00151','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00152','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c257_2026_main_00152','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',152,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_257_2026',152,pages([18])).
contract_provenance('c257_2026_main_00152','doc_ocs_257_2026',paragraphs([152])).
contract_provenance_page('c257_2026_main_00152','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00153','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c257_2026_main_00153','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',153,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_257_2026',153,pages([18])).
contract_provenance('c257_2026_main_00153','doc_ocs_257_2026',paragraphs([153])).
contract_provenance_page('c257_2026_main_00153','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00154','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, sem motivo justificado, e desde que o CONTRATADO tenha sido previamente notificado e não tenha sanado a falha no prazo concedido, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c257_2026_main_00154','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',154,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, sem motivo justificado, e desde que o CONTRATADO tenha sido previamente notificado e não tenha sanado a falha no prazo concedido, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_257_2026',154,pages([18])).
contract_provenance('c257_2026_main_00154','doc_ocs_257_2026',paragraphs([154])).
contract_provenance_page('c257_2026_main_00154','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00155','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
clause_of('c257_2026_main_00155','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',155,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. advertência;').
contract_source_location('doc_ocs_257_2026',155,pages([18])).
contract_provenance('c257_2026_main_00155','doc_ocs_257_2026',paragraphs([155])).
contract_provenance_page('c257_2026_main_00155','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00156','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c257_2026_main_00156','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',156,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_257_2026',156,pages([18])).
contract_provenance('c257_2026_main_00156','doc_ocs_257_2026',paragraphs([156])).
contract_provenance_page('c257_2026_main_00156','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00157','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c257_2026_main_00157','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',157,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_257_2026',157,pages([18])).
contract_provenance('c257_2026_main_00157','doc_ocs_257_2026',paragraphs([157])).
contract_provenance_page('c257_2026_main_00157','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00158','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c257_2026_main_00158','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',158,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_257_2026',158,pages([18])).
contract_provenance('c257_2026_main_00158','doc_ocs_257_2026',paragraphs([158])).
contract_provenance_page('c257_2026_main_00158','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00159','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c257_2026_main_00159','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',159,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_257_2026',159,pages([18])).
contract_provenance('c257_2026_main_00159','doc_ocs_257_2026',paragraphs([159])).
contract_provenance_page('c257_2026_main_00159','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00160','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c257_2026_main_00160','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',160,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_257_2026',160,pages([18])).
contract_provenance('c257_2026_main_00160','doc_ocs_257_2026',paragraphs([160])).
contract_provenance_page('c257_2026_main_00160','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00161','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada a 10% (dez por cento) do valor global do contrato.').
clause_of('c257_2026_main_00161','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',161,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades e estará limitada a 10% (dez por cento) do valor global do contrato.').
contract_source_location('doc_ocs_257_2026',161,pages([18])).
contract_provenance('c257_2026_main_00161','doc_ocs_257_2026',paragraphs([161])).
contract_provenance_page('c257_2026_main_00161','doc_ocs_257_2026',pages([18])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00162','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c257_2026_main_00162','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',162,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_257_2026',162,pages([19])).
contract_provenance('c257_2026_main_00162','doc_ocs_257_2026',paragraphs([162])).
contract_provenance_page('c257_2026_main_00162','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00163','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c257_2026_main_00163','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',163,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_257_2026',163,pages([19])).
contract_provenance('c257_2026_main_00163','doc_ocs_257_2026',paragraphs([163])).
contract_provenance_page('c257_2026_main_00163','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00164','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c257_2026_main_00164','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',164,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_257_2026',164,pages([19])).
contract_provenance('c257_2026_main_00164','doc_ocs_257_2026',paragraphs([164])).
contract_provenance_page('c257_2026_main_00164','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00165','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c257_2026_main_00165','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',165,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_257_2026',165,pages([19])).
contract_provenance('c257_2026_main_00165','doc_ocs_257_2026',paragraphs([165])).
contract_provenance_page('c257_2026_main_00165','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00166','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c257_2026_main_00166','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',166,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_257_2026',166,pages([19])).
contract_provenance('c257_2026_main_00166','doc_ocs_257_2026',paragraphs([166])).
contract_provenance_page('c257_2026_main_00166','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00167','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c257_2026_main_00167','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',167,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_257_2026',167,pages([19])).
contract_provenance('c257_2026_main_00167','doc_ocs_257_2026',paragraphs([167])).
contract_provenance_page('c257_2026_main_00167','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00168','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c257_2026_main_00168','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',168,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_257_2026',168,pages([19])).
contract_provenance('c257_2026_main_00168','doc_ocs_257_2026',paragraphs([168])).
contract_provenance_page('c257_2026_main_00168','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00169','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Nono As penalidades previstas neste Contrato somente poderão ser aplicadas mediante comprovação do dolo ou da culpa da CONTRATADA pela inexecução contratual, mediante processo administrativo em que sejam assegurados o contraditório e a ampla defesa, nos termos do art. 83 da Lei nº 13.303/2016.').
clause_of('c257_2026_main_00169','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',169,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Parágrafo Nono As penalidades previstas neste Contrato somente poderão ser aplicadas mediante comprovação do dolo ou da culpa da CONTRATADA pela inexecução contratual, mediante processo administrativo em que sejam assegurados o contraditório e a ampla defesa, nos termos do art. 83 da Lei nº 13.303/2016.').
contract_source_location('doc_ocs_257_2026',169,pages([19])).
contract_provenance('c257_2026_main_00169','doc_ocs_257_2026',paragraphs([169])).
contract_provenance_page('c257_2026_main_00169','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00170','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c257_2026_main_00170','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',170,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_257_2026',170,pages([19])).
contract_provenance('c257_2026_main_00170','doc_ocs_257_2026',paragraphs([170])).
contract_provenance_page('c257_2026_main_00170','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00171','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c257_2026_main_00171','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',171,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_257_2026',171,pages([19])).
contract_provenance('c257_2026_main_00171','doc_ocs_257_2026',paragraphs([171])).
contract_provenance_page('c257_2026_main_00171','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00172','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c257_2026_main_00172','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',172,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_257_2026',172,pages([19])).
contract_provenance('c257_2026_main_00172','doc_ocs_257_2026',paragraphs([172])).
contract_provenance_page('c257_2026_main_00172','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00173','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à').
clause_of('c257_2026_main_00173','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',173,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à').
contract_source_location('doc_ocs_257_2026',173,pages([19])).
contract_provenance('c257_2026_main_00173','doc_ocs_257_2026',paragraphs([173])).
contract_provenance_page('c257_2026_main_00173','doc_ocs_257_2026',pages([19])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00174','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c257_2026_main_00174','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',174,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_257_2026',174,pages([20])).
contract_provenance('c257_2026_main_00174','doc_ocs_257_2026',paragraphs([174])).
contract_provenance_page('c257_2026_main_00174','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00175','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c257_2026_main_00175','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',175,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_257_2026',175,pages([20])).
contract_provenance('c257_2026_main_00175','doc_ocs_257_2026',paragraphs([175])).
contract_provenance_page('c257_2026_main_00175','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00176','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c257_2026_main_00176','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',176,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_257_2026',176,pages([20])).
contract_provenance('c257_2026_main_00176','doc_ocs_257_2026',paragraphs([176])).
contract_provenance_page('c257_2026_main_00176','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00177','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c257_2026_main_00177','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',177,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_257_2026',177,pages([20])).
contract_provenance('c257_2026_main_00177','doc_ocs_257_2026',paragraphs([177])).
contract_provenance_page('c257_2026_main_00177','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00178','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c257_2026_main_00178','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',178,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_257_2026',178,pages([20])).
contract_provenance('c257_2026_main_00178','doc_ocs_257_2026',paragraphs([178])).
contract_provenance_page('c257_2026_main_00178','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00179','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c257_2026_main_00179','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',179,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_257_2026',179,pages([20])).
contract_provenance('c257_2026_main_00179','doc_ocs_257_2026',paragraphs([179])).
contract_provenance_page('c257_2026_main_00179','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00180','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais, hipótese em que ficará o BNDES obrigado a ressarcir os custos já dispendidos e comprovados pelo CONTRATADO a título de desmobilização;').
clause_of('c257_2026_main_00180','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',180,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais, hipótese em que ficará o BNDES obrigado a ressarcir os custos já dispendidos e comprovados pelo CONTRATADO a título de desmobilização;').
contract_source_location('doc_ocs_257_2026',180,pages([20])).
contract_provenance('c257_2026_main_00180','doc_ocs_257_2026',paragraphs([180])).
contract_provenance_page('c257_2026_main_00180','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00181','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c257_2026_main_00181','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',181,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_257_2026',181,pages([20])).
contract_provenance('c257_2026_main_00181','doc_ocs_257_2026',paragraphs([181])).
contract_provenance_page('c257_2026_main_00181','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00182','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
clause_of('c257_2026_main_00182','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',182,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_257_2026',182,pages([20])).
contract_provenance('c257_2026_main_00182','doc_ocs_257_2026',paragraphs([182])).
contract_provenance_page('c257_2026_main_00182','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00183','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação e não tenha providenciado sua atualização em prazo razoável após notificação por escrito por parte do BNDES;').
clause_of('c257_2026_main_00183','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',183,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação e não tenha providenciado sua atualização em prazo razoável após notificação por escrito por parte do BNDES;').
contract_source_location('doc_ocs_257_2026',183,pages([20])).
contract_provenance('c257_2026_main_00183','doc_ocs_257_2026',paragraphs([183])).
contract_provenance_page('c257_2026_main_00183','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00184','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c257_2026_main_00184','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',184,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_257_2026',184,pages([20])).
contract_provenance('c257_2026_main_00184','doc_ocs_257_2026',paragraphs([184])).
contract_provenance_page('c257_2026_main_00184','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00185','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c257_2026_main_00185','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',185,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_257_2026',185,pages([20])).
contract_provenance('c257_2026_main_00185','doc_ocs_257_2026',paragraphs([185])).
contract_provenance_page('c257_2026_main_00185','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00186','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o').
clause_of('c257_2026_main_00186','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',186,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o').
contract_source_location('doc_ocs_257_2026',186,pages([20])).
contract_provenance('c257_2026_main_00186','doc_ocs_257_2026',paragraphs([186])).
contract_provenance_page('c257_2026_main_00186','doc_ocs_257_2026',pages([20])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00187','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','BNDES;').
clause_of('c257_2026_main_00187','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',187,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','BNDES;').
contract_source_location('doc_ocs_257_2026',187,pages([21])).
contract_provenance('c257_2026_main_00187','doc_ocs_257_2026',paragraphs([187])).
contract_provenance_page('c257_2026_main_00187','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00188','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c257_2026_main_00188','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',188,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_257_2026',188,pages([21])).
contract_provenance('c257_2026_main_00188','doc_ocs_257_2026',paragraphs([188])).
contract_provenance_page('c257_2026_main_00188','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00189','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
clause_of('c257_2026_main_00189','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',189,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_257_2026',189,pages([21])).
contract_provenance('c257_2026_main_00189','doc_ocs_257_2026',paragraphs([189])).
contract_provenance_page('c257_2026_main_00189','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00190','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
clause_of('c257_2026_main_00190','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',190,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato; e').
contract_source_location('doc_ocs_257_2026',190,pages([21])).
contract_provenance('c257_2026_main_00190','doc_ocs_257_2026',paragraphs([190])).
contract_provenance_page('c257_2026_main_00190','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00191','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c257_2026_main_00191','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',191,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_257_2026',191,pages([21])).
contract_provenance('c257_2026_main_00191','doc_ocs_257_2026',paragraphs([191])).
contract_provenance_page('c257_2026_main_00191','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00192','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c257_2026_main_00192','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',192,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_257_2026',192,pages([21])).
contract_provenance('c257_2026_main_00192','doc_ocs_257_2026',paragraphs([192])).
contract_provenance_page('c257_2026_main_00192','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00193','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c257_2026_main_00193','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',193,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_257_2026',193,pages([21])).
contract_provenance('c257_2026_main_00193','doc_ocs_257_2026',paragraphs([193])).
contract_provenance_page('c257_2026_main_00193','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00194','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c257_2026_main_00194','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',194,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_257_2026',194,pages([21])).
contract_provenance('c257_2026_main_00194','doc_ocs_257_2026',paragraphs([194])).
contract_provenance_page('c257_2026_main_00194','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00195','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c257_2026_main_00195','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',195,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_257_2026',195,pages([21])).
contract_provenance('c257_2026_main_00195','doc_ocs_257_2026',paragraphs([195])).
contract_provenance_page('c257_2026_main_00195','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00196','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c257_2026_main_00196','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',196,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_257_2026',196,pages([21])).
contract_provenance('c257_2026_main_00196','doc_ocs_257_2026',paragraphs([196])).
contract_provenance_page('c257_2026_main_00196','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00197','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c257_2026_main_00197','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',197,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_257_2026',197,pages([21])).
contract_provenance('c257_2026_main_00197','doc_ocs_257_2026',paragraphs([197])).
contract_provenance_page('c257_2026_main_00197','doc_ocs_257_2026',pages([21])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00198','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina.').
clause_of('c257_2026_main_00198','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',198,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Stella Marques Macedo, advogada do BNDES, por autorização do representante legal que o assina.').
contract_source_location('doc_ocs_257_2026',198,pages([22])).
contract_provenance('c257_2026_main_00198','doc_ocs_257_2026',paragraphs([198])).
contract_provenance_page('c257_2026_main_00198','doc_ocs_257_2026',pages([22])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00199','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
clause_of('c257_2026_main_00199','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',199,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES').
contract_source_location('doc_ocs_257_2026',199,pages([22])).
contract_provenance('c257_2026_main_00199','doc_ocs_257_2026',paragraphs([199])).
contract_provenance_page('c257_2026_main_00199','doc_ocs_257_2026',pages([22])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00200','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA').
clause_of('c257_2026_main_00200','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',200,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','_____________________________________________________________________ IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA').
contract_source_location('doc_ocs_257_2026',200,pages([22])).
contract_provenance('c257_2026_main_00200','doc_ocs_257_2026',paragraphs([200])).
contract_provenance_page('c257_2026_main_00200','doc_ocs_257_2026',pages([22])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00201','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
clause_of('c257_2026_main_00201','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',201,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','Testemunhas:').
contract_source_location('doc_ocs_257_2026',201,pages([22])).
contract_provenance('c257_2026_main_00201','doc_ocs_257_2026',paragraphs([201])).
contract_provenance_page('c257_2026_main_00201','doc_ocs_257_2026',pages([22])).
contract_clause('contrato_ocs_257_2026','c257_2026_main_00202','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','______________________________ ______________________________').
clause_of('c257_2026_main_00202','contrato_ocs_257_2026').
contract_source_unit('doc_ocs_257_2026',202,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','______________________________ ______________________________').
contract_source_location('doc_ocs_257_2026',202,pages([22])).
contract_provenance('c257_2026_main_00202','doc_ocs_257_2026',paragraphs([202])).
contract_provenance_page('c257_2026_main_00202','doc_ocs_257_2026',pages([22])).
contract_clause('contrato_ocs_257_2026','c257_2026_et_00001','Preambulo','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c257_2026_et_00001','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',1,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_257_2026',1,'pagina_23').
et_source_location('et_ocs_257_2026',1,pages([23])).
et_specification('et_ocs_257_2026',1,'ibm_entirex_subscription','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c257_2026_et_00001','et_ocs_257_2026',paragraphs([1])).
et_provenance_page('c257_2026_et_00001','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00001','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00002','ET 1','1. OBJETO').
clause_of('c257_2026_et_00002','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',2,'1. OBJETO').
et_source_item('et_ocs_257_2026',2,'1').
et_source_location('et_ocs_257_2026',2,pages([23])).
et_specification('et_ocs_257_2026',2,'ibm_entirex_subscription','documented_item','1. OBJETO').
et_provenance('c257_2026_et_00002','et_ocs_257_2026',paragraphs([2])).
et_provenance_page('c257_2026_et_00002','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00002','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00003','ET 1.1','1.1. Contratação de serviço de subscrição para a solução IBM EntireX for z/OS, para os data centers principal e secundário, conforme as condições constantes destas Especificações Técnicas.').
clause_of('c257_2026_et_00003','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',3,'1.1. Contratação de serviço de subscrição para a solução IBM EntireX for z/OS, para os data centers principal e secundário, conforme as condições constantes destas Especificações Técnicas.').
et_source_item('et_ocs_257_2026',3,'1.1').
et_source_location('et_ocs_257_2026',3,pages([23])).
et_specification('et_ocs_257_2026',3,'ibm_entirex_subscription','documented_item','1.1. Contratação de serviço de subscrição para a solução IBM EntireX for z/OS, para os data centers principal e secundário, conforme as condições constantes destas Especificações Técnicas.').
et_provenance('c257_2026_et_00003','et_ocs_257_2026',paragraphs([3])).
et_provenance_page('c257_2026_et_00003','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00003','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00004','ET 1.2','1.2. Além do direito de uso da solução, a subscrição contempla o serviço de suporte técnico e atualização para a solução EntireX for z/OS.').
clause_of('c257_2026_et_00004','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',4,'1.2. Além do direito de uso da solução, a subscrição contempla o serviço de suporte técnico e atualização para a solução EntireX for z/OS.').
et_source_item('et_ocs_257_2026',4,'1.2').
et_source_location('et_ocs_257_2026',4,pages([23])).
et_specification('et_ocs_257_2026',4,'ibm_entirex_subscription','documented_item','1.2. Além do direito de uso da solução, a subscrição contempla o serviço de suporte técnico e atualização para a solução EntireX for z/OS.').
et_provenance('c257_2026_et_00004','et_ocs_257_2026',paragraphs([4])).
et_provenance_page('c257_2026_et_00004','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00004','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00005','ET 1.3','1.3. A solução deve contemplar os softwares conhecidos em contratações anteriores como EntireX e EntireX Developer. O primeiro instalado no mainframe, e o segundo em servidor do ambiente distribuído.').
clause_of('c257_2026_et_00005','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',5,'1.3. A solução deve contemplar os softwares conhecidos em contratações anteriores como EntireX e EntireX Developer. O primeiro instalado no mainframe, e o segundo em servidor do ambiente distribuído.').
et_source_item('et_ocs_257_2026',5,'1.3').
et_source_location('et_ocs_257_2026',5,pages([23])).
et_specification('et_ocs_257_2026',5,'ibm_entirex_subscription','documented_item','1.3. A solução deve contemplar os softwares conhecidos em contratações anteriores como EntireX e EntireX Developer. O primeiro instalado no mainframe, e o segundo em servidor do ambiente distribuído.').
et_provenance('c257_2026_et_00005','et_ocs_257_2026',paragraphs([5])).
et_provenance_page('c257_2026_et_00005','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00005','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00006','ET 1.4','1.4. O quantitativo contratado para o IBM EntireX for Z/OS será de 58 RVU (Resource Value Unit). Este quantitativo deve ser suficiente para o software de mainframe executar em equipamento com 1.146 MIPS. O software instalado no ambiente distribuído deve permitir capacidade máxima de utilização de 22 usuários concorrentes.').
clause_of('c257_2026_et_00006','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',6,'1.4. O quantitativo contratado para o IBM EntireX for Z/OS será de 58 RVU (Resource Value Unit). Este quantitativo deve ser suficiente para o software de mainframe executar em equipamento com 1.146 MIPS. O software instalado no ambiente distribuído deve permitir capacidade máxima de utilização de 22 usuários concorrentes.').
et_source_item('et_ocs_257_2026',6,'1.4').
et_source_location('et_ocs_257_2026',6,pages([23])).
et_specification('et_ocs_257_2026',6,'ibm_entirex_subscription','documented_item','1.4. O quantitativo contratado para o IBM EntireX for Z/OS será de 58 RVU (Resource Value Unit). Este quantitativo deve ser suficiente para o software de mainframe executar em equipamento com 1.146 MIPS. O software instalado no ambiente distribuído deve permitir capacidade máxima de utilização de 22 usuários concorrentes.').
et_provenance('c257_2026_et_00006','et_ocs_257_2026',paragraphs([6])).
et_provenance_page('c257_2026_et_00006','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00006','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00007','ET 1.5','1.5. A tabela abaixo destaca o produto, sua quantidade e métrica utilizada: Part Number Produto licenciado Quantidade Métrica D0QMMZX IBM EntireX for z/OS Resource Value Unit 58 RVU Subscription License').
clause_of('c257_2026_et_00007','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',7,'1.5. A tabela abaixo destaca o produto, sua quantidade e métrica utilizada: Part Number Produto licenciado Quantidade Métrica D0QMMZX IBM EntireX for z/OS Resource Value Unit 58 RVU Subscription License').
et_source_item('et_ocs_257_2026',7,'1.5').
et_source_location('et_ocs_257_2026',7,pages([23])).
et_specification('et_ocs_257_2026',7,'ibm_entirex_subscription','documented_item','1.5. A tabela abaixo destaca o produto, sua quantidade e métrica utilizada: Part Number Produto licenciado Quantidade Métrica D0QMMZX IBM EntireX for z/OS Resource Value Unit 58 RVU Subscription License').
et_provenance('c257_2026_et_00007','et_ocs_257_2026',paragraphs([7])).
et_provenance_page('c257_2026_et_00007','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00007','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00008','ET 2','2. ESPECIFICAÇÃO DO OBJETO').
clause_of('c257_2026_et_00008','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',8,'2. ESPECIFICAÇÃO DO OBJETO').
et_source_item('et_ocs_257_2026',8,'2').
et_source_location('et_ocs_257_2026',8,pages([23])).
et_specification('et_ocs_257_2026',8,'ibm_entirex_subscription','documented_item','2. ESPECIFICAÇÃO DO OBJETO').
et_provenance('c257_2026_et_00008','et_ocs_257_2026',paragraphs([8])).
et_provenance_page('c257_2026_et_00008','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00008','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00009','ET 2.1','2.1. O serviço de suporte técnico e atualização contempla: a. Registrar chamados técnicos por telefone e pela internet, por sistema disponibilizado pela CONTRATADA, em caso de problemas de funcionamento ou dúvidas relacionados aos produtos licenciados; b. Receber as últimas versões dos produtos e códigos para correção de erros dos produtos licenciados; c. Atualizar os produtos licenciados para a última versão disponível. Data center Alternativo').
clause_of('c257_2026_et_00009','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',9,'2.1. O serviço de suporte técnico e atualização contempla: a. Registrar chamados técnicos por telefone e pela internet, por sistema disponibilizado pela CONTRATADA, em caso de problemas de funcionamento ou dúvidas relacionados aos produtos licenciados; b. Receber as últimas versões dos produtos e códigos para correção de erros dos produtos licenciados; c. Atualizar os produtos licenciados para a última versão disponível. Data center Alternativo').
et_source_item('et_ocs_257_2026',9,'2.1').
et_source_location('et_ocs_257_2026',9,pages([23])).
et_specification('et_ocs_257_2026',9,'ibm_entirex_subscription','documented_item','2.1. O serviço de suporte técnico e atualização contempla: a. Registrar chamados técnicos por telefone e pela internet, por sistema disponibilizado pela CONTRATADA, em caso de problemas de funcionamento ou dúvidas relacionados aos produtos licenciados; b. Receber as últimas versões dos produtos e códigos para correção de erros dos produtos licenciados; c. Atualizar os produtos licenciados para a última versão disponível. Data center Alternativo').
et_provenance('c257_2026_et_00009','et_ocs_257_2026',paragraphs([9])).
et_provenance_page('c257_2026_et_00009','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00009','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00010','ET 2.2','2.2. O BNDES utiliza um mainframe de contingência do tipo IBM Z, modelo Z16-A02- 3932-A01, licenciado como CBU (Capacity BackUp), por isso os produtos devem permitir o uso em contingência, quando:').
clause_of('c257_2026_et_00010','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',10,'2.2. O BNDES utiliza um mainframe de contingência do tipo IBM Z, modelo Z16-A02- 3932-A01, licenciado como CBU (Capacity BackUp), por isso os produtos devem permitir o uso em contingência, quando:').
et_source_item('et_ocs_257_2026',10,'2.2').
et_source_location('et_ocs_257_2026',10,pages([23])).
et_specification('et_ocs_257_2026',10,'ibm_entirex_subscription','documented_item','2.2. O BNDES utiliza um mainframe de contingência do tipo IBM Z, modelo Z16-A02- 3932-A01, licenciado como CBU (Capacity BackUp), por isso os produtos devem permitir o uso em contingência, quando:').
et_provenance('c257_2026_et_00010','et_ocs_257_2026',paragraphs([10])).
et_provenance_page('c257_2026_et_00010','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_et_00010','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00011','ET 2.2','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c257_2026_et_00011','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',11,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_257_2026',11,'pagina_24').
et_source_location('et_ocs_257_2026',11,pages([24])).
et_specification('et_ocs_257_2026',11,'ibm_entirex_subscription','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c257_2026_et_00011','et_ocs_257_2026',paragraphs([11])).
et_provenance_page('c257_2026_et_00011','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00011','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00012','ET 2.2','a. O mainframe de contingência for ativado para substituir o principal temporariamente, ou seja, em caso de indisponibilidade do mainframe principal, o mainframe CBU pode ser ativado para que todo o processamento seja realizado nele;').
clause_of('c257_2026_et_00012','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',12,'a. O mainframe de contingência for ativado para substituir o principal temporariamente, ou seja, em caso de indisponibilidade do mainframe principal, o mainframe CBU pode ser ativado para que todo o processamento seja realizado nele;').
et_source_item('et_ocs_257_2026',12,'pagina_24').
et_source_location('et_ocs_257_2026',12,pages([24])).
et_specification('et_ocs_257_2026',12,'ibm_entirex_subscription','documented_item','a. O mainframe de contingência for ativado para substituir o principal temporariamente, ou seja, em caso de indisponibilidade do mainframe principal, o mainframe CBU pode ser ativado para que todo o processamento seja realizado nele;').
et_provenance('c257_2026_et_00012','et_ocs_257_2026',paragraphs([12])).
et_provenance_page('c257_2026_et_00012','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00012','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00013','ET 2.2','b. O mainframe de contingência for ativado para testes temporários de contingência.').
clause_of('c257_2026_et_00013','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',13,'b. O mainframe de contingência for ativado para testes temporários de contingência.').
et_source_item('et_ocs_257_2026',13,'pagina_24').
et_source_location('et_ocs_257_2026',13,pages([24])).
et_specification('et_ocs_257_2026',13,'ibm_entirex_subscription','documented_item','b. O mainframe de contingência for ativado para testes temporários de contingência.').
et_provenance('c257_2026_et_00013','et_ocs_257_2026',paragraphs([13])).
et_provenance_page('c257_2026_et_00013','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00013','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00014','ET 2.3','2.3. O licenciamento do produto no data center alternativo deve permitir a replicação síncrona dos dados do ambiente de produção para uso em caso de indisponibilidade do data center principal (modelo Hot Standby).').
clause_of('c257_2026_et_00014','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',14,'2.3. O licenciamento do produto no data center alternativo deve permitir a replicação síncrona dos dados do ambiente de produção para uso em caso de indisponibilidade do data center principal (modelo Hot Standby).').
et_source_item('et_ocs_257_2026',14,'2.3').
et_source_location('et_ocs_257_2026',14,pages([24])).
et_specification('et_ocs_257_2026',14,'ibm_entirex_subscription','documented_item','2.3. O licenciamento do produto no data center alternativo deve permitir a replicação síncrona dos dados do ambiente de produção para uso em caso de indisponibilidade do data center principal (modelo Hot Standby).').
et_provenance('c257_2026_et_00014','et_ocs_257_2026',paragraphs([14])).
et_provenance_page('c257_2026_et_00014','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00014','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00015','ET 2.4','2.4. O contrato permite que o BNDES realize tantos testes de recuperação de desastres quanto necessários, sem que haja qualquer limitação quanto à duração de cada teste.').
clause_of('c257_2026_et_00015','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',15,'2.4. O contrato permite que o BNDES realize tantos testes de recuperação de desastres quanto necessários, sem que haja qualquer limitação quanto à duração de cada teste.').
et_source_item('et_ocs_257_2026',15,'2.4').
et_source_location('et_ocs_257_2026',15,pages([24])).
et_specification('et_ocs_257_2026',15,'ibm_entirex_subscription','documented_item','2.4. O contrato permite que o BNDES realize tantos testes de recuperação de desastres quanto necessários, sem que haja qualquer limitação quanto à duração de cada teste.').
et_provenance('c257_2026_et_00015','et_ocs_257_2026',paragraphs([15])).
et_provenance_page('c257_2026_et_00015','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00015','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00016','ET 2.5','2.5. Os produtos da solução instalados no ambiente distribuído relacionados ao serviço de suporte técnico e atualização seguem a mesma regra de utilização em contingência que os produtos da plataforma de mainframe. Manutenção das licenças perpétuas').
clause_of('c257_2026_et_00016','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',16,'2.5. Os produtos da solução instalados no ambiente distribuído relacionados ao serviço de suporte técnico e atualização seguem a mesma regra de utilização em contingência que os produtos da plataforma de mainframe. Manutenção das licenças perpétuas').
et_source_item('et_ocs_257_2026',16,'2.5').
et_source_location('et_ocs_257_2026',16,pages([24])).
et_specification('et_ocs_257_2026',16,'ibm_entirex_subscription','documented_item','2.5. Os produtos da solução instalados no ambiente distribuído relacionados ao serviço de suporte técnico e atualização seguem a mesma regra de utilização em contingência que os produtos da plataforma de mainframe. Manutenção das licenças perpétuas').
et_provenance('c257_2026_et_00016','et_ocs_257_2026',paragraphs([16])).
et_provenance_page('c257_2026_et_00016','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00016','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00017','ET 2.6','2.6. O serviço objeto desta contratação refere-se às licenças no modelo de subscrição do produto IBM EntireX for z/OS.').
clause_of('c257_2026_et_00017','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',17,'2.6. O serviço objeto desta contratação refere-se às licenças no modelo de subscrição do produto IBM EntireX for z/OS.').
et_source_item('et_ocs_257_2026',17,'2.6').
et_source_location('et_ocs_257_2026',17,pages([24])).
et_specification('et_ocs_257_2026',17,'ibm_entirex_subscription','documented_item','2.6. O serviço objeto desta contratação refere-se às licenças no modelo de subscrição do produto IBM EntireX for z/OS.').
et_provenance('c257_2026_et_00017','et_ocs_257_2026',paragraphs([17])).
et_provenance_page('c257_2026_et_00017','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00017','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00018','ET 2.7','2.7. Independente da contratação do licenciamento por subscrição, o BNDES mantém suas licenças perpétuas já adquiridas.').
clause_of('c257_2026_et_00018','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',18,'2.7. Independente da contratação do licenciamento por subscrição, o BNDES mantém suas licenças perpétuas já adquiridas.').
et_source_item('et_ocs_257_2026',18,'2.7').
et_source_location('et_ocs_257_2026',18,pages([24])).
et_specification('et_ocs_257_2026',18,'ibm_entirex_subscription','documented_item','2.7. Independente da contratação do licenciamento por subscrição, o BNDES mantém suas licenças perpétuas já adquiridas.').
et_provenance('c257_2026_et_00018','et_ocs_257_2026',paragraphs([18])).
et_provenance_page('c257_2026_et_00018','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00018','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00019','ET 3','3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
clause_of('c257_2026_et_00019','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',19,'3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
et_source_item('et_ocs_257_2026',19,'3').
et_source_location('et_ocs_257_2026',19,pages([24])).
et_specification('et_ocs_257_2026',19,'ibm_entirex_subscription','documented_item','3. PRAZOS, LOCAIS E CONDIÇÕES DE EXECUÇÃO DO OBJETO').
et_provenance('c257_2026_et_00019','et_ocs_257_2026',paragraphs([19])).
et_provenance_page('c257_2026_et_00019','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00019','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00020','ET 3.1','3.1. O contrato terá vigência de 36 meses a contar da data de sua assinatura.').
clause_of('c257_2026_et_00020','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',20,'3.1. O contrato terá vigência de 36 meses a contar da data de sua assinatura.').
et_source_item('et_ocs_257_2026',20,'3.1').
et_source_location('et_ocs_257_2026',20,pages([24])).
et_specification('et_ocs_257_2026',20,'ibm_entirex_subscription','documented_item','3.1. O contrato terá vigência de 36 meses a contar da data de sua assinatura.').
et_provenance('c257_2026_et_00020','et_ocs_257_2026',paragraphs([20])).
et_provenance_page('c257_2026_et_00020','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00020','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00021','ET 3.2','3.2. A prestação do serviço de suporte técnico e atualização iniciará imediatamente após o início da vigência do contrato.').
clause_of('c257_2026_et_00021','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',21,'3.2. A prestação do serviço de suporte técnico e atualização iniciará imediatamente após o início da vigência do contrato.').
et_source_item('et_ocs_257_2026',21,'3.2').
et_source_location('et_ocs_257_2026',21,pages([24])).
et_specification('et_ocs_257_2026',21,'ibm_entirex_subscription','documented_item','3.2. A prestação do serviço de suporte técnico e atualização iniciará imediatamente após o início da vigência do contrato.').
et_provenance('c257_2026_et_00021','et_ocs_257_2026',paragraphs([21])).
et_provenance_page('c257_2026_et_00021','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_et_00021','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00022','ET 3.2','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c257_2026_et_00022','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',22,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_257_2026',22,'pagina_25').
et_source_location('et_ocs_257_2026',22,pages([25])).
et_specification('et_ocs_257_2026',22,'ibm_entirex_subscription','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c257_2026_et_00022','et_ocs_257_2026',paragraphs([22])).
et_provenance_page('c257_2026_et_00022','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00022','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00023','ET 4','4. NÍVEIS DE SERVIÇO').
clause_of('c257_2026_et_00023','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',23,'4. NÍVEIS DE SERVIÇO').
et_source_item('et_ocs_257_2026',23,'4').
et_source_location('et_ocs_257_2026',23,pages([25])).
et_specification('et_ocs_257_2026',23,'ibm_entirex_subscription','documented_item','4. NÍVEIS DE SERVIÇO').
et_provenance('c257_2026_et_00023','et_ocs_257_2026',paragraphs([23])).
et_provenance_page('c257_2026_et_00023','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00023','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00024','ET 4.1','4.1. A CONTRATADA deverá observar os níveis de serviços apresentados no quadro a seguir: Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o funcionamento de Disponibilidade: 24x7 software ou componente crítico, incorrendo em: Início de atendimento: em • Indisponibilidade (total ou até 2 (duas) horas parcial) do ambiente CORRIDAS. • Desempenho do ambiente comprometido Alta (2) Problemas graves que prejudiquem o Disponibilidade: dias úteis funcionamento de software ou (horário comercial das 9h componente, incorrendo em: às 18h) • Software ou componente indisponível ou com Início de atendimento: em funcionamento comprometido. até 2 (duas) horas úteis. • Impacto moderado no ambiente. Média (3) Problemas que criam algumas Disponibilidade: dias úteis restrições à operação do sistema. (horário comercial das 9h às 18h) Início de atendimento: em até 2 (duas) horas úteis. Baixa (4) • Problemas com pouco ou Disponibilidade: dias úteis nenhum impacto (horário comercial das 9h • Serviços de configuração, às 18h) resolução de dúvidas e informações adicionais. Início de atendimento: em até 2 (duas) horas úteis.').
clause_of('c257_2026_et_00024','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',24,'4.1. A CONTRATADA deverá observar os níveis de serviços apresentados no quadro a seguir: Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o funcionamento de Disponibilidade: 24x7 software ou componente crítico, incorrendo em: Início de atendimento: em • Indisponibilidade (total ou até 2 (duas) horas parcial) do ambiente CORRIDAS. • Desempenho do ambiente comprometido Alta (2) Problemas graves que prejudiquem o Disponibilidade: dias úteis funcionamento de software ou (horário comercial das 9h componente, incorrendo em: às 18h) • Software ou componente indisponível ou com Início de atendimento: em funcionamento comprometido. até 2 (duas) horas úteis. • Impacto moderado no ambiente. Média (3) Problemas que criam algumas Disponibilidade: dias úteis restrições à operação do sistema. (horário comercial das 9h às 18h) Início de atendimento: em até 2 (duas) horas úteis. Baixa (4) • Problemas com pouco ou Disponibilidade: dias úteis nenhum impacto (horário comercial das 9h • Serviços de configuração, às 18h) resolução de dúvidas e informações adicionais. Início de atendimento: em até 2 (duas) horas úteis.').
et_source_item('et_ocs_257_2026',24,'4.1').
et_source_location('et_ocs_257_2026',24,pages([25])).
et_specification('et_ocs_257_2026',24,'ibm_entirex_subscription','documented_item','4.1. A CONTRATADA deverá observar os níveis de serviços apresentados no quadro a seguir: Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o funcionamento de Disponibilidade: 24x7 software ou componente crítico, incorrendo em: Início de atendimento: em • Indisponibilidade (total ou até 2 (duas) horas parcial) do ambiente CORRIDAS. • Desempenho do ambiente comprometido Alta (2) Problemas graves que prejudiquem o Disponibilidade: dias úteis funcionamento de software ou (horário comercial das 9h componente, incorrendo em: às 18h) • Software ou componente indisponível ou com Início de atendimento: em funcionamento comprometido. até 2 (duas) horas úteis. • Impacto moderado no ambiente. Média (3) Problemas que criam algumas Disponibilidade: dias úteis restrições à operação do sistema. (horário comercial das 9h às 18h) Início de atendimento: em até 2 (duas) horas úteis. Baixa (4) • Problemas com pouco ou Disponibilidade: dias úteis nenhum impacto (horário comercial das 9h • Serviços de configuração, às 18h) resolução de dúvidas e informações adicionais. Início de atendimento: em até 2 (duas) horas úteis.').
et_provenance('c257_2026_et_00024','et_ocs_257_2026',paragraphs([24])).
et_provenance_page('c257_2026_et_00024','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00024','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00025','ET 4.2','4.2. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática.').
clause_of('c257_2026_et_00025','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',25,'4.2. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática.').
et_source_item('et_ocs_257_2026',25,'4.2').
et_source_location('et_ocs_257_2026',25,pages([25])).
et_specification('et_ocs_257_2026',25,'ibm_entirex_subscription','documented_item','4.2. O tempo de início de atendimento é o tempo entre a abertura do chamado pelo BNDES e a resposta de um técnico da IBM, desconsiderando qualquer mensagem automática.').
et_provenance('c257_2026_et_00025','et_ocs_257_2026',paragraphs([25])).
et_provenance_page('c257_2026_et_00025','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00025','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00026','ET 4.3','4.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro.').
clause_of('c257_2026_et_00026','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',26,'4.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro.').
et_source_item('et_ocs_257_2026',26,'4.3').
et_source_location('et_ocs_257_2026',26,pages([25])).
et_specification('et_ocs_257_2026',26,'ibm_entirex_subscription','documented_item','4.3. As horas úteis consideram o período entre 9:00 e 18:00 em dias úteis, excluindo os finais de semana, feriados nacionais e feriados na Cidade do Rio de Janeiro.').
et_provenance('c257_2026_et_00026','et_ocs_257_2026',paragraphs([26])).
et_provenance_page('c257_2026_et_00026','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00026','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00027','ET 4.4','4.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação.').
clause_of('c257_2026_et_00027','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',27,'4.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação.').
et_source_item('et_ocs_257_2026',27,'4.4').
et_source_location('et_ocs_257_2026',27,pages([25])).
et_specification('et_ocs_257_2026',27,'ibm_entirex_subscription','documented_item','4.4. Caso o chamado seja reclassificado por erro da classificação inicial, será considerado o tempo de início de atendimento da nova classificação.').
et_provenance('c257_2026_et_00027','et_ocs_257_2026',paragraphs([27])).
et_provenance_page('c257_2026_et_00027','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00027','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00028','ET 4.5','4.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original.').
clause_of('c257_2026_et_00028','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',28,'4.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original.').
et_source_item('et_ocs_257_2026',28,'4.5').
et_source_location('et_ocs_257_2026',28,pages([25])).
et_specification('et_ocs_257_2026',28,'ibm_entirex_subscription','documented_item','4.5. Caso o chamado seja reclassificado porque foi realizada solução de contorno que minimiza o problema, mas que ainda exige interação para resolução, continuará valendo o tempo de início de atendimento da classificação original.').
et_provenance('c257_2026_et_00028','et_ocs_257_2026',paragraphs([28])).
et_provenance_page('c257_2026_et_00028','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00028','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00029','ET 4.6','4.6. O relatório de andamento do atendimento pode ser feito através de relato do andamento no portal que a CONTRATADA disponibilizar para abertura e acompanhamento dos chamados ou encaminhado por e-mail.').
clause_of('c257_2026_et_00029','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',29,'4.6. O relatório de andamento do atendimento pode ser feito através de relato do andamento no portal que a CONTRATADA disponibilizar para abertura e acompanhamento dos chamados ou encaminhado por e-mail.').
et_source_item('et_ocs_257_2026',29,'4.6').
et_source_location('et_ocs_257_2026',29,pages([25])).
et_specification('et_ocs_257_2026',29,'ibm_entirex_subscription','documented_item','4.6. O relatório de andamento do atendimento pode ser feito através de relato do andamento no portal que a CONTRATADA disponibilizar para abertura e acompanhamento dos chamados ou encaminhado por e-mail.').
et_provenance('c257_2026_et_00029','et_ocs_257_2026',paragraphs([29])).
et_provenance_page('c257_2026_et_00029','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_et_00029','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00030','ET 4.6','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c257_2026_et_00030','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',30,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_257_2026',30,'pagina_26').
et_source_location('et_ocs_257_2026',30,pages([26])).
et_specification('et_ocs_257_2026',30,'ibm_entirex_subscription','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c257_2026_et_00030','et_ocs_257_2026',paragraphs([30])).
et_provenance_page('c257_2026_et_00030','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00030','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00031','ET 4.7','4.7. A CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de relatório, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES.').
clause_of('c257_2026_et_00031','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',31,'4.7. A CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de relatório, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES.').
et_source_item('et_ocs_257_2026',31,'4.7').
et_source_location('et_ocs_257_2026',31,pages([26])).
et_specification('et_ocs_257_2026',31,'ibm_entirex_subscription','documented_item','4.7. A CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de relatório, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando-se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES.').
et_provenance('c257_2026_et_00031','et_ocs_257_2026',paragraphs([31])).
et_provenance_page('c257_2026_et_00031','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00031','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00032','ET 4.8','4.8. A CONTRATADA deverá facultar ao BNDES acesso aos meios de apuração dos níveis de serviço alcançados, inclusive aos sistemas eletrônicos que os registrem.').
clause_of('c257_2026_et_00032','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',32,'4.8. A CONTRATADA deverá facultar ao BNDES acesso aos meios de apuração dos níveis de serviço alcançados, inclusive aos sistemas eletrônicos que os registrem.').
et_source_item('et_ocs_257_2026',32,'4.8').
et_source_location('et_ocs_257_2026',32,pages([26])).
et_specification('et_ocs_257_2026',32,'ibm_entirex_subscription','documented_item','4.8. A CONTRATADA deverá facultar ao BNDES acesso aos meios de apuração dos níveis de serviço alcançados, inclusive aos sistemas eletrônicos que os registrem.').
et_provenance('c257_2026_et_00032','et_ocs_257_2026',paragraphs([32])).
et_provenance_page('c257_2026_et_00032','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00032','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00033','ET 5','5. AJUSTES DE PAGAMENTO').
clause_of('c257_2026_et_00033','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',33,'5. AJUSTES DE PAGAMENTO').
et_source_item('et_ocs_257_2026',33,'5').
et_source_location('et_ocs_257_2026',33,pages([26])).
et_specification('et_ocs_257_2026',33,'ibm_entirex_subscription','documented_item','5. AJUSTES DE PAGAMENTO').
et_provenance('c257_2026_et_00033','et_ocs_257_2026',paragraphs([33])).
et_provenance_page('c257_2026_et_00033','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00033','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00034','ET 5.1','5.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente').
clause_of('c257_2026_et_00034','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',34,'5.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente').
et_source_item('et_ocs_257_2026',34,'5.1').
et_source_location('et_ocs_257_2026',34,pages([26])).
et_specification('et_ocs_257_2026',34,'ibm_entirex_subscription','documented_item','5.1. O BNDES avaliará o cumprimento pela CONTRATADA dos níveis de serviço definidos no item 4. O não cumprimento desses níveis ensejará aplicação de desconto à CONTRATADA, podendo atingir até 15% sobre o valor anual correspondente, sendo calculados da seguinte maneira: Grau de severidade Ajuste de pagamento Severidade 1 0,08% por hora excedente Severidade 2 0,04% por hora excedente Severidade 3 0,03% por hora excedente Severidade 4 0,01% por hora excedente').
et_provenance('c257_2026_et_00034','et_ocs_257_2026',paragraphs([34])).
et_provenance_page('c257_2026_et_00034','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00034','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00035','ET 5.2','5.2. Em caso de frações de hora ou dia, os valores estabelecidos na tabela acima serão calculados proporcionalmente.').
clause_of('c257_2026_et_00035','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',35,'5.2. Em caso de frações de hora ou dia, os valores estabelecidos na tabela acima serão calculados proporcionalmente.').
et_source_item('et_ocs_257_2026',35,'5.2').
et_source_location('et_ocs_257_2026',35,pages([26])).
et_specification('et_ocs_257_2026',35,'ibm_entirex_subscription','documented_item','5.2. Em caso de frações de hora ou dia, os valores estabelecidos na tabela acima serão calculados proporcionalmente.').
et_provenance('c257_2026_et_00035','et_ocs_257_2026',paragraphs([35])).
et_provenance_page('c257_2026_et_00035','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00035','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00036','ET 5.3','5.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
clause_of('c257_2026_et_00036','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',36,'5.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_source_item('et_ocs_257_2026',36,'5.3').
et_source_location('et_ocs_257_2026',36,pages([26])).
et_specification('et_ocs_257_2026',36,'ibm_entirex_subscription','documented_item','5.3. Os tempos de atendimento e, consequentemente, seus descontos serão aplicados de forma independente para cada um dos chamados, ainda que ocorram em intervalos de tempo concomitantes.').
et_provenance('c257_2026_et_00036','et_ocs_257_2026',paragraphs([36])).
et_provenance_page('c257_2026_et_00036','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00036','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00037','ET 5.4','5.4. Na hipótese em que a soma dos ressarcimentos exceda o limite de 15% do valor anual, além da aplicação deste percentual, a CONTRATADA poderá incorrer nas penalidades previstas no item 8.1.b.').
clause_of('c257_2026_et_00037','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',37,'5.4. Na hipótese em que a soma dos ressarcimentos exceda o limite de 15% do valor anual, além da aplicação deste percentual, a CONTRATADA poderá incorrer nas penalidades previstas no item 8.1.b.').
et_source_item('et_ocs_257_2026',37,'5.4').
et_source_location('et_ocs_257_2026',37,pages([26])).
et_specification('et_ocs_257_2026',37,'ibm_entirex_subscription','documented_item','5.4. Na hipótese em que a soma dos ressarcimentos exceda o limite de 15% do valor anual, além da aplicação deste percentual, a CONTRATADA poderá incorrer nas penalidades previstas no item 8.1.b.').
et_provenance('c257_2026_et_00037','et_ocs_257_2026',paragraphs([37])).
et_provenance_page('c257_2026_et_00037','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00037','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00038','ET 5.5','5.5. Após o pagamento antecipado correspondente ao último período de 12 meses de vigência do contrato, e na ausência de pagamento posterior por parte do BNDES, a CONTRATADA estará sujeita à penalidade descrita no item 8.1.d, por hora de atraso no atendimento dos chamados, sem prejuízo da aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 5.1.').
clause_of('c257_2026_et_00038','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',38,'5.5. Após o pagamento antecipado correspondente ao último período de 12 meses de vigência do contrato, e na ausência de pagamento posterior por parte do BNDES, a CONTRATADA estará sujeita à penalidade descrita no item 8.1.d, por hora de atraso no atendimento dos chamados, sem prejuízo da aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 5.1.').
et_source_item('et_ocs_257_2026',38,'5.5').
et_source_location('et_ocs_257_2026',38,pages([26])).
et_specification('et_ocs_257_2026',38,'ibm_entirex_subscription','documented_item','5.5. Após o pagamento antecipado correspondente ao último período de 12 meses de vigência do contrato, e na ausência de pagamento posterior por parte do BNDES, a CONTRATADA estará sujeita à penalidade descrita no item 8.1.d, por hora de atraso no atendimento dos chamados, sem prejuízo da aplicação de penalidade em caso de ajuste de pagamento acima do limite previsto no item 5.1.').
et_provenance('c257_2026_et_00038','et_ocs_257_2026',paragraphs([38])).
et_provenance_page('c257_2026_et_00038','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00038','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00039','ET 6','6. CONDIÇÕES DE PAGAMENTO').
clause_of('c257_2026_et_00039','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',39,'6. CONDIÇÕES DE PAGAMENTO').
et_source_item('et_ocs_257_2026',39,'6').
et_source_location('et_ocs_257_2026',39,pages([26])).
et_specification('et_ocs_257_2026',39,'ibm_entirex_subscription','documented_item','6. CONDIÇÕES DE PAGAMENTO').
et_provenance('c257_2026_et_00039','et_ocs_257_2026',paragraphs([39])).
et_provenance_page('c257_2026_et_00039','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00039','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00040','ET 6.1','6.1. O BNDES efetuará o pagamento referente ao serviço de subscrição em prestações anuais e antecipadas, no início da prestação do serviço, observados os limites e condições previstos no Contrato, conforme abaixo:').
clause_of('c257_2026_et_00040','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',40,'6.1. O BNDES efetuará o pagamento referente ao serviço de subscrição em prestações anuais e antecipadas, no início da prestação do serviço, observados os limites e condições previstos no Contrato, conforme abaixo:').
et_source_item('et_ocs_257_2026',40,'6.1').
et_source_location('et_ocs_257_2026',40,pages([26])).
et_specification('et_ocs_257_2026',40,'ibm_entirex_subscription','documented_item','6.1. O BNDES efetuará o pagamento referente ao serviço de subscrição em prestações anuais e antecipadas, no início da prestação do serviço, observados os limites e condições previstos no Contrato, conforme abaixo:').
et_provenance('c257_2026_et_00040','et_ocs_257_2026',paragraphs([40])).
et_provenance_page('c257_2026_et_00040','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00040','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00041','ET 6.1.1','6.1.1.Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12').
clause_of('c257_2026_et_00041','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',41,'6.1.1.Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12').
et_source_item('et_ocs_257_2026',41,'6.1.1').
et_source_location('et_ocs_257_2026',41,pages([26])).
et_specification('et_ocs_257_2026',41,'ibm_entirex_subscription','documented_item','6.1.1.Primeiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação nos 12').
et_provenance('c257_2026_et_00041','et_ocs_257_2026',paragraphs([41])).
et_provenance_page('c257_2026_et_00041','et_ocs_257_2026',pages([26])).
et_clause_scope('c257_2026_et_00041','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00042','ET 6.1.1','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c257_2026_et_00042','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',42,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_257_2026',42,'pagina_27').
et_source_location('et_ocs_257_2026',42,pages([27])).
et_specification('et_ocs_257_2026',42,'ibm_entirex_subscription','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c257_2026_et_00042','et_ocs_257_2026',paragraphs([42])).
et_provenance_page('c257_2026_et_00042','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00042','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00043','ET 6.1.1','primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
clause_of('c257_2026_et_00043','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',43,'primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
et_source_item('et_ocs_257_2026',43,'pagina_27').
et_source_location('et_ocs_257_2026',43,pages([27])).
et_specification('et_ocs_257_2026',43,'ibm_entirex_subscription','documented_item','primeiros meses de contrato, após emissão de Termo de recebimento Definitivo emitido pelo BNDES;').
et_provenance('c257_2026_et_00043','et_ocs_257_2026',paragraphs([43])).
et_provenance_page('c257_2026_et_00043','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00043','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00044','ET 6.1.2','6.1.2.Segundo ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES;').
clause_of('c257_2026_et_00044','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',44,'6.1.2.Segundo ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES;').
et_source_item('et_ocs_257_2026',44,'6.1.2').
et_source_location('et_ocs_257_2026',44,pages([27])).
et_specification('et_ocs_257_2026',44,'ibm_entirex_subscription','documented_item','6.1.2.Segundo ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 13º ao 24º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES;').
et_provenance('c257_2026_et_00044','et_ocs_257_2026',paragraphs([44])).
et_provenance_page('c257_2026_et_00044','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00044','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00045','ET 6.1.3','6.1.3.Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES.').
clause_of('c257_2026_et_00045','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',45,'6.1.3.Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES.').
et_source_item('et_ocs_257_2026',45,'6.1.3').
et_source_location('et_ocs_257_2026',45,pages([27])).
et_specification('et_ocs_257_2026',45,'ibm_entirex_subscription','documented_item','6.1.3.Terceiro ano: Mediante comprovação de que a CONTRATADA firmou o serviço junto à fabricante em favor do BNDES para prestação do 25º ao 36º mês de contrato, após emissão de Termo de recebimento definitivo emitido pelo BNDES.').
et_provenance('c257_2026_et_00045','et_ocs_257_2026',paragraphs([45])).
et_provenance_page('c257_2026_et_00045','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00045','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00046','ET 6.2','6.2. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações por ela prestadas.').
clause_of('c257_2026_et_00046','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',46,'6.2. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações por ela prestadas.').
et_source_item('et_ocs_257_2026',46,'6.2').
et_source_location('et_ocs_257_2026',46,pages([27])).
et_specification('et_ocs_257_2026',46,'ibm_entirex_subscription','documented_item','6.2. Os pagamentos a serem efetuados em favor da CONTRATADA estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações por ela prestadas.').
et_provenance('c257_2026_et_00046','et_ocs_257_2026',paragraphs([46])).
et_provenance_page('c257_2026_et_00046','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00046','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00047','ET 6.3','6.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
clause_of('c257_2026_et_00047','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',47,'6.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
et_source_item('et_ocs_257_2026',47,'6.3').
et_source_location('et_ocs_257_2026',47,pages([27])).
et_specification('et_ocs_257_2026',47,'ibm_entirex_subscription','documented_item','6.3. Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pela CONTRATADA.').
et_provenance('c257_2026_et_00047','et_ocs_257_2026',paragraphs([47])).
et_provenance_page('c257_2026_et_00047','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00047','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00048','ET 7','7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
clause_of('c257_2026_et_00048','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',48,'7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_source_item('et_ocs_257_2026',48,'7').
et_source_location('et_ocs_257_2026',48,pages([27])).
et_specification('et_ocs_257_2026',48,'ibm_entirex_subscription','documented_item','7. OBRIGAÇÕES ESPECIAIS DA CONTRATADA').
et_provenance('c257_2026_et_00048','et_ocs_257_2026',paragraphs([48])).
et_provenance_page('c257_2026_et_00048','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00048','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00049','ET 7.1','7.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constitui obrigação da CONTRATADA: a. Conforme exposto no item 4.7, a CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de planilha, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando- se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. Abaixo segue a sugestão de modelo de tabela: (A) # INC (B) DESCRIÇÃO (C) SEVERIDADE (D) DT/HR ABERTURA (E) DT/HR RESPOSTA (F) TEMPO DE REAÇÃO (G) SLA OK?').
clause_of('c257_2026_et_00049','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',49,'7.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constitui obrigação da CONTRATADA: a. Conforme exposto no item 4.7, a CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de planilha, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando- se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. Abaixo segue a sugestão de modelo de tabela: (A) # INC (B) DESCRIÇÃO (C) SEVERIDADE (D) DT/HR ABERTURA (E) DT/HR RESPOSTA (F) TEMPO DE REAÇÃO (G) SLA OK?').
et_source_item('et_ocs_257_2026',49,'7.1').
et_source_location('et_ocs_257_2026',49,pages([27])).
et_specification('et_ocs_257_2026',49,'ibm_entirex_subscription','documented_item','7.1. Além de outras obrigações estabelecidas no Contrato, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, constitui obrigação da CONTRATADA: a. Conforme exposto no item 4.7, a CONTRATADA deverá apresentar, mensalmente, os níveis de serviço alcançados por meio de planilha, contendo, minimamente, identificação do incidente, descrição, severidade, data e hora da abertura do chamado, data e hora da resposta da CONTRATADA (tempo de reação) e indicação de nível de serviço atendido ou não, responsabilizando- se pela exatidão das informações, sem prejuízo da fiscalização realizada pelo BNDES. Abaixo segue a sugestão de modelo de tabela: (A) # INC (B) DESCRIÇÃO (C) SEVERIDADE (D) DT/HR ABERTURA (E) DT/HR RESPOSTA (F) TEMPO DE REAÇÃO (G) SLA OK?').
et_provenance('c257_2026_et_00049','et_ocs_257_2026',paragraphs([49])).
et_provenance_page('c257_2026_et_00049','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00049','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00050','ET 999999','999999.... XXX..... 1, 2 OU 3 DD/MM/AAAA HH:MM DD/MM/AAAA HH:MM (E) - (D) S/N').
clause_of('c257_2026_et_00050','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',50,'999999.... XXX..... 1, 2 OU 3 DD/MM/AAAA HH:MM DD/MM/AAAA HH:MM (E) - (D) S/N').
et_source_item('et_ocs_257_2026',50,'999999').
et_source_location('et_ocs_257_2026',50,pages([27])).
et_specification('et_ocs_257_2026',50,'ibm_entirex_subscription','documented_item','999999.... XXX..... 1, 2 OU 3 DD/MM/AAAA HH:MM DD/MM/AAAA HH:MM (E) - (D) S/N').
et_provenance('c257_2026_et_00050','et_ocs_257_2026',paragraphs([50])).
et_provenance_page('c257_2026_et_00050','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00050','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00051','ET 8','8. PENALIDADES').
clause_of('c257_2026_et_00051','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',51,'8. PENALIDADES').
et_source_item('et_ocs_257_2026',51,'8').
et_source_location('et_ocs_257_2026',51,pages([27])).
et_specification('et_ocs_257_2026',51,'ibm_entirex_subscription','documented_item','8. PENALIDADES').
et_provenance('c257_2026_et_00051','et_ocs_257_2026',paragraphs([51])).
et_provenance_page('c257_2026_et_00051','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00051','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00052','ET 8.1','8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a').
clause_of('c257_2026_et_00052','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',52,'8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a').
et_source_item('et_ocs_257_2026',52,'8.1').
et_source_location('et_ocs_257_2026',52,pages([27])).
et_specification('et_ocs_257_2026',52,'ibm_entirex_subscription','documented_item','8.1. Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, a').
et_provenance('c257_2026_et_00052','et_ocs_257_2026',paragraphs([52])).
et_provenance_page('c257_2026_et_00052','et_ocs_257_2026',pages([27])).
et_clause_scope('c257_2026_et_00052','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00053','ET 8.1','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c257_2026_et_00053','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',53,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_257_2026',53,'pagina_28').
et_source_location('et_ocs_257_2026',53,pages([28])).
et_specification('et_ocs_257_2026',53,'ibm_entirex_subscription','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c257_2026_et_00053','et_ocs_257_2026',paragraphs([53])).
et_provenance_page('c257_2026_et_00053','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00053','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00054','ET 8.1','CONTRATADA ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
clause_of('c257_2026_et_00054','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',54,'CONTRATADA ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_source_item('et_ocs_257_2026',54,'pagina_28').
et_source_location('et_ocs_257_2026',54,pages([28])).
et_specification('et_ocs_257_2026',54,'ibm_entirex_subscription','documented_item','CONTRATADA ficará sujeita às seguintes penalidades, observados os limites e condições previstos no Contrato:').
et_provenance('c257_2026_et_00054','et_ocs_257_2026',paragraphs([54])).
et_provenance_page('c257_2026_et_00054','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00054','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00055','ET 8.1','a. Advertência;').
clause_of('c257_2026_et_00055','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',55,'a. Advertência;').
et_source_item('et_ocs_257_2026',55,'pagina_28').
et_source_location('et_ocs_257_2026',55,pages([28])).
et_specification('et_ocs_257_2026',55,'ibm_entirex_subscription','documented_item','a. Advertência;').
et_provenance('c257_2026_et_00055','et_ocs_257_2026',paragraphs([55])).
et_provenance_page('c257_2026_et_00055','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00055','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00056','ET 8.1','b. Multa de 0,1% sobre o valor global do contrato, por hora de atraso no atendimento dos chamados, até o limite de 10% sobre o valor global do contrato, caso seja ultrapassado o limite previsto no item 5.4;').
clause_of('c257_2026_et_00056','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',56,'b. Multa de 0,1% sobre o valor global do contrato, por hora de atraso no atendimento dos chamados, até o limite de 10% sobre o valor global do contrato, caso seja ultrapassado o limite previsto no item 5.4;').
et_source_item('et_ocs_257_2026',56,'pagina_28').
et_source_location('et_ocs_257_2026',56,pages([28])).
et_specification('et_ocs_257_2026',56,'ibm_entirex_subscription','documented_item','b. Multa de 0,1% sobre o valor global do contrato, por hora de atraso no atendimento dos chamados, até o limite de 10% sobre o valor global do contrato, caso seja ultrapassado o limite previsto no item 5.4;').
et_provenance('c257_2026_et_00056','et_ocs_257_2026',paragraphs([56])).
et_provenance_page('c257_2026_et_00056','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00056','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00057','ET 8.1','c. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidindo sobre o valor global do contrato, no caso de outros inadimplementos contratuais não previstos no item anterior;').
clause_of('c257_2026_et_00057','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',57,'c. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidindo sobre o valor global do contrato, no caso de outros inadimplementos contratuais não previstos no item anterior;').
et_source_item('et_ocs_257_2026',57,'pagina_28').
et_source_location('et_ocs_257_2026',57,pages([28])).
et_specification('et_ocs_257_2026',57,'ibm_entirex_subscription','documented_item','c. Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidindo sobre o valor global do contrato, no caso de outros inadimplementos contratuais não previstos no item anterior;').
et_provenance('c257_2026_et_00057','et_ocs_257_2026',paragraphs([57])).
et_provenance_page('c257_2026_et_00057','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00057','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00058','ET 8.1','d. Multa, conforme o cálculo do item 5.1, para o caso de descumprimento dos níveis de serviço ocorridos no último ano de vigência contratual, em caso de ausência de pagamento posterior por parte do BNDES, conforme o item 5.5.').
clause_of('c257_2026_et_00058','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',58,'d. Multa, conforme o cálculo do item 5.1, para o caso de descumprimento dos níveis de serviço ocorridos no último ano de vigência contratual, em caso de ausência de pagamento posterior por parte do BNDES, conforme o item 5.5.').
et_source_item('et_ocs_257_2026',58,'pagina_28').
et_source_location('et_ocs_257_2026',58,pages([28])).
et_specification('et_ocs_257_2026',58,'ibm_entirex_subscription','documented_item','d. Multa, conforme o cálculo do item 5.1, para o caso de descumprimento dos níveis de serviço ocorridos no último ano de vigência contratual, em caso de ausência de pagamento posterior por parte do BNDES, conforme o item 5.5.').
et_provenance('c257_2026_et_00058','et_ocs_257_2026',paragraphs([58])).
et_provenance_page('c257_2026_et_00058','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00058','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00059','ET 8.2','8.2. O total das multas aplicadas não poderá exceder o montante de 10% (dez por cento) do valor global do Contrato durante a vigência contratual.').
clause_of('c257_2026_et_00059','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',59,'8.2. O total das multas aplicadas não poderá exceder o montante de 10% (dez por cento) do valor global do Contrato durante a vigência contratual.').
et_source_item('et_ocs_257_2026',59,'8.2').
et_source_location('et_ocs_257_2026',59,pages([28])).
et_specification('et_ocs_257_2026',59,'ibm_entirex_subscription','documented_item','8.2. O total das multas aplicadas não poderá exceder o montante de 10% (dez por cento) do valor global do Contrato durante a vigência contratual.').
et_provenance('c257_2026_et_00059','et_ocs_257_2026',paragraphs([59])).
et_provenance_page('c257_2026_et_00059','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00059','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00060','ET 9','9. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
clause_of('c257_2026_et_00060','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',60,'9. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_source_item('et_ocs_257_2026',60,'9').
et_source_location('et_ocs_257_2026',60,pages([28])).
et_specification('et_ocs_257_2026',60,'ibm_entirex_subscription','documented_item','9. EQUILÍBRIO ECONÔMICO-FINANCEIRO').
et_provenance('c257_2026_et_00060','et_ocs_257_2026',paragraphs([60])).
et_provenance_page('c257_2026_et_00060','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00060','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00061','ET 9.1','9.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
clause_of('c257_2026_et_00061','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',61,'9.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_source_item('et_ocs_257_2026',61,'9.1').
et_source_location('et_ocs_257_2026',61,pages([28])).
et_specification('et_ocs_257_2026',61,'ibm_entirex_subscription','documented_item','9.1. Os valores contratuais serão atualizados por intermédio de reajuste de preços, nas condições contratualmente estabelecidas, com base no índice Custo da Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada - IPEA, ou outro índice que vier a substituí-lo, para fins de reajuste anual dos preços, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com a Lei nº 10.192, de 14 de fevereiro de 2001.').
et_provenance('c257_2026_et_00061','et_ocs_257_2026',paragraphs([61])).
et_provenance_page('c257_2026_et_00061','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00061','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00062','ET 9.2','9.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
clause_of('c257_2026_et_00062','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',62,'9.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
et_source_item('et_ocs_257_2026',62,'9.2').
et_source_location('et_ocs_257_2026',62,pages([28])).
et_specification('et_ocs_257_2026',62,'ibm_entirex_subscription','documented_item','9.2. A manutenção do equilíbrio econômico-financeiro poderá ser realizada ainda por intermédio da revisão dos valores ofertados, nos termos fixados na legislação e no Edital, quando ocorrer evento extraordinário, que onere ou desonere as obrigações pactuadas com o BNDES.').
et_provenance('c257_2026_et_00062','et_ocs_257_2026',paragraphs([62])).
et_provenance_page('c257_2026_et_00062','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00062','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00063','ET 10','10. GARANTIA CONTRATUAL').
clause_of('c257_2026_et_00063','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',63,'10. GARANTIA CONTRATUAL').
et_source_item('et_ocs_257_2026',63,'10').
et_source_location('et_ocs_257_2026',63,pages([28])).
et_specification('et_ocs_257_2026',63,'ibm_entirex_subscription','documented_item','10. GARANTIA CONTRATUAL').
et_provenance('c257_2026_et_00063','et_ocs_257_2026',paragraphs([63])).
et_provenance_page('c257_2026_et_00063','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00063','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00064','ET 10.1','10.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor global do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c257_2026_et_00064','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',64,'10.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor global do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_source_item('et_ocs_257_2026',64,'10.1').
et_source_location('et_ocs_257_2026',64,pages([28])).
et_specification('et_ocs_257_2026',64,'ibm_entirex_subscription','documented_item','10.1. A CONTRATADA deverá prestar garantia contratual, no prazo de até 10 (dez) dias úteis, contados da assinatura do Contrato, sob pena de aplicação das penalidades contratualmente previstas, observadas as condições fixadas pelo BNDES para a sua aceitação, no valor correspondente a 5% (cinco por cento) do valor global do Contrato, que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
et_provenance('c257_2026_et_00064','et_ocs_257_2026',paragraphs([64])).
et_provenance_page('c257_2026_et_00064','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00064','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00065','ET 11','11. CONFIDENCIALIDADE').
clause_of('c257_2026_et_00065','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',65,'11. CONFIDENCIALIDADE').
et_source_item('et_ocs_257_2026',65,'11').
et_source_location('et_ocs_257_2026',65,pages([28])).
et_specification('et_ocs_257_2026',65,'ibm_entirex_subscription','documented_item','11. CONFIDENCIALIDADE').
et_provenance('c257_2026_et_00065','et_ocs_257_2026',paragraphs([65])).
et_provenance_page('c257_2026_et_00065','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00065','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00066','ET 11.1','11.1. Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, a CONTRATADA deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES,').
clause_of('c257_2026_et_00066','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',66,'11.1. Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, a CONTRATADA deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES,').
et_source_item('et_ocs_257_2026',66,'11.1').
et_source_location('et_ocs_257_2026',66,pages([28])).
et_specification('et_ocs_257_2026',66,'ibm_entirex_subscription','documented_item','11.1. Considerando a natureza confidencial de determinadas informações relacionadas à execução do objeto contratual, a CONTRATADA deverá cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES,').
et_provenance('c257_2026_et_00066','et_ocs_257_2026',paragraphs([66])).
et_provenance_page('c257_2026_et_00066','et_ocs_257_2026',pages([28])).
et_clause_scope('c257_2026_et_00066','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00067','ET 11.1','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
clause_of('c257_2026_et_00067','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',67,'ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_source_item('et_ocs_257_2026',67,'pagina_29').
et_source_location('et_ocs_257_2026',67,pages([29])).
et_specification('et_ocs_257_2026',67,'ibm_entirex_subscription','documented_item','ANEXO I – ESPECIFICAÇÕES TÉCNICAS').
et_provenance('c257_2026_et_00067','et_ocs_257_2026',paragraphs([67])).
et_provenance_page('c257_2026_et_00067','et_ocs_257_2026',pages([29])).
et_clause_scope('c257_2026_et_00067','general').
contract_clause('contrato_ocs_257_2026','c257_2026_et_00068','ET 11.1','necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal.').
clause_of('c257_2026_et_00068','contrato_ocs_257_2026').
et_source_paragraph('et_ocs_257_2026',68,'necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal.').
et_source_item('et_ocs_257_2026',68,'pagina_29').
et_source_location('et_ocs_257_2026',68,pages([29])).
et_specification('et_ocs_257_2026',68,'ibm_entirex_subscription','documented_item','necessárias para assegurar a integridade e o sigilo dos dados, devendo apresentar Termos de Confidencialidade assinados por seu Representante Legal.').
et_provenance('c257_2026_et_00068','et_ocs_257_2026',paragraphs([68])).
et_provenance_page('c257_2026_et_00068','et_ocs_257_2026',pages([29])).
et_clause_scope('c257_2026_et_00068','general').
et_document('et_ocs_257_2026','Contrato_OCS_257_2026.pdf','c226991d8f48a73586def47233dc5638be5958ab4dd9e2857e57c80c989dd554').
et_document_for_contract('et_ocs_257_2026','contrato_ocs_257_2026').
et_document_pdf_pages('et_ocs_257_2026',[23,24,25,26,27,28,29]).
et_document_link('et_ocs_257_2026','contrato_ocs_257_2026','c257_2026_main_00004').
annex_document_status('contrato_ocs_257_2026',2,'contract_annex_document').
annex_source_unit('doc_ocs_257_2026',2,'page_30',[30],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO II - PROPOSTA 30').
annex_source_unit('doc_ocs_257_2026',2,'page_31',[31],'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 CONTRATO INTERNACIONAL PASSPORT ADVANTAGE IBM CARTA PEDIDO Ao Cliente: BANCO NACIONAL DE DESENVOLVIMENTO ECONOMICO E SOCIAL Cédigo de Cliente IBM (ICN): 052700 Enderego: AV REPUBLICA DO CHILE, 100 20031-917— RIO DE JANEIRO - RJ CNPJ: 33.657.248/0001-89 Data Base dos Precos 01/03/2026 Data de emissdo deste instrumento: 25/03/2026 Referéncia: Site Passport Advantage IBM N2 7154024 Carta Pedido N2: 21681989 Assunto: Cessdo de Uso de Licenga de Programas IBM Se o presente Documento n@o for entregue assinado a IBM até 24-Abr-2026, esta se reserva 0 direito de recusé-lo. Prezados Senhores, Ratificando nossos entendimentos anteriores, apresentamos as condigdes acordadas para a cessdo de uso de Licenga dos Programas IBM abaixo relacionados: 1. CONFIGURACAO DE PROGRAMAS (*) A IBM envidarad esforcos para atender os prazos solicitados pelo Cliente para a entrega dos Produtos contratados e mantera o Cliente atualizado com relacao a previsdo de entrega. Cédigo do — Prego Total = Vigéncia da Produto Descrigao Qtd. Cobrancga (RS) Renovacgao Assinatura IBM EntireX for z/OS Expira no DOQMMZX Resource Value Unit 58 Anual 1.897.177,26 Término da 36 meses Subscription License Assinatura VALOR TOTAL DA CONFIGURACAO R$ | 1.897.177,26 Carta Pedido N°: 21681989 Pagina 1 de 5 MPC 2011069').
annex_source_unit('doc_ocs_257_2026',2,'page_32',[32],'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 2. TRIBUTOS 2.1 Os encargos/precos dos Servicos e/ou Produtos, objeto deste Contrato, incluem todos os tributos incidentes na data-base, de responsabilidade da IBM, com excecdo do IBS (Imposto sobre Bens e Servicos) e da CBS (Contribuigéo sobre Bens e Servicos), que seréo cobrados por ocasido do faturamento e destacados separadamente na Nota Fiscal, conforme a legislacdo aplicavel. 2.2 A IBM e o CLIENTE reconhecem que eventuais alteracdes na legislagdo tributaria, inclusive decorrentes da Reforma Tributaria, como mudangas nas aliquotas, bases ou formas de calculo e recolhimento de tributos, quanto a tributacdo dos itens que integram o custo dos servicos/produtos, ou quanto a qualquer outro aspecto legal, inclusive resultantes de decisdes judiciais ou criagdo e incidéncia de novos tributos, assim como alteracgdes relativas 4 origem/destino dos Produtos, locais de prestagdo dos Servicgos, formas de comercializagdo ou classificagdo tributaria, implicardo a alteragdo dos precos contratados, de forma a refletir 0 aumento ou a diminuigdo efetivamente ocorrido, garantindo o equilibrio econdmico-financeiro. 2.3 Nos contratos de servicos nado devera ser deduzido do valor a pagar junto a IBM qualquer retencgao efetuada em cumprimento de norma municipal que esteja em desacordo com a Lei Complementar Federal 116/03 ou norma posterior que altere as regras de retencdo que devem ser observadas pelos Municipios na edic¢do de regras de retencado de ISS. 2.4 A CONTRATADA realizaré o LICENCIAMENTO e/ou CESSAO DO USO DE SOFTWARE E SEU RESPECTIVO FATURAMENTO pelo seu estabelecimento no Municipio de Hortolandia - Rodovia Jornalista Francisco Aguirre Proenca, S/N , SP-101, KM 09, Chacaréa Assay, inscrita no CNPJ sob 0 n2 33.372.251/0062-78. 3. FATURAMENTO E PAGAMENTO O pagamento dos encargos/precos indicados na clausula 1 acima sera devido contra apresentacao da Nota Fiscal Fatura (NFF) ou Fatura ao Cliente, conforme especificado no respectivo documento, sendo certo, no entanto, que so havera incidéncia de encargos morat6rios caso o referido pagamento nao seja efetivado no periodo abaixo. 3.1. Os encargos moratorios passardo a incidir apds 30 (trinta) dias da data de emissdo da NFF ou Fatura, inclusive. O nao pagamento de quaisquer valores devidos pelo Cliente no periodo acima mencionado implicara a incidéncia dos seguintes encargos moratorios, até a data do efetivo pagamento: * Corregdo Monetaria com base na evolugao do IGP-M (FGV), mais juros de mora de 1% (hum por cento) ao més, ambos calculados "pro rata die"; e * Multa moratéria de 2% (dois por cento) sobre o saldo devedor em atraso. 3.2. As Partes se comprometem a rever o equilibrio contratual sempre que ocorrer um fato ou ato superveniente que resulte na imposigado de um énus excessivo para qualquer uma delas, refletido nos valores e pregos envolvidos neste Contrato. Entre outros, considera-se caracterizado 0 6nus excessivo quando o valor do Dolar Norte Americano acumular uma variacao positiva ou negativa igual ou superior a 5 (cinco) pontos percentuais no periodo compreendido entre o dia anterior a emissdo do presente instrumento e o dia imediatamente anterior 4 data do faturamento. A variagdo sera calculada de acordo com a taxa média de cambio para a venda, divulgada pelo Sistema de Informagées do Banco Central do Brasil (SISBACEN), transac¢do PTAX. Carta Pedido N°: 21681989 Pagina 2 de 5 MPC 2011069').
annex_source_unit('doc_ocs_257_2026',2,'page_33',[33],'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 Para efeitos de aplicagado desta clausula, a parte que se considerar em desequilibrio contratual devera notificar a outra até o dia imediatamente anterior 4 emissao da fatura, apresentando as raz6es que justifiquem seu pedido de revisdo. Apds essa data, o desequilibrio contratual ndo mais podera ser invocado em relacao a fatura emitida. Caso as Partes néo cheguem a um acordo quanto aos novos valores e ndo encontrem outra solucdo satisfatéria em 5 (cinco) dias Uteis, contados da data da notificagdo de uma das Partes da ocorréncia do desequilibrio contratual e da caracterizacdo do 6nus excessivo, este instrumento podera ser rescindido por qualquer das Partes, mediante aviso escrito com noventa dias de antecedéncia, aplicando-se os encargos remanescentes devidos. Nos termos da Lei de Liberdade Econémica (Lei n2 13.874/2019) e observada a plena autonomia e vontade das partes, fica reconhecido que a clausula acima, bem como todo o contetdo deste instrumento, foram devidamente discutidos e aprovados durante o processo de negocia¢ao, e refletem a racionalidade econdmica das partes, a liberdade contratual, a paridade, a simetria e os riscos assumidos por cada uma das partes. Dessa forma, toda discussao (judicial, inclusive) devera considerar as disposigdes expressas nesse instrumento e os termos da Lei de Liberdade Econémica (Lei n°? 13.874/2019). 3.3. Os Precos serdo reajustados a cada 12 (doze) meses a partir da data de assinatura deste Contrato, com base na variacdo do {ndice de Precos ao Consumidor Amplo (IPCA) - do Instituto Brasileiro de Geografia e Estatistica (IBGE) ocorrida entre o més anterior 4 Data Base dos Precos e o més anterior ao més em que o reajuste for aplicado. 3.3.1 Caso, durante a vigéncia do presente Instrumento, em decorréncia de alteracao na legislagao vigente, venha a ser possivel o reajuste dos Precos em periodicidade inferior aquela ora pactuada, as Partes concordam em reavaliar a periodicidade do reajuste, a partir da data de ocorréncia de tal possibilidade, com base na variagdo do IPCA (IBGE) e mantidas as demais condic¢ées previstas neste instrumento. 3.3.2. Caso o IPCA seja extinto, venha a se tornar inaplicavel em virtude de disposi¢do legal ou, por qualquer outro motivo, seja impossivel a sua utilizag&o, as Partes concordam na utilizag&o do [ndice de Precos ao Consumidor da Fundacao Instituto de Pesquisas Econémicas (IPC-FIPE) e caso este também venha a ser extinto ou se torne por qualquer razdo inaplicavel, as Partes concordam na utilizagao de indice de reconhecida idoneidade e abrangéncia nacional, que melhor reflita a perda do poder aquisitivo da moeda, dentre os legalmente aplicaveis. 4. CONDICOES CONTRATUAIS 4.1. As condi¢ées da licenga de uso dos Programas IBM objeto do presente encontram-se detalhadas na verséo disponivel, na data de emissdo deste instrumento, dos documentos listados a seguir (i) 0 Acordo Internacional de Licenciamento de Programa (“IPLA"), publicado em https://www.ibm.com/support/customer/csol/terms/?ref=i125-3301-15-10-2021-zz-pt-br ; (ii) os Documentos denominados “Informagao da Licenga” (ou em inglés “IBM License Information Document”) que acompanham os Programas e que podem ser pesquisados por nome dos Programas IBM em http://www- 03.ibm.com/software/sla/sladb.nsf/search/ ;e (iii) 0 Contrato IBM Internacional Passport Advantage ("IBM International Passport Advantage Agreement" ou “IPAA”), publicado em http://www-01.ibm.com/software/passportadvantage/pa_agreements.html. 4.2. Mediante a assinatura do contrato de que trata o item 4.5 o Cliente (i) declara ter tido acesso e ter lido os termos e condigdes do IPLA, da(s) Informagao(des) da Licenca aplicavel(is) e do IPAA; e (ii) reconhece que os Programas IBM licenciados sob o presente instrumento sujeitam-se as disposi¢des do IPLA, da(s) Informacao(des) da Licenga aplicavel(is) e do IPAA. Carta Pedido N°: 21681989 Pagina 3 de 5 MPC 2011069').
annex_source_unit('doc_ocs_257_2026',2,'page_34',[34],'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 4.3. Para os Programas IBM elegiveis 4 subcapacidade, na forma descrita no IPLA, na(s) Informagao(des) da Licencga aplicavel(is) e no IPAA, e conforme detalhado em http:/Awww.ibm.com/software/lotus/passportadvantage/subcaplicensing.html, o Cliente reconhece como condic&o da licenga de uso de mencionados Programas IBM o quanto segue: (i) os Programas IBM elegiveis devem estar contidos na lista dos sistemas operacionais previstos para um ambiente de virtualizagdo e tecnologia de virtualizacdo elegiveis, conforme publicado no site da IBM anteriormente mencionado; e (ii) o ILMT (IBM License Metric Tool) fornecido pela IBM é executavel, conforme informado no site da IBM anteriormente mencionado. “Pei 4.3.1. Os Programas que nao se enquadrarem nos critérios de Capacidade Total. acima, sdo licenciados utilizando os termos 4.3.2. O Cliente realizara a instalagéo da versdo mais recente do ILMT dentro de 90 (noventa) dias apds a assinatura do contrato de que trata 0 item 4.5, para permitir a coleta dos dados de Capacidade de Virtualizacéo pelo Produto de Subcapacidade Elegivel e a geracgdo de Relatdrios de Auditoria de acordo com os termos da Licenga de Subcapacidade, tudo em conformidade com o disposto no IPAA 4.4. Caso seja verificado que o Cliente tenha utilizado qualquer Programa excedendo seu uso autorizado ou se nao estiver em conformidade com os Termos do IPAA, a IBM notificara o Cliente, por escrito, a respeito. O Cliente reconhece que nesta hipétese serdo devidos pelo Cliente os encargos/precos relacionados a: 1) qualquer uso em excesso, 2) Suporte e Subscri¢do de Programas para tal uso em excesso para o menor periodo entre a duracdo de tal uso em excesso ou dois anos e 3) quaisquer encargos adicionais e outras obrigacdes apurados, nos termos das disposicgdes aplicaveis do IPAA. 4.5. Apés a aceitagdo deste Instrumento, o Cliente devera emitir e enviar um contrato, com base neste documento, para assinatura da IBM. 4.5.1. Nos termos da lei aplicavel, incluindo mas nao se limitando a Lei 8.666/93, o contrato ser emitido pelo Cliente refletiré as condigdes deste Instrumento, incorporando-o como parte integrante do contrato especialmente no que diz respeito as condi¢gdes da cessdo de uso das licengas do(s) Programa(s), e incluira as clausulas sobre a completa qualificacao das partes, a forma de contratacao (referéncia ao processo administrativo de licitagdo, dispensa ou inexigibilidade), aceitagdo dos servicos (compativel com o objeto), crédito pelo qual correra a despesa (dotagado orgamentaria e emissdo de nota de empenho), direitos e responsabilidades das partes, casos de rescisdo que poderdo apenas citar o artigo prdprio da lei aplicavel, a legislacdo aplicavel e o foro. 4.5.2. A IBM obriga-se a manter durante toda a execucdo do contrato, a compatibilidade com as suas obrigagdes assumidas e todas as condicdes de habilitagdo e qualificagéo comprovadas quando da assinatura do contrato. 4.5.3. A IBM sera responsavel pelos danos diretos que causar ao Cliente e/ou a terceiros, nos termos do art. 70 da Lei 8.666/93. Ficam excluidos os danos indiretos, como por exemplo, perda de lucros ou de receita. 4.5.4 A IBM obriga-se a aceitar o aumento ou diminuigdo do valor total do contrato corrigido anualmente até o limite de 25% (vinte e cinco por cento) nos termos da lei aplicavel. 4.6. O Anexo de Processamento de Dados da IBM em http://ibm.com/dpa (DPA) e os Apéndices do DPA aplicaveis sdo aplicados a dados pessoais contidos no Conteudo, se e na medida em que: i) o Regulamento Europeu Geral sobre a Protegdo de Dados (EU/2016/679) (GDPR); ou ii) outras leis de protegdo de dados identificadas em Carta Pedido N°: 21681989 Pagina 4 de 5 MPC 2011069').
annex_source_unit('doc_ocs_257_2026',2,'page_35',[35],'IBM BRASIL - Indistria, Maquinas e Servigos Ltda. Rodovia SP-101 - Trecho Campinas - Monte Mor, Km 9 = Hortolandia - SP - CEP 13185-900 - Tel.: (19) 3887-7000 Internet: WWW. IBM.COM.BR CNPJ: 33.372.251/0062-78 http://ibm.com/dpa/dpl sejam aplicaveis. O Apéndice do DPA aplicavel ao Servico pode ser encontrado NO LINK: http://www-03.ibm.com/software/sla/sladb.nsf/sla/dpa/ 5. DISPOSIGOES FINAIS 5.1. Os termos e condic¢ées do presente, em especial aqueles relacionados na clausula 4 acima e os do Suplemento de Garantia Estendida constituem o Acordo completo relativo a cessdo de uso da licencga dos Programas acima e substituem qualquer comunicacao prévia, verbal ou escrita anterior trocada entre as partes. As Partes concordam que este Instrumento podera ser assinado mediante a utilizagdo de assinatura digital, com certificado emitido no padrao ICP-Brasil ou assinatura eletrénica, em conformidade com as disposi¢gées do § 22 do artigo 10 da MP n2 2.200-2 sendo, em qualquer uma das hipoteses, plenamente valida e aceita pelas Partes. de de De Acordo: De Acordo: BNDES: BANCO NACIONAL DE IBM Brasil — Industria, Maquinas e DESENVOLVIMENTO ECONOMICO E Servicgos LTDA. SOCIAL Por, Por, Representante Legal Representante Legal Nome (legivel): Nome (legivel): CPF: CPF: TESTEMUNHAS: Assinatura Assinatura Nome (legivel): Nome (legivel): CPF: CPF: Carta Pedido N°: 21681989 Pagina 5 de 5 MPC 2011069').
annex_document_status('contrato_ocs_257_2026',3,'contract_annex_document').
annex_source_unit('doc_ocs_257_2026',3,'page_36',[36],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO III – MATRIZ DE RISCOS Categoria do Descrição Consequência Medidas Alocação do Risco Mitigadoras Risco Atraso na execução Período sem Diligência da Contratada do objeto contratual cobertura dos Contratada na por culpa da serviços de execução Contratada. suporte e contratual. orientação técnica e aplicação de penalidades. Fatos retardadores ou Período sem Planejamento Contratada impeditivos da cobertura dos empresarial. execução do Contrato serviços de próprios do risco suporte e ordinário da atividade orientação Risco Atinente empresarial ou da técnica. Ao Tempo da execução. Execução Atraso na execução Período sem Cumprimento BNDES do objeto contratual cobertura dos pelo BNDES por culpa do BNDES serviços de das atividades suporte e necessárias a orientação regular técnica. execução contratual. Fatos retardadores ou Aumento do Revisão de preço. BNDES impeditivos da custo do execução do Contrato produto e/ou do que não estejam na serviço. sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual. 36 Elaborado por: Revisado por: Daniel da Cunha Schmidt Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
annex_source_unit('doc_ocs_257_2026',3,'page_37',[37],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Alteração de Aumento ou Planejamento Contratada enquadramento diminuição do tributário. tributário, em razão lucro da do resultado ou de Contratada. mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência Risco da tributária. Atividade Variação cambial Aumento do Instrumentos Contratada Empresarial financeiros custo do produto e/ou de proteção cambial do serviço. (hedge). Variação da Aumento ou Previsão de BNDES, até o inflação. diminuição do reajuste anual. índice de custo do reajuste; produto e/ou Contratada, do serviço. se acima do índice de reajuste. Impossibilidade Problemas na Mapeamento de BNDES instalação de operação do customizações e atualização e/ou software planejamento na correção fornecida implementação de Risco Técnico nos termos dos melhorias do e/ou Operacional serviços de suporte, software em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço Responsabilização do Débito ou Ressarcimento, Contratada BNDES por crédito tributário pela Contratada, recolhimento indevido ou fiscal (não ou retenção de em valor menor ou tributário). pagamento e Risco Tributário maior que o compensação e Fiscal (não necessário, ou ainda com valores a tributário). de ausência de esta devidos, da recolhimento, quando quantia devido, sem que haja despendida pelo culpa do BNDES. BNDES. 37 Elaborado por: Revisado por: Daniel da Cunha Schmidt Gedir Fabiano de Moraes Goncalves David Silva Boechat Analista de Sistemas ATI/DESET/GPRO Coordenador de Serviços ATI/DESET/GPRO Gerente ATI/DESET/GPRO').
annex_document_status('contrato_ocs_257_2026',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_257_2026',4,'page_38',[38],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO IV - TERMO DE CONFIDENCIALIDADE PARA REPRESENTANTE LEGAL IBM BRASIL – INDÚSTRIA, MÁQUINAS E SERVIÇOS LTDA., por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 257/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 38').
annex_source_unit('doc_ocs_257_2026',4,'page_39',[39],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 257/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 257/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 257/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 257/2026, a observância do presente Termo, adotando todas 39').
annex_source_unit('doc_ocs_257_2026',4,'page_40',[40],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. 40').
annex_source_unit('doc_ocs_257_2026',4,'page_41',[41],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. Cláusula Oitava As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. Cláusula Nona O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 257/2026. De Acordo, RESPONSÁVEL 41').
annex_document_status('contrato_ocs_257_2026',5,'template_only').
annex_source_unit('doc_ocs_257_2026',5,'page_42',[42],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 ANEXO V - MINUTA DE TERMO DE CONFIDENCIALIDADE PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: Cláusula Primeira O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 257/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. Cláusula Segunda As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; 42').
annex_source_unit('doc_ocs_257_2026',5,'page_43',[43],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Dados pessoais, especialmente de pessoa natural identificada ou identificável; VI. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 257/2026. Cláusula Terceira O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 257/2026, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. Cláusula Quarta O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 257/2026, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. Cláusula Quinta O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. 43').
annex_source_unit('doc_ocs_257_2026',5,'page_44',[44],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 Cláusula Sexta O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 257/2026, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. Cláusula Sétima O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. Cláusula Oitava As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 257/2026, e abrangem as informações presentes e futuras. 44').
annex_source_unit('doc_ocs_257_2026',5,'page_45',[45],'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC3 De Acordo, Rio de Janeiro, ___ de __________ de ___. Profissionais da Equipe: ______________________________ Nome: ____________________________________ Cargo/Função: ___________________ CPF: ________________ Telefone: ______________ E-mail: ________________________ Documento de Identidade (número, data, emissor): ________________________________ 45').
document_unit_parent('c257_2026_norm_0001','c257_2026_main_00004').
contract_provenance('c257_2026_norm_0001','doc_ocs_257_2026',paragraphs([4])).
contract_provenance_page('c257_2026_norm_0001','doc_ocs_257_2026',pages([1])).
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação de serviços de subscrição da solução IBM EntireX for z/OS, conforme especificações constantes do Termo de Referência e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c257_2026_norm_0001','contrato_ocs_257_2026').
contract_legal_relation('c257_2026_norm_0001','duty_to_act','c257_2026_provider','perform_contracted_service','none','general').
contract_action_target('c257_2026_norm_0001','perform_contracted_service','ibm_entirex_subscription').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
instance_of('c257_2026_lm_0001','duty_to_act').
instance_of('c257_2026_lm_0001','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0001','c257_2026_norm_0001').
legal_moment_bearer('c257_2026_lm_0001','c257_2026_provider').
legal_moment_action('c257_2026_lm_0001','perform_contracted_service').
legal_moment_condition('c257_2026_lm_0001','none').
legal_moment_part_of_agreement('c257_2026_lm_0001','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0001','duty_to_act','c257_2026_provider','perform_contracted_service').
document_unit_parent('c257_2026_norm_0002','c257_2026_main_00137').
contract_provenance('c257_2026_norm_0002','doc_ocs_257_2026',paragraphs([137])).
contract_provenance_page('c257_2026_norm_0002','doc_ocs_257_2026',pages([16])).
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0002','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','II. designar, como Gestor do Contrato, Alexandre Britto Goulart, que atualmente exerce a função de Coordenador de Serviços da ATI/DESET/GPRO, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c257_2026_norm_0002','contrato_ocs_257_2026').
contract_legal_relation('c257_2026_norm_0002','right_to_action','c257_2026_customer','audit_contract_execution','none','general').
contract_action_target('c257_2026_norm_0002','audit_contract_execution','contract_execution').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
instance_of('c257_2026_lm_0002','right_to_action').
instance_of('c257_2026_lm_0002','sc_entitlement').
legal_moment_source('c257_2026_lm_0002','c257_2026_norm_0002').
legal_moment_bearer('c257_2026_lm_0002','c257_2026_customer').
legal_moment_action('c257_2026_lm_0002','audit_contract_execution').
legal_moment_condition('c257_2026_lm_0002','none').
legal_moment_part_of_agreement('c257_2026_lm_0002','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0002','right_to_action','c257_2026_customer','audit_contract_execution').
document_unit_parent('c257_2026_norm_0003','c257_2026_main_00111').
contract_provenance('c257_2026_norm_0003','doc_ocs_257_2026',paragraphs([111])).
contract_provenance_page('c257_2026_norm_0003','doc_ocs_257_2026',pages([13])).
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0003','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c257_2026_norm_0003','contrato_ocs_257_2026').
contract_legal_relation('c257_2026_norm_0003','duty_to_act','c257_2026_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c257_2026_norm_0003','comply_with_signed_confidentiality_term','representative_confidentiality_term').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
instance_of('c257_2026_lm_0003','duty_to_act').
instance_of('c257_2026_lm_0003','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0003','c257_2026_norm_0003').
legal_moment_bearer('c257_2026_lm_0003','c257_2026_provider').
legal_moment_action('c257_2026_lm_0003','comply_with_signed_confidentiality_term').
legal_moment_condition('c257_2026_lm_0003','none').
legal_moment_part_of_agreement('c257_2026_lm_0003','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0003','duty_to_act','c257_2026_provider','comply_with_signed_confidentiality_term').
document_unit_parent('c257_2026_norm_0004','c257_2026_main_00090').
contract_provenance('c257_2026_norm_0004','doc_ocs_257_2026',paragraphs([90])).
contract_provenance_page('c257_2026_norm_0004','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0004','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c257_2026_norm_0004','contrato_ocs_257_2026').
contract_legal_relation('c257_2026_norm_0004','duty_to_act','c257_2026_provider','return_customer_resources','at_contract_end_if_provided','general').
contract_action_target('c257_2026_norm_0004','return_customer_resources','customer_resources').
action_type('return_customer_resources').
action_label('return_customer_resources','return customer resources').
instance_of('c257_2026_lm_0004','duty_to_act').
instance_of('c257_2026_lm_0004','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0004','c257_2026_norm_0004').
legal_moment_bearer('c257_2026_lm_0004','c257_2026_provider').
legal_moment_action('c257_2026_lm_0004','return_customer_resources').
legal_moment_condition('c257_2026_lm_0004','at_contract_end_if_provided').
legal_moment_part_of_agreement('c257_2026_lm_0004','contrato_ocs_257_2026').
document_unit_parent('c257_2026_norm_0005','c257_2026_main_00090').
contract_provenance('c257_2026_norm_0005','doc_ocs_257_2026',paragraphs([90])).
contract_provenance_page('c257_2026_norm_0005','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0005','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c257_2026_norm_0005','contrato_ocs_257_2026').
contract_legal_relation('c257_2026_norm_0005','duty_to_act','c257_2026_provider','revoke_professional_access_profiles','at_contract_end_if_existing','general').
contract_action_target('c257_2026_norm_0005','revoke_professional_access_profiles','provider_staff_access_profiles').
action_type('revoke_professional_access_profiles').
action_label('revoke_professional_access_profiles','revoke professional access profiles').
instance_of('c257_2026_lm_0005','duty_to_act').
instance_of('c257_2026_lm_0005','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0005','c257_2026_norm_0005').
legal_moment_bearer('c257_2026_lm_0005','c257_2026_provider').
legal_moment_action('c257_2026_lm_0005','revoke_professional_access_profiles').
legal_moment_condition('c257_2026_lm_0005','at_contract_end_if_existing').
legal_moment_part_of_agreement('c257_2026_lm_0005','contrato_ocs_257_2026').
document_unit_parent('c257_2026_norm_0006','c257_2026_main_00090').
contract_provenance('c257_2026_norm_0006','doc_ocs_257_2026',paragraphs([90])).
contract_provenance_page('c257_2026_norm_0006','doc_ocs_257_2026',pages([10])).
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0006','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','XV. devolver recursos disponibilizados pelo BNDES, revogar perfis de acesso de seus profissionais, eliminar suas caixas postais e adotar demais providências aplicáveis ao término da vigência deste Contrato;').
clause_of('c257_2026_norm_0006','contrato_ocs_257_2026').
contract_legal_relation('c257_2026_norm_0006','duty_to_act','c257_2026_provider','delete_professional_mailboxes','at_contract_end_if_existing','general').
contract_action_target('c257_2026_norm_0006','delete_professional_mailboxes','provider_staff_mailboxes').
action_type('delete_professional_mailboxes').
action_label('delete_professional_mailboxes','delete professional mailboxes').
instance_of('c257_2026_lm_0006','duty_to_act').
instance_of('c257_2026_lm_0006','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0006','c257_2026_norm_0006').
legal_moment_bearer('c257_2026_lm_0006','c257_2026_provider').
legal_moment_action('c257_2026_lm_0006','delete_professional_mailboxes').
legal_moment_condition('c257_2026_lm_0006','at_contract_end_if_existing').
legal_moment_part_of_agreement('c257_2026_lm_0006','contrato_ocs_257_2026').
annex_source_unit('doc_ocs_257_2026',4,'clausula_primeira',[38],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 257/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_257_2026',4,'clausula_primeira','c257_2026_provider','acknowledges_contact_with_bndes_system_private_information').
annex_provenance('c257_2026_norm_0007','doc_ocs_257_2026',4,'clausula_primeira',[38]).
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0007','Anexo IV – Cláusula Primeira','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 257/2026, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c257_2026_norm_0007','contrato_ocs_257_2026').
annex_legal_relation('c257_2026_norm_0007','duty_to_act','c257_2026_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c257_2026_norm_0007','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
instance_of('c257_2026_lm_0007','duty_to_act').
instance_of('c257_2026_lm_0007','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0007','c257_2026_norm_0007').
legal_moment_bearer('c257_2026_lm_0007','c257_2026_provider').
legal_moment_action('c257_2026_lm_0007','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c257_2026_lm_0007','none').
legal_moment_part_of_agreement('c257_2026_lm_0007','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0007','duty_to_act','c257_2026_provider','maintain_confidentiality_of_private_bndes_system_information').
document_unit_parent('c257_2026_norm_0008','c257_2026_et_00004').
et_provenance('c257_2026_norm_0008','et_ocs_257_2026',paragraphs([4])).
et_provenance_page('c257_2026_norm_0008','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_norm_0008','general').
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0008','ET 1.2','1.2. Além do direito de uso da solução, a subscrição contempla o serviço de suporte técnico e atualização para a solução EntireX for z/OS.').
clause_of('c257_2026_norm_0008','contrato_ocs_257_2026').
et_legal_relation('c257_2026_norm_0008','duty_to_act','c257_2026_provider','provide_software_updates_and_support','none','general').
et_action_target('c257_2026_norm_0008','provide_software_updates_and_support','customer_software_platform').
action_type('provide_software_updates_and_support').
action_label('provide_software_updates_and_support','provide software updates and support').
instance_of('c257_2026_lm_0008','duty_to_act').
instance_of('c257_2026_lm_0008','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0008','c257_2026_norm_0008').
legal_moment_bearer('c257_2026_lm_0008','c257_2026_provider').
legal_moment_action('c257_2026_lm_0008','provide_software_updates_and_support').
legal_moment_condition('c257_2026_lm_0008','none').
legal_moment_part_of_agreement('c257_2026_lm_0008','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0008','duty_to_act','c257_2026_provider','provide_software_updates_and_support').
document_unit_parent('c257_2026_norm_0009','c257_2026_et_00004').
et_provenance('c257_2026_norm_0009','et_ocs_257_2026',paragraphs([4])).
et_provenance_page('c257_2026_norm_0009','et_ocs_257_2026',pages([23])).
et_clause_scope('c257_2026_norm_0009','general').
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0009','ET 1.2','1.2. Além do direito de uso da solução, a subscrição contempla o serviço de suporte técnico e atualização para a solução EntireX for z/OS.').
clause_of('c257_2026_norm_0009','contrato_ocs_257_2026').
et_legal_relation('c257_2026_norm_0009','duty_to_act','c257_2026_provider','provide_technical_support','none','general').
et_action_target('c257_2026_norm_0009','provide_technical_support','customer_systems').
action_type('provide_technical_support').
action_label('provide_technical_support','provide technical support').
instance_of('c257_2026_lm_0009','duty_to_act').
instance_of('c257_2026_lm_0009','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0009','c257_2026_norm_0009').
legal_moment_bearer('c257_2026_lm_0009','c257_2026_provider').
legal_moment_action('c257_2026_lm_0009','provide_technical_support').
legal_moment_condition('c257_2026_lm_0009','none').
legal_moment_part_of_agreement('c257_2026_lm_0009','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0009','duty_to_act','c257_2026_provider','provide_technical_support').
document_unit_parent('c257_2026_norm_0010','c257_2026_et_00014').
et_provenance('c257_2026_norm_0010','et_ocs_257_2026',paragraphs([14])).
et_provenance_page('c257_2026_norm_0010','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_norm_0010','general').
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0010','ET 2.3','2.3. O licenciamento do produto no data center alternativo deve permitir a replicação síncrona dos dados do ambiente de produção para uso em caso de indisponibilidade do data center principal (modelo Hot Standby).').
clause_of('c257_2026_norm_0010','contrato_ocs_257_2026').
et_legal_relation('c257_2026_norm_0010','duty_to_act','c257_2026_provider','allow_synchronous_data_replication','none','general').
et_action_target('c257_2026_norm_0010','allow_synchronous_data_replication','customer_production_data').
action_type('allow_synchronous_data_replication').
action_label('allow_synchronous_data_replication','allow synchronous data replication').
instance_of('c257_2026_lm_0010','duty_to_act').
instance_of('c257_2026_lm_0010','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0010','c257_2026_norm_0010').
legal_moment_bearer('c257_2026_lm_0010','c257_2026_provider').
legal_moment_action('c257_2026_lm_0010','allow_synchronous_data_replication').
legal_moment_condition('c257_2026_lm_0010','none').
legal_moment_part_of_agreement('c257_2026_lm_0010','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0010','duty_to_act','c257_2026_provider','allow_synchronous_data_replication').
document_unit_parent('c257_2026_norm_0011','c257_2026_et_00015').
et_provenance('c257_2026_norm_0011','et_ocs_257_2026',paragraphs([15])).
et_provenance_page('c257_2026_norm_0011','et_ocs_257_2026',pages([24])).
et_clause_scope('c257_2026_norm_0011','general').
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0011','ET 2.4','2.4. O contrato permite que o BNDES realize tantos testes de recuperação de desastres quanto necessários, sem que haja qualquer limitação quanto à duração de cada teste.').
clause_of('c257_2026_norm_0011','contrato_ocs_257_2026').
et_legal_relation('c257_2026_norm_0011','permission_to_act','c257_2026_customer','perform_disaster_recovery_tests','none','general').
et_action_target('c257_2026_norm_0011','perform_disaster_recovery_tests','customer_mainframe').
action_type('perform_disaster_recovery_tests').
action_label('perform_disaster_recovery_tests','perform disaster recovery tests').
instance_of('c257_2026_lm_0011','permission_to_act').
instance_of('c257_2026_lm_0011','sc_entitlement').
legal_moment_source('c257_2026_lm_0011','c257_2026_norm_0011').
legal_moment_bearer('c257_2026_lm_0011','c257_2026_customer').
legal_moment_action('c257_2026_lm_0011','perform_disaster_recovery_tests').
legal_moment_condition('c257_2026_lm_0011','none').
legal_moment_part_of_agreement('c257_2026_lm_0011','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0011','permission_to_act','c257_2026_customer','perform_disaster_recovery_tests').
document_unit_parent('c257_2026_norm_0012','c257_2026_et_00024').
et_provenance('c257_2026_norm_0012','et_ocs_257_2026',paragraphs([24])).
et_provenance_page('c257_2026_norm_0012','et_ocs_257_2026',pages([25])).
et_clause_scope('c257_2026_norm_0012','general').
contract_clause('contrato_ocs_257_2026','c257_2026_norm_0012','ET 4.1','4.1. A CONTRATADA deverá observar os níveis de serviços apresentados no quadro a seguir: Tempo de início do Severidade Descrição Atendimento Crítica (1) Falhas críticas (ou risco iminente) que comprometa o funcionamento de Disponibilidade: 24x7 software ou componente crítico, incorrendo em: Início de atendimento: em • Indisponibilidade (total ou até 2 (duas) horas parcial) do ambiente CORRIDAS. • Desempenho do ambiente comprometido Alta (2) Problemas graves que prejudiquem o Disponibilidade: dias úteis funcionamento de software ou (horário comercial das 9h componente, incorrendo em: às 18h) • Software ou componente indisponível ou com Início de atendimento: em funcionamento comprometido. até 2 (duas) horas úteis. • Impacto moderado no ambiente. Média (3) Problemas que criam algumas Disponibilidade: dias úteis restrições à operação do sistema. (horário comercial das 9h às 18h) Início de atendimento: em até 2 (duas) horas úteis. Baixa (4) • Problemas com pouco ou Disponibilidade: dias úteis nenhum impacto (horário comercial das 9h • Serviços de configuração, às 18h) resolução de dúvidas e informações adicionais. Início de atendimento: em até 2 (duas) horas úteis.').
clause_of('c257_2026_norm_0012','contrato_ocs_257_2026').
et_legal_relation('c257_2026_norm_0012','duty_to_act','c257_2026_provider','meet_contract_service_levels','none','general').
et_action_target('c257_2026_norm_0012','meet_contract_service_levels','contracted_technical_support').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
instance_of('c257_2026_lm_0012','duty_to_act').
instance_of('c257_2026_lm_0012','hsp_burden_or_lack').
legal_moment_source('c257_2026_lm_0012','c257_2026_norm_0012').
legal_moment_bearer('c257_2026_lm_0012','c257_2026_provider').
legal_moment_action('c257_2026_lm_0012','meet_contract_service_levels').
legal_moment_condition('c257_2026_lm_0012','none').
legal_moment_part_of_agreement('c257_2026_lm_0012','contrato_ocs_257_2026').
legal_relation_instance('c257_2026_norm_0012','duty_to_act','c257_2026_provider','meet_contract_service_levels').
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_001','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa da Contratada.','Período sem cobertura dos serviços de suporte e orientação técnica e aplicação de penalidades.','Diligência da Contratada na execução contratual.','Contratada').
contract_risk_allocation_source('risk_257_2026_001','doc_ocs_257_2026',36,104).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_002','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato próprios do risco ordinário da atividade empresarial ou da execução.','Período sem cobertura dos serviços de suporte e orientação técnica.','Planejamento empresarial.','Contratada').
contract_risk_allocation_source('risk_257_2026_002','doc_ocs_257_2026',36,111).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_003','Risco Atinente ao Tempo da Execução','Atraso na execução do objeto contratual por culpa do BNDES','Período sem cobertura dos serviços de suporte e orientação técnica.','Cumprimento pelo BNDES das atividades necessárias a regular execução contratual.','BNDES').
contract_risk_allocation_source('risk_257_2026_003','doc_ocs_257_2026',36,119).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_004','Risco Atinente ao Tempo da Execução','Fatos retardadores ou impeditivos da execução do Contrato que não estejam na sua álea ordinária, tais como fatos do príncipe, caso fortuito ou de força maior, bem como o retardamento determinado pelo BNDES, que comprovadamente repercuta no preço contratado, observada a disciplina contratual.','Aumento do custo do produto e/ou do serviço.','Revisão de preço.','BNDES').
contract_risk_allocation_source('risk_257_2026_004','doc_ocs_257_2026',36,121).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_005','Risco da Atividade Empresarial','Alteração de enquadramento tributário, em razão do resultado ou de mudança da atividade empresarial, bem como por erro da Contratada na avaliação da hipótese de incidência tributária.','Aumento ou diminuição do lucro da Contratada.','Planejamento tributário.','Contratada').
contract_risk_allocation_source('risk_257_2026_005','doc_ocs_257_2026',37,101).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_006','Risco da Atividade Empresarial','Variação cambial','Aumento do custo do produto e/ou do serviço.','Instrumentos financeiros de proteção cambial (hedge).','Contratada').
contract_risk_allocation_source('risk_257_2026_006','doc_ocs_257_2026',37,104).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_007','Risco da Atividade Empresarial','Variação da inflação.','Aumento ou diminuição do custo do produto e/ou do serviço.','Previsão de reajuste anual.','BNDES, até o índice de reajuste; Contratada, se acima do índice de reajuste.').
contract_risk_allocation_source('risk_257_2026_007','doc_ocs_257_2026',37,107).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_008','Risco Técnico e/ou Operacional','Impossibilidade instalação de atualização e/ou correção fornecida nos termos dos serviços de suporte, em decorrência de customização realizada pelo BNDES e/ou terceiro a seu serviço','Problemas na operação do software','Mapeamento de customizações e planejamento na implementação de melhorias do software','BNDES').
contract_risk_allocation_source('risk_257_2026_008','doc_ocs_257_2026',37,108).
contract_risk_allocation('contrato_ocs_257_2026','risk_257_2026_009','Risco Tributário e Fiscal (não tributário)','Responsabilização do BNDES por recolhimento indevido em valor menor ou maior que o necessário, ou ainda de ausência de recolhimento, quando devido, sem que haja culpa do BNDES.','Débito ou crédito tributário ou fiscal (não tributário).','Ressarcimento, pela Contratada, ou retenção de pagamento e compensação com valores a esta devidos, da quantia despendida pelo BNDES.','Contratada').
contract_risk_allocation_source('risk_257_2026_009','doc_ocs_257_2026',37,114).
