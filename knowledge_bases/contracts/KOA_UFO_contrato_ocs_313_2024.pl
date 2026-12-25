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
onboarding_source('doc_ocs_313_2024','Contrato_OCS_313_2024.pdf','07846abbd4431203f4bc0f1188b5f1c7a3743f24ca911dabde74c988970e2f40',61).
fkm_document_for_contract('doc_ocs_313_2024','contrato_ocs_313_2024').
source_page('doc_ocs_313_2024',1,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ CONTRATO OCS Nº 313/2024 CONTRATO SAP Nº 4400006085 CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E NCT INFORMÁTICA LTDA., NA FORMA ABAIXO: O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e NCT INFORMÁTICA LTDA, com sede em SBS – Quadra 2, Lote 3, bloco Q, 8º andar, sala 801 – Centro Empresarial João Carlos Saad, Brasília – DF, CEP 70070-120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.017.428/0001-35, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2024 - BNDES, autorizado em 09/08/2024, por intermédio da IP ATI/DESET nº 11/2024, de 07/08/2024, conforme previsão orçamentária sob rubricas n° 1800100011, 3101700021 e 3101700040, centro de custo nº BN30005000 – ATI/DESET e BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes: CLÁUSULA PRIMEIRA – OBJETO O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico especializado na solução de firewall do fabricante Fortinet em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de 1').
source_page('doc_ocs_313_2024',2,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ segurança do BNDES e serviço de mentoria sob demanda, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA SEGUNDA – VIGÊNCIA O presente Contrato terá duração de 60 (sessenta) meses, a contar de 28/09/2024 ou da data de sua assinatura, o que ocorrer por último. CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato. CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato. Parágrafo Único O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis. CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato. 2').
source_page('doc_ocs_313_2024',3,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ CLÁUSULA SEXTA – PREÇO O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de R$ 2.298.000,00(dois milhões duzentos e noventa e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento. Parágrafo Primeiro No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato. Parágrafo Segundo Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis. Parágrafo Terceiro Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO. Parágrafo Quarto O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato. CLÁUSULA SÉTIMA – PAGAMENTO O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento. 3').
source_page('doc_ocs_313_2024',4,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ Parágrafo Primeiro O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem. Parágrafo Segundo A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso. Parágrafo Terceiro Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento. Parágrafo Quarto O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior. Parágrafo Quinto Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal 4').
source_page('doc_ocs_313_2024',5,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento. Parágrafo Sexto O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações: I. número da Ordem de Compra/Serviço – OCS; II. número SAP do Contrato; III. número do pedido SAP, a ser informado pelo Gestor do Contrato; IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato; V. descrição detalhada do objeto executado e dos respectivos valores; VI. período de referência da execução do objeto; VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso; VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal; IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores; X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES; XI. CNPJ do tomador do serviço: 33.657.248/0001-89; XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso; XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF; XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF. Parágrafo Sétimo Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício 5').
source_page('doc_ocs_313_2024',6,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios. Parágrafo Oitavo Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável. Parágrafo Nono O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento. Parágrafo Décimo Ao documento fiscal ou equivalente legal deverão ser anexados: I. certidões de regularidade fiscal exigidas na fase de habilitação; II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso; III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado; Parágrafo Décimo Primeiro Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES. 6').
source_page('doc_ocs_313_2024',7,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ Parágrafo Décimo Segundo Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO. Parágrafo Décimo Terceiro Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação. Parágrafo Décimo Quarto Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade. CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços. Parágrafo Primeiro O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 04/09/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento. Parágrafo Segundo A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea 7').
source_page('doc_ocs_313_2024',8,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte: I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador; II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado. Parágrafo Terceiro Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES. Parágrafo Quarto O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que: I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços; II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços; III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do 8').
source_page('doc_ocs_313_2024',9,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão. CLÁUSULA NONA – MATRIZ DE RISCOS O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato. Parágrafo Primeiro O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato. Parágrafo Segundo É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO. CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 114.900,00 (cento e quatorze mil e novecentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais. I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação; II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP; a) O Instrumento de Apólice de Seguro deve prever expressamente: 9').
source_page('doc_ocs_313_2024',10,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes. III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN. a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes. Parágrafo Primeiro O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES. Parágrafo Segundo Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, 10').
source_page('doc_ocs_313_2024',11,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES. Parágrafo Quarto Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES. Parágrafo Quinto A garantia contratual deverá cobrir: I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento; II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral; III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes; IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato; V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO; VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva. Parágrafo Sexto Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual. Parágrafo Sétimo Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à 11').
source_page('doc_ocs_313_2024',12,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber. CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO: I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES; II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação; III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução; IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato; V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade; VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável; VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante: a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006; VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato; IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato; 12').
source_page('doc_ocs_313_2024',13,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento; XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato. XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada; a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal. XIII. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica). XIV. Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica). XV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica). XVI. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; XVII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; XVIII. Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; 13').
source_page('doc_ocs_313_2024',14,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ XIX. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; XX. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; XXI. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; XXII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica); XXIII. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. XXIV. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental. Parágrafo Primeiro Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a: I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo; II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato; 14').
source_page('doc_ocs_313_2024',15,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau; IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes; V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição; VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato. Parágrafo Segundo O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção. Parágrafo Terceiro Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé. Parágrafo Quarto O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser 15').
source_page('doc_ocs_313_2024',16,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato. Parágrafo Quinto Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307). CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços: I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações; II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito; III. sempre que tiver acesso às informações mencionadas no inciso anterior: a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato; b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação; IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato; 16').
source_page('doc_ocs_313_2024',17,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato. CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que: I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular; II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida; III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais; IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO; 17').
source_page('doc_ocs_313_2024',18,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto; VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos; VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação. VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados. IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais; X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais. XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas. 18').
source_page('doc_ocs_313_2024',19,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais. XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada. XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal. Parágrafo Primeiro As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados. Parágrafo Segundo Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato. 19').
source_page('doc_ocs_313_2024',20,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ Parágrafo Terceiro Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato. Parágrafo Quarto A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal. Parágrafo Quinto Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação). Parágrafo Sexto As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima. CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES: I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato; 20').
source_page('doc_ocs_313_2024',21,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ II. designar, como Gestor do Contrato, David da Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas; III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função; IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO; V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto; VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato; VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES; VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e IX. comunicar ao CONTRATADO, por escrito: a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato; b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e c) a aplicação de eventual penalidade, nos termos deste Contrato. CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente. 21').
source_page('doc_ocs_313_2024',22,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ Parágrafo Primeiro Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso. Parágrafo Segundo A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação. CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo. Parágrafo Primeiro É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos: I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e II. manutenção de todas as condições contratuais e requisitos de habilitação originais. Parágrafo Segundo Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes. Parágrafo Terceiro É vedada a subcontratação para a execução do objeto deste Contrato. 22').
source_page('doc_ocs_313_2024',23,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ CLÁUSULA DÉCIMA OITAVA – PENALIDADES Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades: I. advertência; II. multa, de acordo com o Anexo I (Termo de Referência); e III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração. Parágrafo Primeiro As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Segundo Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES. Parágrafo Terceiro A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato. Parágrafo Quarto A multa poderá ser aplicada juntamente com as demais penalidades. Parágrafo Quinto A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos. Parágrafo Sexto No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013. 23').
source_page('doc_ocs_313_2024',24,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ Parágrafo Sétimo A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência). Parágrafo Oitavo A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que: I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos; II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação; III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados. CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que: I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato). Parágrafo Primeiro Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar. Parágrafo Segundo A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente. 24').
source_page('doc_ocs_313_2024',25,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ Parágrafo Terceiro As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar. CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda: I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão; II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos; III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais; IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo; V. quando for decretada a falência do CONTRATADO; VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação; VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação; VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal; IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES; X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual; XI. em razão da dissolução do CONTRATADO; 25').
source_page('doc_ocs_313_2024',26,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato. Parágrafo Primeiro Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias. Parágrafo Segundo Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial. CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto. Parágrafo Primeiro Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 018/2024 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais Parágrafo Segundo A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo. CLÁUSULA VIGÉSIMA SEGUNDA – FORO É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja. 26').
source_page('doc_ocs_313_2024',27,'Classificação: Documento Ostensivo (Lei nº 13.303/2016) Unidade Gestora: AJI/JULIC/GLIC_ As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento. As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ NCT INFORMÁTICA LTDA 27').
source_page('doc_ocs_313_2024',28,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO Contratação de serviços de suporte técnico especializado na solução de firewall da marca “Fortinet” em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda. 2. UNIDADES FUNCIONAIS DO BNDES Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 – Centro CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo) TIVIT Estrada dos Bandeirantes 10.916 – Vargem Pequena CEP: 22783-111 – Rio de Janeiro - RJ C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510 – Vila Nova Conceição CEP: 04543-906 – São Paulo - SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C CEP: 70308-200 – Brasília - DF E. Recife DENOR – Departamento Regional Nordeste Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar Rua Padre Carapuceiro 858 – Boa Viagem CEP: 51020-280 – Recife - PE 28').
source_page('doc_ocs_313_2024',29,'[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restrico: Ale a data do pubicagdo do Edita BYBNDES etic co sceso:tnron do Ssura NOES Unidade gestora: ATUDESET 2.2. Durante a vigéncia do CONTRATO o BNDES podera mover seus virtual appliances entre as suas unidades sem prejuizo ao servigo de suporte técnico prestado pela CONTRATADA. 2.3. Em relagao as localidades listadas no item 2.1, podera haver alteragao de enderego dentro do mesmo municipio na vigéncia do CONTRATO, devendo ser mantidas as obrigagdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES. 2.4. O BNDES tera o direito de uso perpétuo de todos os softwares integrantes da solugao ofertada com todas as funcionalidades e versées disponiveis quando do término do CONTRATO, mesmo aquelas as quais tenha direito de instalagaéo, mas que ainda nao estejam efetivamente instaladas na infraestrutura do BNDES quando do encerramento do CONTRATO. Seus virtual appliances poderao ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus enderegos. 3. ATIVOS OBJETO DOS SERVICOS DE SUPORTE, ATUALIZACAO E CORRECAO 3.1. Atualmente, o BNDES possui os seguintes virtual appliances da Fortinet e respectivos licenciamentos, que deverao ser cobertos pelos servigos de suporte técnico previstos nestas especificagées técnicas: Serial na sku [FortiAnalyzer (FAZI) [FortiAnalyzer VM license for 3 G8/Day and 1,5 TB storage capacity, FAZ-vio000026356_|FLVMS0022237 | FAZ-VIVLBASE_|FortiAnalyzer VM base license for 1 GB/Day and 500 GB storage capacity AZ-vivo000026356 _|FLVMS0022240 | FAZ-VW-GB1__[FortiAnalyzer VM upgrade license for 1 GB/Day and 500 GB storage capacity az-viwooooa26356_|Fuvisoo42se2__[FAZ-VW.G81 _[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity [FortiAnalyzer (FAZ2) [FortiAnalyzer VM license for 3 GB/Day and 1,5 TB storage capacity, FAZ.VMo000026357 _|FLVMS0022238 | FAZ:VM-BASE__|FortiAnalyzer VM base license for 1 G8/Day and 500 GB storage capacity Az-viwooo0026357_|uvisooz2241 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity FAZ.Vio000026357 _|FLVMS0022242 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity [FortiGate Regionals [FortiGate VM license for NGFW, IPS and SDWAN. FevMo1TM20001957 |FGvVM4713490638 _[FG-VMO1__[FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM FevMorTM20001958 |FcvMa713490639_[FG-VM01__|FortiGate.VM forall supported platforms - 1x vCPU core unlimited RAM FevmorTM20001959 |FevMa713490640_[FG-VM01 | FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM [FortiGate HOM [FortiGate VM license for NGFW, IPS and SDWAN Fevm020000115804 |FGvMa713177372_[FG-VMO2 _[FortiGate-VM forall supported platforms - 2x vCPU core unlimited RAM FGvM020000115804_|FTMTRIALO1962011 | FTVLLIC-TRIAL [Trial SofkToken License FortiGate PRD [FortiGate VM license for NGFW, IPS and SDWAN FGVM160000117361_|FGVMA713177373 [FG-VMI6 __|FortiGate-VM forall supported platforms - 16 x vCPU core unlimited RAM FGVN160000117361_|FTMTRIALO1972009 [FTV-LIC-TRIAL [Trial SofkToken License [FGvM160000117370 |FcvMa713177374_|[FG-VMI6___|FortiGate.VM forall supported platforms - 16x vCPU core unlimited RAM FGVN160000117370_|FTMTRIALO1973209 [FTM-LIC-TRIAL [Trial SofkToken License [FortiManager [Fortivanager VM license for 1 GB/Day and 1006B storage capacity Fi. viT¥vi20003125 |FImvM4713480634 | FMG. VM-BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota FG. VMT¥i20003128 | FMVM4713490635_ | FMG. VM BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota. 3.2. Adicionalmente, aos virtual appliances fornecidos no item 6 também deverao estar contemplados pelo servigo de suporte, atualizagado e correcao previstos nestas especificagdes técnicas os produtos a seguir: 29').
source_page('doc_ocs_313_2024',30,'[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restilo: A clade puta do Eta BYBNDES resscso se scese:troreses 0 Stora BES Produto Unidade gestora: ATUDESET Quantidade SKU Descricio FortiAnalyzer VM license for 2768/day per node’ ForiAnalyzer Fortanalyzer FAZ-VM.G82S |FortiAnalyzer VM base license for 25 GB/Day FAZ-VW-GB1_[FortiAnalyzer VM base license for 1 GB/Day FortiGate VM license for NGFW, IPS and SDWAN FortiGate VMOL 6 FG-VMoIv _|FortiGate-VM for all supported platforms - 1x vCPU core unlimited RAM. FortiGate VMO8 2 FG.VMoaV [FortiGate VM for all supported platforms 8 x vCPU core unlimited RAM. 4. SERVICO DE SUPORTE TECNICO E ATUALIZACAO 4.1. Oservigo de suporte técnico devera iniciar-se a partir de 28/09/2024, ou da data de assinatura do CONTRATO, 0 que ocorrer por ultimo, devendo ser prestado por um periodo de 5 (cinco) anos. 4.2. O servigo de suporte técnico deve abranger todos os equipamentos referenciados nos itens 3.1 e 3.2 e de acordo com os seguintes Part Numbers e conforme as quantidades estabelecidas abaixo: Part Number Produto Servico cat FortiGate VM16 FortiGuard IPS Service FC-10-FVM16-108-02-DD Firmware & General Updates | FC-10-FVM16-248-02-DD i i FC-1 I-11 | FortiGate VMO8V FortiGuard IPS Service ‘C-10-F G8VM-108-02-DD Firmware & General Updates | FC-10-FG8VM-248-02-DD FortiGate VMO2 FortiGuard IPS Service FC-10-FVM02-108-02-DD Firmware & General Updates | FC-10-FVM02-248-02-DD FortiGate VMO01V FortiGuard IPS Service FC-10-FVM01-108-02-DD Firmware & General Updates | FC-10-FVM01-248-02-DD FortiGate VM01 FortiGuard IPS Service FC-10-FG1VM-108-02-DD Firmware & General Updates | FC-10-FG1VM-248-02-DD FortiAnalyzer Firmware & General Updates | FC4-10-LVOVM-248-02-DD FortiManager Firmware & General Updates | FC1-10-M3004-248-02-60 4.3. 4.4. O servigo de suporte técnico abrangera todos os softwares e componentes acessorios e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 7. 4.3.1. _Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto. A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. 30').
source_page('doc_ocs_313_2024',31,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer virtual appliance afetado retorne ao seu estado normal de operação. A CONTRATADA arcará com todas as despesas com seus técnicos. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução: Manutenção preventiva e corretiva dos virtual appliances da solução; Atendimento, nas dependências do BNDES, para a resolução de problemas de operação e configuração de funcionalidades dos virtual appliances; Fornecimento das licenças e execução da instalação ou atualização de todas as novas versões ou releases dos virtual appliances, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos virtual appliances, nas instalações do BNDES. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos virtual appliances; Resolução de problemas relativos ao desempenho dos virtual appliances; Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução. A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos virtual appliances, incluindo seus softwares e firmwares, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos virtual appliances e à geração de novas licenças, caso seja necessário gerá-las para a nova versão. A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o 31').
source_page('doc_ocs_313_2024',32,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções dos virtual appliances, durante o prazo de vigência do serviço de suporte técnico. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo: Número do chamado; Data e hora do chamado; Data e hora do início e do término do atendimento; Identificação do defeito; Identificação unívoca do virtual appliance (componente que apresentou problema); Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7. 5. SERVIÇO DE MENTORIA Com objetivo de garantir o correto e eficiente uso dos novos recursos e funcionalidades da solução, acrescentados a cada atualização de versão, como, por exemplo, na implantação da funcionalidade de SDWAN, constitui parte integrante do objeto destas especificações o serviço de mentoria. O objetivo do serviço de mentoria é manter atualizados os profissionais e colaboradores do BNDES, que atuam no suporte à solução, quanto aos procedimentos de instalação, atualização, configuração e operação das funcionalidades da solução Fortinet utilizada no BNDES, assim como quanto aos procedimentos de resolução de problemas. 32').
source_page('doc_ocs_313_2024',33,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Os treinamentos oficiais do fabricante deverão ser utilizados como referência para a preparação e execução do serviço de mentoria no BNDES. A mentoria deverá considerar a configuração de uso aplicada no BNDES e contemplar a aplicabilidade dos novos recursos, melhoria nas configurações e gaps de conhecimento apontados pela equipe do BNDES. Deverá ser realizada por profissionais devidamente capacitados, sendo que tal capacitação poderá ser comprovada por meio de declarações ou certificações emitidas pelos fabricantes ou por meio de experiência profissional, mediante apresentação de atestados ou referências de mentoria ministradas em outros clientes, que possam ser diligenciadas pelo BNDES. Tais comprovações deverão ser apresentadas quando demandado o serviço. A CONTRATADA, a partir do chamado para execução do serviço de mentoria para o BNDES, que deverá conter os tópicos a serem cobertos pelo respectivo serviço, deverá submeter à análise do BNDES, em até 15 (quinze) dias corridos: Uma proposta de material didático e ementa para a atividade de mentoria considerando o disposto no item 5.2 e subitens. Uma amostra do material didático em formato eletrônico, compatível com a ementa proposta, que será utilizada na mentoria. Proposta de carga horária para conteúdo teórico e hands on (atividade prática de configuração, por exemplo). A relação dos profissionais que irão participar da mentoria, doravante denominados consultores, bem como a documentação comprobatória de sua experiência e capacitação junto ao fabricante, se houverem, para ministrar treinamentos/mentoria. O BNDES, após avaliação da proposta enviada pela CONTRATADA, definirá a data para a execução da mentoria em até 15 (quinze) dias corridos. Caso seja necessária alguma adequação no material ou do profissional destacado para realizar a mentoria, a CONTRATADA terá 15 (quinze) dias corridos, após ser comunicada, para realizar os ajustes e apresentar uma proposta final. Após a conclusão do serviço de mentoria, será emitido o “Termo de Recebimento do Serviço de Mentoria”, em até 10 (dez) dias corridos para que seja faturado pela CONTRATADA. 33').
source_page('doc_ocs_313_2024',34,'5.9. 5.10. 5.11. 5.12. [Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Pr ‘da RestrigSo: Até a data de pubscagio do Ekta BNDES jews acoso: revs do Sterna BNDES, Unidade gestora: ATUDESET A CONTRATADA estara sujeita aos ajustes de pagamento previstos no subitem 7.3, no caso de atraso em relagao as datas estabelecidas para entrega das informagées do item 5.6, 5.7 e inicio do servigo de mentoria. Cada demanda do servigo de mentoria, pacote, tera carga horaria de 21 (vinte e uma) horas, sendo até 7 (sete) horas por dia, podendo ser utilizadas em dias alternados ou apenas, de forma parcial, em um periodo do dia (manha ou tarde), a critério do BNDES. O material didatico devera ser fornecido em formato eletrénico, pela CONTRATADA, nos idiomas portugués (Brasil) ou inglés (Estados Unidos). Todo o material de mentoria entregue, disponibilizado e utilizado pela CONTRATADA terao concedidos direito de uso e de reprodugao ao BNDES, de forma irrestrita, para sua aplicagao e uso em mentorias internas para funcionarios do BNDES. A CONTRATADA nao podera subcontratar o referido servigo de mentoria. 6. FORNECIMENTO DE LICENCAS 6.1. Deverao ser fornecidas as seguintes licencas adicionais para expansao da plataforma de firewalls do BNDES: Produto ‘Quantidade SKU Descrigio |FortiAnalyzer VM license for 27GB/day per node forianalyzer 2 FAZVM.GB25_|FortiAnalyzer VM base license for 25 G5/Day Forianalyzer a FAZVW.GB1_[FortiAnalyzer VM base lcense for 1 G8/Day [FortiGate VM license for NGFW, PS and SDWAN FortiGate VMOL 6 FG-VMOIV _|FortiGate-VM for all supported platforms - Lx vCPU core unlimited RAM 6.2. FortiGate VMO8 2 FG.VMOaV — [FortiGate-VM for alls a atforms 8 x vCPU core unlimited RAM A implantagao das novas licengas sera demandada pelo BNDES como um chamado(s) de prioridade baixa, dentro do escopo do servigo de suporte técnico. 7. NIVEIS DE SERVICO (NS) 7A. 7.2. Os Niveis de Servigo consistem em bases compreensiveis, tangiveis, objetivamente observaveis e comprovaveis de niveis esperados de qualidade da prestagao do servigo, parametros para os respectivos ajustes e adequagées de pagamento. Os Niveis de Servigo ora estabelecidos serao exigidos para o cumprimento dos prazos do servigo de mentoria e de suporte técnico. 34').
source_page('doc_ocs_313_2024',35,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Na hipótese do não atendimento dos prazos estabelecidos nestas Especificações Técnicas, referentes ao serviço de mentoria, item 5, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos respectivos serviços de mentoria: Período de Ajuste no pagamento do serviço de mentoria descumprimento De 1 (um) até 15 (quinze) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor do serviço por dia corrido de atraso. Superior a 15 (quinze) dias Redução de 15% (quinze por cento) do pagamento corridos de atraso referente ao valor do serviço referente aos 15 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Os ajustes de pagamento estabelecidos no subitem 7.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento dos Serviços. Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos VIRTUAL APPLIANCES que resultem em indisponibilidade ALTA ou degradação dos serviços no ambiente de produção. Chamados referentes a falhas nos VIRTUAL APPLIANCES que não resultem em MÉDIA indisponibilidade ou degradação dos serviços no ambiente de produção, mas que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, implantação de VIRTUAL APPLIANCES, ajustes e configurações dos VIRTUAL APPLIANCES não relacionados à indisponibilidade de BAIXA um dos VIRTUAL APPLIANCES ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes e homologação, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada. A cada uma das faixas de prioridade elencadas no item 7.6 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo de Atendimento/Resolução do Chamado ALTA Até 4 (quatro) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado 35').
source_page('doc_ocs_313_2024',36,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.6, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. Na hipótese do não atendimento dos prazos estabelecidos no subitem 7.7 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas nos subitens 7.9.1 a 7.9.3, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Período de Ajuste no pagamento do serviço de suporte técnico descumprimento por por chamado com nível de serviço não atendido chamado Redução de 7,5% (sete e meio por cento) do pagamento Até 4 (quatro) horas referente ao valor mensal do serviço por hora corrida de corridas de atraso atraso ou fração proporcional. ALTA Redução de 30% (trinta por cento) do pagamento Superior a 4 (quatro) horas referente ao valor mensal do serviço, devido às 4 corridas de atraso primeiras horas corridas de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 15% (quinze por cento) do pagamento Até 2 (dois) dias corridos referente ao valor mensal do serviço por dia corrido de de atraso atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 2 (dois) dias referente ao valor mensal do serviço, devido aos 2 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 3% (três por cento) do pagamento referente Até 10 (dez) dias corridos BAIXA ao valor mensal do serviço por dia corrido de atraso ou de atraso fração proporcional. 36').
source_page('doc_ocs_313_2024',37,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Redução de 30% (trinta por cento) do pagamento Superior a 10 (dez) dias referente ao valor mensal do serviço, devido aos 10 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 8. PRAZOS E CONDIÇÕES DE ENTREGA E RECEBIMENTO Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 20 (vinte) dias corridos, a ativação, pelo novo prazo de vigência, do serviço de suporte técnico junto ao fabricante dos virtual appliances listados no item 3, conforme os part numbers listados abaixo, em conjunto com o envio das novas licenças previstas no item 6. Também, a CONTRATADA deverá comprovar que continua credenciada pelo fabricante a prestar o serviço de suporte técnico e atualização, informar os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA, e o nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. 37').
source_page('doc_ocs_313_2024',38,'‘lassteag: Doaunerio Colds ~ein 8.300016 Prazo da Restilo: A clade puta do Eta BNDES jews acoso: revs do Sterna BNDES, Unidade gestora: ATUDESET Serial sku Tipo de Suporte Nivel de Suporte FortiAnalyzer (FAZ1) FortiCare Premium FAZ-VMO0000026356 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026356 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026356 __FC1-10-LVOVM-248-02-DD_ Telephone Support Premium FortiAnalyzer (FAZ2) FortiCare Premium FAZ-VM0000026357 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026357 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026357__FC1-10-LVOVM-248-02-DD_ Telephone Support Premium Serial sku Tipo de Suporte Nivel de Suporte FortiManager (FMG1) FortiCare Premium FMG-VMTM20003125 FC1-10-M3004-248-02-60 _ Firmware & General Updates Web/Online FMG-VMTM20003125 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003125_FC1-10-M3004-248-02-60 _ Telephone Support Premium FortiManager (FMG2) FortiCare Premium FMG-VMTM20003128 FC1-10-M3004-248-02-60 Firmware & General Updates Web/Online FMG-VMTM20003128 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003128_FC1-10-M3004-248-02-60__ Telephone Support Premium 38').
source_page('doc_ocs_313_2024',39,'[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restrigdo: Al a data de pubieagdo do Ea BNDES _fresticio de scesso:Enpreses do Sse BNDES, Unidade gestora: ATUDESET Serial sku Tipo de Suporte Nivel de Suporte FortiGate DESUL FortiCare Premium FGVMO1TM20001957 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVM01TM20001957 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO01TM20001957 FC-10-FVM01-248-02-60 _ Telephone Support Premium FGVM01TM20001957 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001957_ FC-10-FVM01-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DEREG Fortiare Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001958 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001958_FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DENOR FortiCare Premium FGVMO1TM20001959 FC-10-FVM01-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001959 FC-10-FVM01-248-02-60 _ Enhanced Support Premium FGVMO01TM20001959 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001959 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001959_FC-10-FVMO1-108-02-12 __ FortiGuard IPS Service Web/Online FortiGate HOM FortiCare Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Firmware & General Updates Web/Online FGVMO020000115804 FC-10-FVM02-248-02-60 _ Enhanced Support Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Telephone Support Premium FGVM020000115804__FC-10-FVM02-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD1 FortiCare Premium FGVM160000117361 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117361 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117361 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117361 FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FGVM160000117361__FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD2 FortiCare Premium FGVM160000117370 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117370 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117370 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117370 FC-10-FVM16-108-02-12 __ FortiGuard IPS Service Web/Online FGVM160000117370 _FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online 8.2. Os part number listados na tabela acima poderao ser ajustados de 8.3. maneira justificada no caso de modificagdes nos cédigos feitas por parte do préprio fabricante. Entregues os itens listados acima e os previstos no item 6, o Gestor do CONTRATO do BNDES verificaraé a sua conformidade com as especificagdes previstas no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessérios. 39').
source_page('doc_ocs_313_2024',40,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Verificado, pelo Gestor, o atendimento às condições supracitadas, será emitido o “Termo de Recebimento das Licenças” para autorizar o pagamento das novas licenças, nos termos do item 6 destas especificações técnicas, e autorizar o início dos pagamentos mensais do serviço de suporte, conforme previsto no item 4 destas especificações técnicas. 9. PROPOSTA DE PREÇOS O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico, compreendendo o fornecimento, a instalação e os demais serviços dos objetos da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, bem como o serviço de mentoria, de acordo com as exigências do edital e seus anexos. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha de preços constante no Edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante. As descrições constantes na planilha de preços anexa ao Edital estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, virtual appliances, softwares e serviços a serem fornecidos. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de mentoria e suporte técnico por 5 (cinco) anos, com atualização de software, conforme a Planilha de Formação de Preços contida no Edital. As LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços, fornecida junto ao Edital. Serão exigidos, para aceitação da proposta, os seguintes requisitos: Entrega da Planilha de Formação de Preços, conforme modelo fornecido junto ao Edital, devidamente preenchida; Declaração de que os serviços de suporte técnico serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todos os softwares fornecidos, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos produtos ofertados, conforme modelo fornecido junto ao edital. 40').
source_page('doc_ocs_313_2024',41,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Documento contendo, obrigatoriamente, a descrição detalhada do contrato de suporte ofertado e licenças fornecidas em atendimento ao objeto da licitação. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados. 10. ATESTADO DE CAPACIDADE TÉCNICA O Licitante que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido Licitante executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital. Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar: Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução de firewall Fortinet instalado em cluster e uma solução de logs FortiAnalyzer instalada em cluster por, pelo menos, 12 (doze) meses; Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço. Cada atestado deverá conter as seguintes informações mínimas: CNPJ, nome comercial, endereço e telefone da sociedade atestante; Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado; O período de execução do serviço; Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; Data da emissão do atestado; e Assinatura do representante da sociedade atestante. Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano. 41').
source_page('doc_ocs_313_2024',42,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas. 11. PAGAMENTOS O valor referente às novas licenças poderá ser faturado após emissão do “Termo de Recebimento das Licenças”, conforme previsto no item 8.4. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico mensal contratado: O Serviço de Suporte poderá ser faturado após cumprido o disposto no item 8. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.10 e 7.11, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. O Serviço de mentoria poderá ser faturado após a emissão do “Termo de Recebimento do Serviço de Mentoria”. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. 42').
source_page('doc_ocs_313_2024',43,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET 12. PENALIDADES Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades: Advertência; Multa de até 10% (dez por cento) do valor global do CONTRATO, conforme previsão constante nos subitens 7.3 e 7.10; Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO. 13. GARANTIA CONTRATUAL A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. 14. VIGÊNCIA CONTRATUAL Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será de 5 (cinco) anos contados a partir de 28/09/2024 ou da data de assinatura do CONTRATO, o que ocorrer por último. 43').
source_page('doc_ocs_313_2024',44,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET 15. REAJUSTE O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico e mentoria, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no CONTRATO. 16. OBRIGAÇÕES DA CONTRATADA Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 44').
source_page('doc_ocs_313_2024',45,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6); Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 17. VALOR ESTIMADO DA CONTRATAÇÃO O valor global máximo estimado para a contratação referente ao certame licitatório ora proposto é de R$ 2.323.619,54 (dois milhões, trezentos e vinte e três mil, seiscentos e dezenove reais e cinquenta e quatro centavos), conforme detalhado no Anexo III – Pesquisa de Preços, sendo: Até R$ 2.053.854,00 (dois milhões, cinquenta e três mil e oitocentos e cinquenta e quatro reais) referentes ao serviço de suporte técnico e atualização; Até R$ 257.825,54 (duzentos e cinquenta e sete mil, oitocentos e vinte e cinco reais e cinquenta e quatro centavos), referentes à aquisição de 8 (oito) licenças para novos firewalls e 2 (duas) licenças para expansão da capacidade de log; e Até R$ 11.940,00 (onze mil, novecentos e quarenta reais) referentes ao serviço de mentoria de atualização tecnológica, com pagamento sob demanda. 45').
source_page('doc_ocs_313_2024',46,'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET ANEXO II – PROPOSTA 46').
source_page('doc_ocs_313_2024',47,'a0 BANCO NACIONAL DE DESENVOLVIMENTO ECONEMICO E SOCIAL~ BNDES COMISSAO PERMANENTE DE LICITAGAO A/C SENHOR PREGOEIRO E EQUIPE DE APOIO AVENIDA REPUBLICA DO CHILE 100 — CENTRO CEP: 20031-917 RIO DE JANEIRO/RI ESTABELECIMENTOS VINCULADOS A EXECUCKO CONTRATUAL (MATRIZ/FILIAL}: REFERENCIA: PREGAO ELETRONICO N® 018/2024 DESCRIGAO DOOBIETOOFERTADO: —_Contrataco de servigos de suporte téenico esp. “Fortinet”, jé existente no BNDES, em conjunto com a aquisiglo de licencas adicionais para aprimoramento da infraestrutura atual de seguranca do BNDES e servico de mentoria sob demanda, na modalidade Pregio Eletrénico, por menor prego global, e modo de disputa aberto e fechado, conforme as especificagées deste Edltal e de seus Anexos. ROPOSTADE PRECOS Part Number Valor Valor tam Serv da Supors pars 6O meses 7 '' - wastees SKU % Unitario Total ‘A-Servigo de suporte técnico para os appliances FC-10-FVM16-108-02-DD 2 | RS217.542,00 | R$.435.084,00 1 | Forgatevmis HA, de acordocom o em 4 destas EspecificacSes Técnicas FC-10-FVM16-248-02-DD 2 RS 217.542,00 RS 435.084,00 B -Servico de suporte técnico para os appliances| _ FC-10-FGBVM-108-02-0D 2 | R$52.650,00 | R$ 105.300,00 2 |" FortestevMoev Ha, de acordo como tem 4 FC-10-FG8VM-248-02-DD 2 R$ 52.650,00 R$ 105.300,00 C- Servico de suporte técnico para os appliances FC-10-FVM02-108-02-DD 1 R$ 49.587,00 RS 49.587,00 2 | FontiatevMoa, de acordo como tam 4 destas fspecfcacbes Tcrcas FC-10-FVM02-248-02-DD a R$ 49.587,00 R$ 49.587,00 D-Servigo de suporte técnico para os appliances| _£C-10.FG1VM-108.02-DD 6 | RS7.381,00 R$ 44.286,00 4. | ForigatevMOnv Ha, de acord como em 4 stesas Enea Tesncas reaoreamassozo0 | 6 | _né7aei00 | _neaaze600 Servi de suporte técnico para os appliances | FC-10-FVMo1-108-02-00 3 | n$20.852,00 | s62.556,00 5 |" Fortdatevot HA, de acordo com oem estes species Tenis FC-10-FVM01-248-02-DD 3 R$ 20.852,00 R$ 62.556,00 F - Servigo de suporte técnico para os appliances 6 [Fortinaler HA de acordo com oem.das! sex soivovm24eaz.00 | 2 | né31995000 | Ré639:90000 G - Servico de suporte técnico para os appliances 7 |FortiManager HA, de acordo com o jtem 4destas|__ FC1-10-M3004-248-02-60 2 | R$10.164,00 R$ 20.328,00 ‘Ti Valor Global do Servigo de Suporte para 60 meses RS 2.053.854,00 SETOR BANCARIO SUL - QUADRA 2 - EDIFICIO JOAO CARLOS SAAD - 8° ANDAR - CEP 70.070-120 - ASA SUL- BRASILIA/DF www.net.com.br').
source_page('doc_ocs_313_2024',48,'H—Fornecimento de licencas para atualizago do {1xFAZ-VM-GB25 2 | R$31.600,00 RS 63.200,00 FortiAnalyzer HA de 3 GB/Dia para 30 GB/Dia ou 8 mats, de acordo com item 6 destas EspecificacBes 2xFAZ-VM-GB1. 2 | R$11.000,00 RS 22.000,00 |1—Fornecimento de licencas para cluster 9 | FortiGate-VM01-V HA, de acordo com item 6 FG-VMO1V 6 | R$8.200,00 RS .49.200,00 destas Especficagbes Técnicas J—Fornecimento de licencas para cluster 10 | FortiGate-VMO8-V HA, de acordo com item 6 FG-vMogv 2 | R$49.773,00 RS 99.546,00 destas EspecificacSes Técnicas ‘T2= Valor Global do Fornecimento de licencas RS 233,946,00 J—Servigo de mentoria com carga hordria de 21 11. | horas, sob demanda, conforme item 5 destas Net 2 | R§s.100,00 R$ 10.200,00 = ses 3 - Valor Global do Servigo de Mentoria/Treinamento RS 10.200,00 ‘TF~Valor Global da Proposta (Ti +12 +3) 2.298.000,00 Valor total da proposta: R$ 2.298.000,00 (Dois milhdes, duzentos e noventa e oito mil reais.) 1 CONDICGES DA PROPOSTA 1.1. Aempresa NCT INFORMATICA LTDA declara ter ciéncia e aceitar todas as exigénclas do Edital do Prego em referéncia, bem como todas as condides de execucSo do objeto, propondo sua execucdo pelo valor global de R$ 2.298.000,00 (Dois milhdes, duzentos e noventa e oito mil reais.), observados 0s valores unitérios cotados na planilha acima. 1.2. _Declara ainda, conforme disposto no Anexo | da Instruc3o Normativa SGD/ME n® 01/2019, baseada no Acdrdo n® 2.569/2018 do Plenério do TCU, a no ocorréncia de registro de oportunidade, em atenco 8 garantia dos principios da isonomia e da selego da proposta mais vantajosa 1.3. _Declara que no valor proposto inclul todas as despesas e custos, tals como: custos diretos e indiretos, tributos incidentes, insumos necessérlos 4 execugSo do contrato, materials, servigos, transporte, frete, lucro e outros necessérios ao cumprimento integral do objeto desta lcitago, sendo que valor informado jé inclul todos os custos Inerentes & prestagSo dos servigos listados. 1.4, Esta proposta é valida por 60 (sessenta) dias, a contar da data de sua apresentacio; 1.5. _Declaramos de que cumpriremos todos os prazos estabelecidos no Termo de Referéncia e seus Anexos e que cumpre todas as cexigéncias técnicas e legais descritas neste Termo; 1.6. Entrega e pagamento conforme item 8. “PRAZOS E CONDICGES DE ENTREGA E RECEBIMENTO” do Edital de Prego Eletrdnico N° 018/2024; 1.7. Nao se enquadra em nenhuma das restriges previstas no item 2.3 e subitens deste edital; 1.8. ANCT Informatica declara ter ciéncia e aceita todas as exig&ncias do Edital do Prego em referéncia, bem como todas as condigées de execucio do objeto; SETOR BANCARIO SUL - QUADRA 2 - EDIFICIO JOAO CARLOS SAAD - 8° ANDAR - CEP 70.070-120 - ASA SUL- BRASILIA/DF www.net.com.br').
source_page('doc_ocs_313_2024',49,'1.9. _Declaramos que atendemos a0s requisitos de habilitaco, e responderemos pela veracidade das informagGes prestadas, na forma da {ei (art. 63,1, da Lei n® 14.133/2021). 1.10. Declaramos para os devidos fins, que a lictante no se enquadra no disposto no art. 93 da Lei n® 8.213, de 24 de julho de 1991, sem direito do beneficio previsto no art. 60, § 12, da Lei n® 14.133/2021. 1.11. Declaramos que no estamos sob pena de interdico de direitos previstos na Lei .605, de 12.02.98 (Lei de Crimes Ambientais), € quea Fortinet esté de acordo com a E.U Directive on Restriction of Hazardous Substances (RoHS) e E.U. Waste Electrical and Electronic Equipment (WEEE), disponivel em https://www._fortinet.com/corporate/about-us/corporate-social-responsibility html. 1.12. Declaramos que a Fortinet trabalha com sistema de assist€ncia técnica autorizada e a garantla e o suporte para todos os equipamentos contemplam ° FORTICARE, detalhes disponivels em https://www.fortinet.com/content/dam/fortinet/assets/brochures/FortiCare-Services.pdf e https://www. fortinet.com/br/support.html em que se destacam as melhores priticas do fabricante; 1.12.1, Declaramos que somos revenda Fortinet, e que estamos habilitados a comercializar, instalar e prestar servicos de garantia a seus produtos conforme carta do fabricant 1.12.2. Declaramos que contamos com técnicos certificados na solugo e instrutores qualificados e que somos centro de treinamento autorizado pelo fabricante. 2. DADOS DA NOSSA EMPRESA SAO: 2.1, Raz Social da Empresa: NCT INFORMATICA LTDA; 22. CNP)/N®.:08.017.428/0001-35; 23. InserigSo Estadual/Distrital 07.398.916/001-52; 2.4. Inscrigo Municipal: No ze Aplica; 25. Endereco: SBS - Quadra 02, Lote 03, Bloco Q, 8° Andar, Sala 801 - Centro Empresarial Joo Carlos Saad, Brasilia/DF - CEP: 70070- 120. E-mail: comercial@net.com.br; contratos@net.com.br; 2.6. _Telefone: (61) 3201-0000, Celular: N/A; 27. Sanco QED: Acéncia QUIEB Conta Corrente (> 28. INscRAoNosiMPLes 2.9. Representante da Empresa para assinaro contrato (ED 2.10. Cargo: Diretora Executiva FC i. <7 211. ol 2.12. E-mail para envio de documentos e contrato: comercial@nct.com.br; contratos@net.com.br; Brasilia/DF, 04 de setembro de 2024. \\ssinado de forma fiital por CRYSTINE JRANHEZON )DRIGUES dos: 2024.09.08 5:37:04-0300 CRYSTINE JORANHEZON RODRIGUES Pr Diretora Comercl NCT INFORMATICA LTDA SETOR BANCARIO SUL - QUADRA 2 - EDIFICIO JOAO CARLOS SAAD - 8° ANDAR - CEP 70.070-120 - ASA SUL- BRASILIA/DF www.net.com.br').
source_page('doc_ocs_313_2024',50,'ANEXO III - MATRIZ DE RISCOS Categoria do ones ant Medidas Alocacao . Descri: n: ni ery . Risco escrigao omega Mitigadoras do Risco Atraso na troca Atraso na | de tia 7 . Diligéncia_na execuciio do | equipamentos ~ | Contratada na objeto. contratual | e degradacio ta Contratada =" | execugao por culpa da | na__prestacdo contratual Contratada. de servico de . tecnologia. Fatos retardadores " Atraso na troca ou impeditivos da de execugao do . Contratoproprios | CAMPAMENLOS |b aneiamento rato” prop e degradacao Jame Contratada do risco ordinario 20 | empresarial. a na prestacao da atividade ; de servico de empresarial ou da ‘ i tecnologia. execucao. Atraso na troca | Cumprimento Atraso na | de pelo BNDES. execuciio do | equipamentos | das atividades Risco objeto contratual | e degradacao | necessdrias a | BNDES Atinente Ao | por culpa do | na__prestacdo | regular Tempo da | BNDES de servico de | execugao Execugao tecnologia. contratual. Fatos retardadores ou impeditivos da execucaio do Contrato que nao estejam na sua dlea ordinaria, tais como fatos do principe, caso | Aumento do fortuito ou de | custo do | Revisao de fe . BNDES orca maior, bem | produto e/ou | preco. como o | do servico. retardamento determinado pelo BNDES, que comprovadamente repercuta no preco contratado, observada a 50').
source_page('doc_ocs_313_2024',51,'disciplina Risco. Atividade Empresarial da contratual. Alteracao de enquadramento tributario, em razao do resultado ou de mudanga da atividade Aumento ou diminuigao do Planejamento empresarial, bem | 1.4 da | tributario. Contratada como por erro da Cc d . Contratada na ontratada. avalia¢ao da hipotese de incidéncia tributaria. Aumento do Instrumentos Variagao da taxa | custo do financeiros ~ de cambio produto e/ou de wes? Contratada do servico. thea! 3). Elevagao dos custos operacionais para o desenvolvimento da atividade empresarial — em execugao do | custo do | Reajuste anual BNDES - produto e/ou | de prego. objeto em a ._ | do servico. particular, tais como aumento de preco de insumos, prestadores de servico e mao de obra. Elevagao dos custos operacionais definidos na linha | Aumento do | Planejamento | Contratada anterior, quando | custo do | empresarial. superior ao indice | produto e/ou de reajuste | do servico. previsto na Clausula de 51').
source_page('doc_ocs_313_2024',52,'Equilibrio Econémico- Financeiro do Contrato. Responsabilizacao do BNDES por verbas trabalhistas Geragao de custos trabalhistas e/ou previdenciarios Ressarcimento, pela Contratada, ou retencdo de Riscos e previdencidrias agamento e . P S| para o BNDES, | P28 . Trabalhista e | dos _ profissionais - compensagao, Contratada A Aaa além de Previdencidrio | da Contratada . com valores a eventuais . alocados na P esta devidos, ~ honorarios . execucao do a da quantia advocaticios, 4 objeto contratual. despendida multas e verbas =? | pelo BNDES. sucumbenciais. ae Ressarcimento, Responsabilizagao ela do BNDES por Pp . Contratada, recolhimento ~ ‘ ou retengao de indevido em valor ahi . i" Débito ou pagamento e Risco, menor ou maior adi ~ Tenis crédito compensagao Tributario que o necessario, a " x tributario com valores a Contratada e Fiscal (nao ou ainda de x i" ares n ou fiscal (nao esta devidos, tributario). auséncia de a tributario). da recolhimento, quando devido, sem que haja culpa do BNDES. quantia despendida pelo BNDES. 52').
source_page('doc_ocs_313_2024',53,'ANEXO IV – TERMO DE CONFIDENCIALIDADE NCT INFORMÁTICA LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 313/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 53').
source_page('doc_ocs_313_2024',54,'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 313/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 313/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 313/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 54').
source_page('doc_ocs_313_2024',55,'Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 313/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 55').
source_page('doc_ocs_313_2024',56,'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 313/2024. DE ACORDO, RESPONSÁVEL 56').
source_page('doc_ocs_313_2024',57,'ANEXO V TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS PARA PROFISSIONAIS (identificação – Nome e CPF) , doravante designado simplesmente RESPONSÁVEL, compromete-se, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 313/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso enquanto contratado por empresa que preste serviço às EMPRESAS DO SISTEMA BNDES; 57').
source_page('doc_ocs_313_2024',58,'II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 313/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham a ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 313/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 313/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade destas, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial e dados 58').
source_page('doc_ocs_313_2024',59,'pessoais a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. Parágrafo Único O RESPONSÁVEL adotará todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais a que tiver acesso em razão do Contrato OCS nº 313/2024, com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, as EMPRESAS DO SISTEMA BNDES, prontamente, sobre 59').
source_page('doc_ocs_313_2024',60,'qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação da prestação de serviços objeto do Contrato OCS nº 313/2024, e abrangem as informações presentes e futuras. DE ACORDO, Rio de Janeiro, de de 20 . RESPONSÁVEL 60').
source_page('doc_ocs_313_2024',61,'Lista de Assinaturas Sistema SMD / Trâmite: 149100').
instance_of('contrato_ocs_313_2024','legal_service_agreement').
instance_of('c313_2024_provider','agent').
instance_of('c313_2024_customer','agent').
contract('contrato_ocs_313_2024').
plays_role('c313_2024_provider','hired_service_provider_role','contrato_ocs_313_2024').
plays_role('c313_2024_customer','service_customer_role','contrato_ocs_313_2024').
contract_metadata('contrato_ocs_313_2024','numero_ocs','313/2024').
contract_metadata_source('contrato_ocs_313_2024','numero_ocs','doc_ocs_313_2024',1).
contract_metadata('contrato_ocs_313_2024','numero_sap','4400006085').
contract_metadata_source('contrato_ocs_313_2024','numero_sap','doc_ocs_313_2024',1).
contract_metadata('contrato_ocs_313_2024','contratado','NCT INFORMÁTICA LTDA.').
contract_metadata_source('contrato_ocs_313_2024','contratado','doc_ocs_313_2024',1).
contract_metadata('contrato_ocs_313_2024','contratante','BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL - BNDES').
contract_metadata_source('contrato_ocs_313_2024','contratante','doc_ocs_313_2024',1).
et_document('et_ocs_313_2024','Contrato_OCS_313_2024.pdf','07846abbd4431203f4bc0f1188b5f1c7a3743f24ca911dabde74c988970e2f40').
et_document_for_contract('et_ocs_313_2024','contrato_ocs_313_2024').
et_document_pdf_pages('et_ocs_313_2024',[28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45]).
contract_source_unit('doc_ocs_313_2024',1,'preamble','CONTRATO OCS Nº 313/2024 CONTRATO SAP Nº 4400006085').
contract_source_location('doc_ocs_313_2024',1,[1]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0001','preamble','CONTRATO OCS Nº 313/2024 CONTRATO SAP Nº 4400006085').
clause_of('c313_2024_main_0001','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0001','doc_ocs_313_2024',paragraphs([1])).
contract_provenance_page('c313_2024_main_0001','doc_ocs_313_2024',pages([1])).
contract_source_unit('doc_ocs_313_2024',2,'preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E NCT INFORMÁTICA LTDA., NA FORMA ABAIXO:').
contract_source_location('doc_ocs_313_2024',2,[1]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0002','preamble','CONTRATO DE PRESTAÇÃO DE SERVIÇOS QUE ENTRE SI CELEBRAM O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES E NCT INFORMÁTICA LTDA., NA FORMA ABAIXO:').
clause_of('c313_2024_main_0002','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0002','doc_ocs_313_2024',paragraphs([2])).
contract_provenance_page('c313_2024_main_0002','doc_ocs_313_2024',pages([1])).
contract_source_unit('doc_ocs_313_2024',3,'preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e NCT INFORMÁTICA LTDA, com sede em SBS – Quadra 2, Lote 3, bloco Q, 8º andar, sala 801 – Centro Empresarial João Carlos Saad, Brasília – DF, CEP 70070-120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.017.428/0001-35, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2024 - BNDES, autorizado em 09/08/2024, por intermédio da IP ATI/DESET nº 11/2024, de 07/08/2024, conforme previsão orçamentária sob rubricas n° 1800100011, 3101700021 e 3101700040, centro de custo nº BN30005000 – ATI/DESET e BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
contract_source_location('doc_ocs_313_2024',3,[1]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0003','preamble','O BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES, empresa pública federal, com sede em Brasília - DF e serviços no Rio de Janeiro – RJ, na Av. República do Chile, n° 100, CEP nº 20.031-917, inscrito no Cadastro Nacional de Pessoas Jurídicas sob o n° 33.657.248/0001-89, doravante denominado simplesmente BNDES, neste ato representado na forma do seu Estatuto Social; e NCT INFORMÁTICA LTDA, com sede em SBS – Quadra 2, Lote 3, bloco Q, 8º andar, sala 801 – Centro Empresarial João Carlos Saad, Brasília – DF, CEP 70070-120, inscrita no Cadastro Nacional de Pessoas Jurídicas sob o nº 03.017.428/0001-35, doravante denominado simplesmente CONTRATADO, neste ato representado na forma de seus atos constitutivos, em conformidade com o procedimento do Pregão Eletrônico nº 018/2024 - BNDES, autorizado em 09/08/2024, por intermédio da IP ATI/DESET nº 11/2024, de 07/08/2024, conforme previsão orçamentária sob rubricas n° 1800100011, 3101700021 e 3101700040, centro de custo nº BN30005000 – ATI/DESET e BN00004000 – CC TI1, observado o disposto na Lei nº 13.303/2016 e no Regulamento Licitações e Contratos do Sistema BNDES, têm, entre si, justo e contratado o que se contém nas Cláusulas seguintes:').
clause_of('c313_2024_main_0003','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0003','doc_ocs_313_2024',paragraphs([3])).
contract_provenance_page('c313_2024_main_0003','doc_ocs_313_2024',pages([1])).
contract_source_unit('doc_ocs_313_2024',4,'CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico especializado na solução de firewall do fabricante Fortinet em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_313_2024',4,[1,2]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0004','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico especializado na solução de firewall do fabricante Fortinet em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c313_2024_main_0004','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0004','doc_ocs_313_2024',paragraphs([4])).
contract_provenance_page('c313_2024_main_0004','doc_ocs_313_2024',pages([1,2])).
contract_source_unit('doc_ocs_313_2024',5,'CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar de 28/09/2024 ou da data de sua assinatura, o que ocorrer por último.').
contract_source_location('doc_ocs_313_2024',5,[2]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0005','CLÁUSULA SEGUNDA – VIGÊNCIA','O presente Contrato terá duração de 60 (sessenta) meses, a contar de 28/09/2024 ou da data de sua assinatura, o que ocorrer por último.').
clause_of('c313_2024_main_0005','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0005','doc_ocs_313_2024',paragraphs([5])).
contract_provenance_page('c313_2024_main_0005','doc_ocs_313_2024',pages([2])).
contract_source_unit('doc_ocs_313_2024',6,'CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
contract_source_location('doc_ocs_313_2024',6,[2]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0006','CLÁUSULA TERCEIRA – LOCAL, PRAZO E CONDIÇÕES DE EXECUÇÃO DO','OBJETO A execução do objeto contratado respeitará as especificações constantes do Termo de Referência (Anexo I deste Contrato) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c313_2024_main_0006','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0006','doc_ocs_313_2024',paragraphs([6])).
contract_provenance_page('c313_2024_main_0006','doc_ocs_313_2024',pages([2])).
contract_source_unit('doc_ocs_313_2024',7,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_313_2024',7,[2]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0007','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c313_2024_main_0007','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0007','doc_ocs_313_2024',paragraphs([7])).
contract_provenance_page('c313_2024_main_0007','doc_ocs_313_2024',pages([2])).
contract_source_unit('doc_ocs_313_2024',8,'CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
contract_source_location('doc_ocs_313_2024',8,[2]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0008','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO / Parágrafo Único','O descumprimento dos níveis de serviço acarretará a aplicação dos índices de redução do preço previstos no Anexo I (Termo de Referência) deste Contrato, sem prejuízo da aplicação das penalidades previstas neste Contrato, quando cabíveis.').
clause_of('c313_2024_main_0008','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0008','doc_ocs_313_2024',paragraphs([8])).
contract_provenance_page('c313_2024_main_0008','doc_ocs_313_2024',pages([2])).
contract_source_unit('doc_ocs_313_2024',9,'CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
contract_source_location('doc_ocs_313_2024',9,[2]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0009','CLÁUSULA QUINTA – RECEBIMENTO DO OBJETO','O BNDES efetuará o recebimento do objeto, através do Gestor do Contrato, mencionado na Cláusula de Obrigações do BNDES deste Contrato, observado o disposto no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c313_2024_main_0009','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0009','doc_ocs_313_2024',paragraphs([9])).
contract_provenance_page('c313_2024_main_0009','doc_ocs_313_2024',pages([2])).
contract_source_unit('doc_ocs_313_2024',10,'CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de R$ 2.298.000,00(dois milhões duzentos e noventa e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
contract_source_location('doc_ocs_313_2024',10,[3]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0010','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de R$ 2.298.000,00(dois milhões duzentos e noventa e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c313_2024_main_0010','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0010','doc_ocs_313_2024',paragraphs([10])).
contract_provenance_page('c313_2024_main_0010','doc_ocs_313_2024',pages([3])).
contract_source_unit('doc_ocs_313_2024',11,'CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
contract_source_location('doc_ocs_313_2024',11,[3]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0011','CLÁUSULA SEXTA – PREÇO / Parágrafo Primeiro','No valor ajustado no caput desta Cláusula estão incluídos todos os insumos, encargos trabalhistas e tributos, inclusive contribuições fiscais e parafiscais, bem como quaisquer outras despesas necessárias à execução deste Contrato.').
clause_of('c313_2024_main_0011','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0011','doc_ocs_313_2024',paragraphs([11])).
contract_provenance_page('c313_2024_main_0011','doc_ocs_313_2024',pages([3])).
contract_source_unit('doc_ocs_313_2024',12,'CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
contract_source_location('doc_ocs_313_2024',12,[3]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0012','CLÁUSULA SEXTA – PREÇO / Parágrafo Segundo','Na hipótese de o objeto ser, a critério do BNDES, parcialmente executado e recebido, os valores previstos nesta Cláusula serão proporcionalmente reduzidos, sem prejuízo da aplicação das penalidades cabíveis.').
clause_of('c313_2024_main_0012','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0012','doc_ocs_313_2024',paragraphs([12])).
contract_provenance_page('c313_2024_main_0012','doc_ocs_313_2024',pages([3])).
contract_source_unit('doc_ocs_313_2024',13,'CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
contract_source_location('doc_ocs_313_2024',13,[3]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0013','CLÁUSULA SEXTA – PREÇO / Parágrafo Terceiro','Caso o BNDES não demande o total do objeto previsto neste Contrato, não será devida indenização ao CONTRATADO.').
clause_of('c313_2024_main_0013','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0013','doc_ocs_313_2024',paragraphs([13])).
contract_provenance_page('c313_2024_main_0013','doc_ocs_313_2024',pages([3])).
contract_source_unit('doc_ocs_313_2024',14,'CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
contract_source_location('doc_ocs_313_2024',14,[3]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0014','CLÁUSULA SEXTA – PREÇO / Parágrafo Quarto','O CONTRATADO deverá arcar com os ônus decorrentes de eventual equívoco no dimensionamento dos quantitativos de sua proposta, devendo complementá-los, caso os quantitativos previstos inicialmente em sua proposta não sejam satisfatórios para o atendimento ao objeto deste Contrato.').
clause_of('c313_2024_main_0014','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0014','doc_ocs_313_2024',paragraphs([14])).
contract_provenance_page('c313_2024_main_0014','doc_ocs_313_2024',pages([3])).
contract_source_unit('doc_ocs_313_2024',15,'CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
contract_source_location('doc_ocs_313_2024',15,[3]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0015','CLÁUSULA SÉTIMA – PAGAMENTO','O BNDES efetuará o pagamento referente ao objeto deste Contrato, por meio de crédito em conta bancária, em até 10 (dez) dias úteis, a contar da data de apresentação do documento fiscal ou equivalente legal (prioritariamente nota fiscal, e nos casos de dispensa da nota fiscal: fatura, boleto bancário com código de barras, recibo de pagamento a autônomo), desde que tenha sido efetuado ateste pelo Gestor do Contrato das obrigações contratuais assumidas pelo CONTRATADO, observado o disposto no Anexo I (Termo de Referência) deste Instrumento.').
clause_of('c313_2024_main_0015','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0015','doc_ocs_313_2024',paragraphs([15])).
contract_provenance_page('c313_2024_main_0015','doc_ocs_313_2024',pages([3])).
contract_source_unit('doc_ocs_313_2024',16,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
contract_source_location('doc_ocs_313_2024',16,[4]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0016','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Primeiro','O documento fiscal ou equivalente legal deverá ser apresentado ao BNDES no mês de sua emissão e até o dia 25 (vinte e cinco) do mesmo – ou data anterior que viabilize o tempestivo recolhimento de ISS, se a legislação tributária municipal incidente assim exigir – possibilitando o cumprimento, pelo BNDES, das obrigações fiscais principais e acessórias decorrentes deste Contrato. Havendo impedimento legal para o cumprimento desse prazo, o documento fiscal ou equivalente legal deverá ser apresentado até o primeiro dia útil do mês seguinte da prestação do serviço/fornecimento do bem.').
clause_of('c313_2024_main_0016','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0016','doc_ocs_313_2024',paragraphs([16])).
contract_provenance_page('c313_2024_main_0016','doc_ocs_313_2024',pages([4])).
contract_source_unit('doc_ocs_313_2024',17,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
contract_source_location('doc_ocs_313_2024',17,[4]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0017','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Segundo','A apresentação do documento de cobrança fora do prazo previsto nesta cláusula poderá implicar em sua rejeição e no direito do BNDES se ressarcir, preferencialmente, mediante desconto do valor a ser pago ao CONTRATADO, por qualquer penalidade tributária incidente pelo atraso.').
clause_of('c313_2024_main_0017','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0017','doc_ocs_313_2024',paragraphs([17])).
contract_provenance_page('c313_2024_main_0017','doc_ocs_313_2024',pages([4])).
contract_source_unit('doc_ocs_313_2024',18,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
contract_source_location('doc_ocs_313_2024',18,[4]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0018','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Terceiro','Nas hipóteses em que o recebimento definitivo ocorrer após a entrega do documento fiscal ou equivalente legal, o BNDES terá até 10 (dez) dias úteis, a contar da data em que o objeto tiver sido recebido definitivamente, para efetuar o pagamento.').
clause_of('c313_2024_main_0018','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0018','doc_ocs_313_2024',paragraphs([18])).
contract_provenance_page('c313_2024_main_0018','doc_ocs_313_2024',pages([4])).
contract_source_unit('doc_ocs_313_2024',19,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
contract_source_location('doc_ocs_313_2024',19,[4]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0019','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quarto','O primeiro documento fiscal ou equivalente legal terá como objeto de cobrança o período compreendido entre o dia de início da prestação dos serviços e o último dia desse mês, e os documentos fiscais ou equivalentes legais subsequentes terão como referência o período compreendido entre o primeiro e o último dia de cada mês. O último documento fiscal ou equivalente legal, por seu turno, referir-se-á ao período compreendido entre o primeiro dia do último mês da prestação dos serviços e o último dia de serviço prestado. Em todos os casos, o documento fiscal ou equivalente legal só poderá ser emitido e apresentado ao BNDES após a efetiva prestação do serviço, respeitado o disposto no Parágrafo anterior.').
clause_of('c313_2024_main_0019','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0019','doc_ocs_313_2024',paragraphs([19])).
contract_provenance_page('c313_2024_main_0019','doc_ocs_313_2024',pages([4])).
contract_source_unit('doc_ocs_313_2024',20,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
contract_source_location('doc_ocs_313_2024',20,[4,5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0020','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Quinto','Para toda efetivação de pagamento, o Contratado deverá encaminhar o documento fiscal ou equivalente em meio digital para caixa postal eletrônica ou protocolar em sistema eletrônico próprio do BNDES, considerando as orientações do Contratante vigentes na ocasião do pagamento. No caso de emissão de documento fiscal exclusivamente em meio físico o mesmo deverá ser encaminhado ao protocolo do BNDES para devido registro de recebimento.').
clause_of('c313_2024_main_0020','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0020','doc_ocs_313_2024',paragraphs([20])).
contract_provenance_page('c313_2024_main_0020','doc_ocs_313_2024',pages([4,5])).
contract_source_unit('doc_ocs_313_2024',21,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
contract_source_location('doc_ocs_313_2024',21,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0021','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto','O documento fiscal ou equivalente legal deverá respeitar a legislação tributária e conter, minimamente, as seguintes informações:').
clause_of('c313_2024_main_0021','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0021','doc_ocs_313_2024',paragraphs([21])).
contract_provenance_page('c313_2024_main_0021','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',22,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / I.','I. número da Ordem de Compra/Serviço – OCS;').
contract_source_location('doc_ocs_313_2024',22,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0022','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / I.','I. número da Ordem de Compra/Serviço – OCS;').
clause_of('c313_2024_main_0022','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0022','doc_ocs_313_2024',paragraphs([22])).
contract_provenance_page('c313_2024_main_0022','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',23,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / II.','II. número SAP do Contrato;').
contract_source_location('doc_ocs_313_2024',23,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0023','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / II.','II. número SAP do Contrato;').
clause_of('c313_2024_main_0023','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0023','doc_ocs_313_2024',paragraphs([23])).
contract_provenance_page('c313_2024_main_0023','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',24,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_313_2024',24,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0024','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / III.','III. número do pedido SAP, a ser informado pelo Gestor do Contrato;').
clause_of('c313_2024_main_0024','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0024','doc_ocs_313_2024',paragraphs([24])).
contract_provenance_page('c313_2024_main_0024','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',25,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
contract_source_location('doc_ocs_313_2024',25,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0025','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IV.','IV. número da Folha de Registro de Serviços (FRS), a ser informado pelo Gestor do Contrato;').
clause_of('c313_2024_main_0025','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0025','doc_ocs_313_2024',paragraphs([25])).
contract_provenance_page('c313_2024_main_0025','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',26,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
contract_source_location('doc_ocs_313_2024',26,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0026','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / V.','V. descrição detalhada do objeto executado e dos respectivos valores;').
clause_of('c313_2024_main_0026','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0026','doc_ocs_313_2024',paragraphs([26])).
contract_provenance_page('c313_2024_main_0026','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',27,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VI.','VI. período de referência da execução do objeto;').
contract_source_location('doc_ocs_313_2024',27,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0027','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VI.','VI. período de referência da execução do objeto;').
clause_of('c313_2024_main_0027','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0027','doc_ocs_313_2024',paragraphs([27])).
contract_provenance_page('c313_2024_main_0027','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',28,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
contract_source_location('doc_ocs_313_2024',28,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0028','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VII.','VII. nome e número do CNPJ do CONTRATADO, cuja regularidade fiscal tenha sido avaliada na fase de habilitação, bem como o número de inscrição na Fazenda Municipal e/ou Estadual, conforme o caso;').
clause_of('c313_2024_main_0028','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0028','doc_ocs_313_2024',paragraphs([28])).
contract_provenance_page('c313_2024_main_0028','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',29,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
contract_source_location('doc_ocs_313_2024',29,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0029','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / VIII.','VIII. nome, telefone e e-mail do responsável pelo documento fiscal ou equivalente legal;').
clause_of('c313_2024_main_0029','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0029','doc_ocs_313_2024',paragraphs([29])).
contract_provenance_page('c313_2024_main_0029','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',30,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
contract_source_location('doc_ocs_313_2024',30,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0030','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / IX.','IX. nome e número do banco e da agência, bem como o número da conta corrente do CONTRATADO, vinculada ao CNPJ constante do documento fiscal ou equivalente legal, com respectivos dígitos verificadores;').
clause_of('c313_2024_main_0030','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0030','doc_ocs_313_2024',paragraphs([30])).
contract_provenance_page('c313_2024_main_0030','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',31,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
contract_source_location('doc_ocs_313_2024',31,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0031','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / X.','X. tomador do serviço: Banco Nacional de Desenvolvimento Econômico e Social – BNDES;').
clause_of('c313_2024_main_0031','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0031','doc_ocs_313_2024',paragraphs([31])).
contract_provenance_page('c313_2024_main_0031','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',32,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
contract_source_location('doc_ocs_313_2024',32,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0032','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XI.','XI. CNPJ do tomador do serviço: 33.657.248/0001-89;').
clause_of('c313_2024_main_0032','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0032','doc_ocs_313_2024',paragraphs([32])).
contract_provenance_page('c313_2024_main_0032','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',33,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
contract_source_location('doc_ocs_313_2024',33,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0033','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XII.','XII. local de execução do objeto, emitindo-se um documento fiscal ou equivalente legal para cada Município em que o serviço seja prestado, se for o caso;').
clause_of('c313_2024_main_0033','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0033','doc_ocs_313_2024',paragraphs([33])).
contract_provenance_page('c313_2024_main_0033','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',34,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
contract_source_location('doc_ocs_313_2024',34,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0034','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIII.','XIII. código do serviço, nos termos da lista anexa à Lei Complementar nº 116/2003, em concordância com as informações inseridas na Declaração de Informações para Fornecimento - DIF;').
clause_of('c313_2024_main_0034','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0034','doc_ocs_313_2024',paragraphs([34])).
contract_provenance_page('c313_2024_main_0034','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',35,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
contract_source_location('doc_ocs_313_2024',35,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0035','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XIV.','XIV. número de inscrição do contribuinte individual válido junto ao INSS (NIT ou PIS/PASEP); e').
clause_of('c313_2024_main_0035','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0035','doc_ocs_313_2024',paragraphs([35])).
contract_provenance_page('c313_2024_main_0035','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',36,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
contract_source_location('doc_ocs_313_2024',36,[5]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0036','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sexto / XV.','XV. destaque das retenções tributárias aplicáveis, conforme estabelecido na DIF.').
clause_of('c313_2024_main_0036','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0036','doc_ocs_313_2024',paragraphs([36])).
contract_provenance_page('c313_2024_main_0036','doc_ocs_313_2024',pages([5])).
contract_source_unit('doc_ocs_313_2024',37,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
contract_source_location('doc_ocs_313_2024',37,[5,6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0037','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Sétimo','Os pagamentos a serem efetuados em favor do CONTRATADO estarão sujeitos, no que couber, às retenções de tributos, nos termos da legislação tributária e com base nas informações prestadas pelo CONTRATADO. Em casos de dispensa ou benefício fiscal que implique em redução ou eliminação da retenção de tributos, o CONTRATADO fornecerá todos os documentos comprobatórios.').
clause_of('c313_2024_main_0037','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0037','doc_ocs_313_2024',paragraphs([37])).
contract_provenance_page('c313_2024_main_0037','doc_ocs_313_2024',pages([5,6])).
contract_source_unit('doc_ocs_313_2024',38,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
contract_source_location('doc_ocs_313_2024',38,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0038','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Oitavo','Caso o CONTRATADO emita documento fiscal ou equivalente legal autorizado por Município diferente daquele onde se localiza o estabelecimento do BNDES tomador do serviço e destinatário da cobrança, deverá providenciar o cadastro junto à Secretaria Municipal de Fazenda ou órgão equivalente do Município do estabelecimento tomador, salvo quando se aplicar uma das exceções constantes dos incisos do artigo 3º da Lei Complementar Federal nº 116/03. A inexistência desse cadastro ou o cadastro em item diverso do faturado não constitui impeditivo ao processo de pagamento, mas um ônus a ser suportado pelo CONTRATADO, uma vez que o BNDES está obrigado a reter na fonte a quantia equivalente ao ISS dos serviços faturados, conforme legislação aplicável.').
clause_of('c313_2024_main_0038','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0038','doc_ocs_313_2024',paragraphs([38])).
contract_provenance_page('c313_2024_main_0038','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',39,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
contract_source_location('doc_ocs_313_2024',39,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0039','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Nono','O documento fiscal ou equivalente legal emitido pelo CONTRATADO deverá estar em conformidade com a legislação do Município onde o CONTRATADO esteja estabelecido, cuja regularidade fiscal foi avaliada na etapa de habilitação, e com as normas regulamentares aprovadas pela Secretaria da Receita Federal do Brasil, especialmente no que tange à retenção de tributos, sob pena de devolução do documento e interrupção do prazo para pagamento.').
clause_of('c313_2024_main_0039','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0039','doc_ocs_313_2024',paragraphs([39])).
contract_provenance_page('c313_2024_main_0039','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',40,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Ao documento fiscal ou equivalente legal deverão ser anexados:').
contract_source_location('doc_ocs_313_2024',40,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0040','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo','Ao documento fiscal ou equivalente legal deverão ser anexados:').
clause_of('c313_2024_main_0040','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0040','doc_ocs_313_2024',paragraphs([40])).
contract_provenance_page('c313_2024_main_0040','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',41,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
contract_source_location('doc_ocs_313_2024',41,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0041','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / I.','I. certidões de regularidade fiscal exigidas na fase de habilitação;').
clause_of('c313_2024_main_0041','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0041','doc_ocs_313_2024',paragraphs([41])).
contract_provenance_page('c313_2024_main_0041','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',42,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
contract_source_location('doc_ocs_313_2024',42,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0042','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / II.','II. comprovante de que o CONTRATADO é optante do Simples Nacional, se for o caso;').
clause_of('c313_2024_main_0042','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0042','doc_ocs_313_2024',paragraphs([42])).
contract_provenance_page('c313_2024_main_0042','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',43,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
contract_source_location('doc_ocs_313_2024',43,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0043','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / III.','III. em caso de isenção/imunidade tributária, documentos comprobatórios com a indicação do dispositivo legal que ampara a isenção/imunidade; e').
clause_of('c313_2024_main_0043','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0043','doc_ocs_313_2024',paragraphs([43])).
contract_provenance_page('c313_2024_main_0043','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',44,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
contract_source_location('doc_ocs_313_2024',44,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0044','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo / IV.','IV. demais documentos solicitados pelo Gestor do Contrato, necessários ao pagamento do objeto contratado;').
clause_of('c313_2024_main_0044','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0044','doc_ocs_313_2024',paragraphs([44])).
contract_provenance_page('c313_2024_main_0044','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',45,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
contract_source_location('doc_ocs_313_2024',45,[6]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0045','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Primeiro','Caso sejam verificadas divergências, o BNDES devolverá o documento fiscal ou equivalente legal ao CONTRATADO ou solicitará a emissão de carta de correção, quando cabível, interrompendo-se o prazo de pagamento até que este providencie as medidas saneadoras ou comprove a correção dos dados contestados pelo BNDES.').
clause_of('c313_2024_main_0045','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0045','doc_ocs_313_2024',paragraphs([45])).
contract_provenance_page('c313_2024_main_0045','doc_ocs_313_2024',pages([6])).
contract_source_unit('doc_ocs_313_2024',46,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
contract_source_location('doc_ocs_313_2024',46,[7]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0046','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Segundo','Além de outras hipóteses previstas em lei ou no Contrato, o BNDES poderá descontar, do montante expresso no documento fiscal ou equivalente legal, os valores referentes a multas, indenizações apuradas em processo administrativo, bem como qualquer obrigação que decorra do descumprimento da legislação pelo CONTRATADO.').
clause_of('c313_2024_main_0046','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0046','doc_ocs_313_2024',paragraphs([46])).
contract_provenance_page('c313_2024_main_0046','doc_ocs_313_2024',pages([7])).
contract_source_unit('doc_ocs_313_2024',47,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
contract_source_location('doc_ocs_313_2024',47,[7]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0047','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Terceiro','Caso o BNDES não efetue o pagamento na forma prevista nesta Cláusula, em decorrência de fato não atribuível ao CONTRATADO, aos valores devidos serão acrescidos juros de mora de 0,5% (meio por cento) ao mês, pro rata tempore, calculados desde o dia do vencimento até a data da efetiva liquidação.').
clause_of('c313_2024_main_0047','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0047','doc_ocs_313_2024',paragraphs([47])).
contract_provenance_page('c313_2024_main_0047','doc_ocs_313_2024',pages([7])).
contract_source_unit('doc_ocs_313_2024',48,'CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
contract_source_location('doc_ocs_313_2024',48,[7]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0048','CLÁUSULA SÉTIMA – PAGAMENTO / Parágrafo Décimo Quarto','Fica assegurado ao BNDES o direito de deduzir do pagamento devido ao CONTRATADO, por força deste Contrato ou de outro contrato mantido com o BNDES, o valor correspondente aos pagamentos efetuados a maior ou em duplicidade.').
clause_of('c313_2024_main_0048','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0048','doc_ocs_313_2024',paragraphs([48])).
contract_provenance_page('c313_2024_main_0048','doc_ocs_313_2024',pages([7])).
contract_source_unit('doc_ocs_313_2024',49,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
contract_source_location('doc_ocs_313_2024',49,[7]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0049','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO','O BNDES e o CONTRATADO têm direito ao equilíbrio econômico-financeiro do Contrato, em consonância com o inciso XXI, do artigo 37, da Constituição Federal, a ser realizado mediante reajuste ou revisão de preços.').
clause_of('c313_2024_main_0049','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0049','doc_ocs_313_2024',paragraphs([49])).
contract_provenance_page('c313_2024_main_0049','doc_ocs_313_2024',pages([7])).
contract_source_unit('doc_ocs_313_2024',50,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 04/09/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
contract_source_location('doc_ocs_313_2024',50,[7]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0050','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Primeiro','O reajuste de preços, na forma prevista na legislação, poderá ser requerido pelo CONTRATADO a cada período de 12 (doze) meses, sendo o primeiro contado do dia 04/09/2024, data de apresentação da proposta (Anexo II deste Contrato), e os seguintes, do fato gerador anterior, adotando-se para tanto a aplicação do Índice de Custo de Tecnologia da Informação – ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, sobre o preço referido na Cláusula de Preço deste Instrumento.').
clause_of('c313_2024_main_0050','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0050','doc_ocs_313_2024',paragraphs([50])).
contract_provenance_page('c313_2024_main_0050','doc_ocs_313_2024',pages([7])).
contract_source_unit('doc_ocs_313_2024',51,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
contract_source_location('doc_ocs_313_2024',51,[7,8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0051','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo','A revisão de preços poderá ser realizada por iniciativa do BNDES ou mediante solicitação do CONTRATADO, quando ocorrer fato imprevisível ou previsível, porém, de consequências incalculáveis, retardador ou impeditivo da execução do Contrato, ou ainda em caso de força maior, caso fortuito ou fato do príncipe, configurando álea econômica extraordinária e extracontratual, que onere ou desonere as obrigações pactuadas no presente Instrumento, sendo, porém, vedada nas hipóteses em que o risco seja alocado ao CONTRATADO nos termos da Cláusula de Matriz de Riscos, respeitando-se o seguinte:').
clause_of('c313_2024_main_0051','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0051','doc_ocs_313_2024',paragraphs([51])).
contract_provenance_page('c313_2024_main_0051','doc_ocs_313_2024',pages([7,8])).
contract_source_unit('doc_ocs_313_2024',52,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
contract_source_location('doc_ocs_313_2024',52,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0052','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / I.','I. o CONTRATADO deverá formular ao BNDES requerimento para a revisão do Contrato, comprovando a ocorrência do fato gerador;').
clause_of('c313_2024_main_0052','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0052','doc_ocs_313_2024',paragraphs([52])).
contract_provenance_page('c313_2024_main_0052','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',53,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
contract_source_location('doc_ocs_313_2024',53,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0053','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / II.','II. a comprovação será realizada por meio de documentos, tais como, atos normativos que criem ou alterem tributos, lista de preço de fabricantes, notas fiscais de aquisição de matérias-primas, de transporte de mercadorias, alusivas à época da elaboração da proposta ou do último reajuste e do momento do pedido de revisão; e').
clause_of('c313_2024_main_0053','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0053','doc_ocs_313_2024',paragraphs([53])).
contract_provenance_page('c313_2024_main_0053','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',54,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
contract_source_location('doc_ocs_313_2024',54,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0054','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Segundo / III.','III. com o requerimento, o CONTRATADO deverá apresentar planilhas de custos unitários, comparativas entre a data da formulação da proposta ou do último reajuste e o momento do pedido de revisão, contemplando os custos unitários envolvidos e evidenciando o quanto o aumento de preços ocorrido repercute no valor pactuado.').
clause_of('c313_2024_main_0054','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0054','doc_ocs_313_2024',paragraphs([54])).
contract_provenance_page('c313_2024_main_0054','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',55,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
contract_source_location('doc_ocs_313_2024',55,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0055','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Terceiro','Independentemente de solicitação, o BNDES poderá convocar o CONTRATADO para negociar a redução dos preços, mantendo o mesmo objeto contratado, na quantidade e nas especificações indicadas na proposta, em virtude da redução dos preços de mercado, ou de itens que compõem o custo, cabendo ao CONTRATADO apresentar as informações solicitadas pelo BNDES.').
clause_of('c313_2024_main_0055','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0055','doc_ocs_313_2024',paragraphs([55])).
contract_provenance_page('c313_2024_main_0055','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',56,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
contract_source_location('doc_ocs_313_2024',56,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0056','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','O CONTRATADO deverá solicitar o reajuste e/ou a revisão de preços até o encerramento do Contrato, hipótese em que os efeitos financeiros serão concedidos de modo retroativo a partir do fato gerador, observando-se, ainda, que:').
clause_of('c313_2024_main_0056','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0056','doc_ocs_313_2024',paragraphs([56])).
contract_provenance_page('c313_2024_main_0056','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',57,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
contract_source_location('doc_ocs_313_2024',57,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0057','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / I.','I. caso o fato gerador do reajuste e/ou da revisão de preços ou a divulgação do índice de reajuste ocorra com antecedência inferior a 60 (sessenta) dias do encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste e/ou a revisão de preços;').
clause_of('c313_2024_main_0057','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0057','doc_ocs_313_2024',paragraphs([57])).
contract_provenance_page('c313_2024_main_0057','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',58,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
contract_source_location('doc_ocs_313_2024',58,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0058','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / II.','II. caso a divulgação do índice de reajuste ocorra após o encerramento do Contrato, o CONTRATADO terá o prazo de 60 (sessenta) dias, a contar do fato gerador ou da data de divulgação do índice, para solicitar o reajuste de preços;').
clause_of('c313_2024_main_0058','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0058','doc_ocs_313_2024',paragraphs([58])).
contract_provenance_page('c313_2024_main_0058','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',59,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do').
contract_source_location('doc_ocs_313_2024',59,[8]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0059','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / III.','III. o BNDES deverá analisar o pedido de reajuste e/ou revisão de preços em até 60 (sessenta) dias, contados da solicitação e da entrega pelo CONTRATADO dos comprovantes de variação dos custos, ficando este prazo suspenso, a critério do').
clause_of('c313_2024_main_0059','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0059','doc_ocs_313_2024',paragraphs([59])).
contract_provenance_page('c313_2024_main_0059','doc_ocs_313_2024',pages([8])).
contract_source_unit('doc_ocs_313_2024',60,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
contract_source_location('doc_ocs_313_2024',60,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0060','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto','BNDES, enquanto o CONTRATADO não apresentar a documentação solicitada para a comprovação da variação de custos; e').
clause_of('c313_2024_main_0060','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0060','doc_ocs_313_2024',paragraphs([60])).
contract_provenance_page('c313_2024_main_0060','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',61,'CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
contract_source_location('doc_ocs_313_2024',61,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0061','CLÁUSULA OITAVA – EQUILÍBRIO ECONÔMICO-FINANCEIRO DO CONTRATO / Parágrafo Quarto / IV.','IV. caso o CONTRATADO não solicite o reajuste e/ou revisão de preços nos prazos fixados acima, operar-se-á a renúncia a eventual direito ao reajuste e/ou à revisão.').
clause_of('c313_2024_main_0061','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0061','doc_ocs_313_2024',paragraphs([61])).
contract_provenance_page('c313_2024_main_0061','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',62,'CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
contract_source_location('doc_ocs_313_2024',62,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0062','CLÁUSULA NONA – MATRIZ DE RISCOS','O BNDES e o CONTRATADO, tendo como premissa a obtenção do melhor custo contratual mediante a alocação do risco à parte com maior capacidade para geri-lo e absorvê-lo, identificam os riscos decorrentes da relação contratual e, sem prejuízo de outras previsões contratuais, estabelecem os respectivos responsáveis na Matriz de Riscos constante do Anexo III deste Contrato.').
clause_of('c313_2024_main_0062','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0062','doc_ocs_313_2024',paragraphs([62])).
contract_provenance_page('c313_2024_main_0062','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',63,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
contract_source_location('doc_ocs_313_2024',63,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0063','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Primeiro','O reajuste de preço aludido na Matriz de Riscos deve respeitar o disposto na Cláusula de Equilíbrio Econômico-Financeiro deste Contrato.').
clause_of('c313_2024_main_0063','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0063','doc_ocs_313_2024',paragraphs([63])).
contract_provenance_page('c313_2024_main_0063','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',64,'CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
contract_source_location('doc_ocs_313_2024',64,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0064','CLÁUSULA NONA – MATRIZ DE RISCOS / Parágrafo Segundo','É vedada a celebração de aditivos decorrentes de eventos supervenientes alocados, na Matriz de Riscos, como de responsabilidade do CONTRATADO.').
clause_of('c313_2024_main_0064','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0064','doc_ocs_313_2024',paragraphs([64])).
contract_provenance_page('c313_2024_main_0064','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',65,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 114.900,00 (cento e quatorze mil e novecentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
contract_source_location('doc_ocs_313_2024',65,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0065','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL','O CONTRATADO prestará, no prazo de até 10 (dez) dias úteis, contados da convocação, garantia contratual, sob pena de aplicação de penalidade nos termos deste Contrato, observadas as condições para sua aceitação estipuladas nos incisos abaixo, no valor de R$ 114.900,00 (cento e quatorze mil e novecentos reais), que lhe será devolvida após a verificação do cumprimento fiel, correto e integral dos termos contratuais.').
clause_of('c313_2024_main_0065','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0065','doc_ocs_313_2024',paragraphs([65])).
contract_provenance_page('c313_2024_main_0065','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',66,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
contract_source_location('doc_ocs_313_2024',66,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0066','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / I.','I. Caução em dinheiro: deverá ser depositada em favor do BNDES, de acordo com as orientações que serão fornecidas quando da referida convocação;').
clause_of('c313_2024_main_0066','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0066','doc_ocs_313_2024',paragraphs([66])).
contract_provenance_page('c313_2024_main_0066','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',67,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
contract_source_location('doc_ocs_313_2024',67,[9]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0067','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / II.','II. Seguro Garantia: a Apólice de Seguro deverá ser emitida por Instituição autorizada pela SUSEP a operar no mercado securitário, que não se encontre sob regime de Direção Fiscal, Intervenção, Liquidação Extrajudicial ou Fiscalização Especial, e que não esteja cumprindo penalidade de suspensão imposta pela SUSEP;').
clause_of('c313_2024_main_0067','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0067','doc_ocs_313_2024',paragraphs([67])).
contract_provenance_page('c313_2024_main_0067','doc_ocs_313_2024',pages([9])).
contract_source_unit('doc_ocs_313_2024',68,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_313_2024',68,[9,10]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0068','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Apólice de Seguro deve prever expressamente: a.1) responsabilidade da seguradora por todas e quaisquer multas de caráter sancionatório aplicadas ao CONTRATADO; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação da expectativa de sinistro ou do efetivo aviso de sinistro, observados os prazos prescricionais pertinentes.').
clause_of('c313_2024_main_0068','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0068','doc_ocs_313_2024',paragraphs([68])).
contract_provenance_page('c313_2024_main_0068','doc_ocs_313_2024',pages([9,10])).
contract_source_unit('doc_ocs_313_2024',69,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
contract_source_location('doc_ocs_313_2024',69,[10]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0069','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / III.','III. Fiança Bancária: a Carta de Fiança deverá ser emitida por Instituição Financeira autorizada pelo Banco Central do Brasil - BACEN para funcionar no Brasil e que não se encontre em processo de liquidação extrajudicial ou de intervenção do BACEN.').
clause_of('c313_2024_main_0069','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0069','doc_ocs_313_2024',paragraphs([69])).
contract_provenance_page('c313_2024_main_0069','doc_ocs_313_2024',pages([10])).
contract_source_unit('doc_ocs_313_2024',70,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
contract_source_location('doc_ocs_313_2024',70,[10]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0070','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / a)','a) O Instrumento de Fiança deve prever expressamente: a.1) renúncia expressa, pelo fiador, ao benefício de ordem disposto no artigo 827 do Código Civil; a.2) vigência pelo prazo contratual; a.3) prazo de 90 (noventa) dias, contados a partir do término da vigência contratual, para apuração de eventual inadimplemento do CONTRATADO - ocorrido durante a vigência contratual -, e para a comunicação do inadimplemento à Instituição Financeira, observados os prazos prescricionais pertinentes.').
clause_of('c313_2024_main_0070','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0070','doc_ocs_313_2024',paragraphs([70])).
contract_provenance_page('c313_2024_main_0070','doc_ocs_313_2024',pages([10])).
contract_source_unit('doc_ocs_313_2024',71,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
contract_source_location('doc_ocs_313_2024',71,[10]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0071','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Primeiro','O prazo previsto para a apresentação da garantia poderá ser prorrogado, por igual período, quando solicitado pelo CONTRATADO durante o respectivo transcurso, e desde que ocorra motivo justificado e aceito pelo BNDES.').
clause_of('c313_2024_main_0071','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0071','doc_ocs_313_2024',paragraphs([71])).
contract_provenance_page('c313_2024_main_0071','doc_ocs_313_2024',pages([10])).
contract_source_unit('doc_ocs_313_2024',72,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_313_2024',72,[10]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0072','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Segundo','Havendo majoração do preço contratado, decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, fica dispensada a atualização da garantia, salvo se o valor da atualização for igual ou superior ao patamar referenciado no inciso II do artigo 91 do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c313_2024_main_0072','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0072','doc_ocs_313_2024',paragraphs([72])).
contract_provenance_page('c313_2024_main_0072','doc_ocs_313_2024',pages([10])).
contract_source_unit('doc_ocs_313_2024',73,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
contract_source_location('doc_ocs_313_2024',73,[10,11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0073','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Terceiro','Nos demais casos que demandem a complementação ou renovação da garantia, tais como alteração do objeto (aditivo quantitativo ou qualitativo), prorrogação contratual, dentre outros, o CONTRATADO deverá providenciá-la no prazo estipulado pelo BNDES.').
clause_of('c313_2024_main_0073','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0073','doc_ocs_313_2024',paragraphs([73])).
contract_provenance_page('c313_2024_main_0073','doc_ocs_313_2024',pages([10,11])).
contract_source_unit('doc_ocs_313_2024',74,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
contract_source_location('doc_ocs_313_2024',74,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0074','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quarto','Sempre que o contrato for garantido por fiança bancária ou seguro garantia, o CONTRATADO deve obter do garantidor anuência em relação à manutenção da garantia, no prazo de 10 (dez) dias úteis a contar da assinatura do aditivo ou recebimento de carta de apostilamento ou aditivo epistolar, conforme o caso. Recusando-se o garantidor a manter a garantia, cabe ao CONTRATADO obter nova garantia no mesmo prazo, prorrogável por igual período a critério do BNDES.').
clause_of('c313_2024_main_0074','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0074','doc_ocs_313_2024',paragraphs([74])).
contract_provenance_page('c313_2024_main_0074','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',75,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
contract_source_location('doc_ocs_313_2024',75,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0075','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto','A garantia contratual deverá cobrir:').
clause_of('c313_2024_main_0075','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0075','doc_ocs_313_2024',paragraphs([75])).
contract_provenance_page('c313_2024_main_0075','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',76,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
contract_source_location('doc_ocs_313_2024',76,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0076','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / I.','I. todas as obrigações decorrentes do objeto contratual, assim como eventuais danos decorrentes de seu descumprimento;').
clause_of('c313_2024_main_0076','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0076','doc_ocs_313_2024',paragraphs([76])).
contract_provenance_page('c313_2024_main_0076','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',77,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
contract_source_location('doc_ocs_313_2024',77,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0077','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / II.','II. todas as obrigações relacionadas ao objeto principal, ainda que decorrentes de sua manutenção e/ou refazimento, bem como das medidas necessárias à prevenção ordinária de sinistros, prejuízos e danos em geral;').
clause_of('c313_2024_main_0077','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0077','doc_ocs_313_2024',paragraphs([77])).
contract_provenance_page('c313_2024_main_0077','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',78,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
contract_source_location('doc_ocs_313_2024',78,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0078','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / III.','III. prejuízos decorrentes de atos de corrupção praticados sem participação dolosa do BNDES ou de seus representantes;').
clause_of('c313_2024_main_0078','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0078','doc_ocs_313_2024',paragraphs([78])).
contract_provenance_page('c313_2024_main_0078','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',79,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
contract_source_location('doc_ocs_313_2024',79,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0079','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / IV.','IV. prejuízos diretos causados ao BNDES decorrentes de culpa ou dolo durante a execução do Contrato;').
clause_of('c313_2024_main_0079','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0079','doc_ocs_313_2024',paragraphs([79])).
contract_provenance_page('c313_2024_main_0079','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',80,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
contract_source_location('doc_ocs_313_2024',80,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0080','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / V.','V. multas moratórias e/ou punitivas aplicadas pelo BNDES ao CONTRATADO;').
clause_of('c313_2024_main_0080','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0080','doc_ocs_313_2024',paragraphs([80])).
contract_provenance_page('c313_2024_main_0080','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',81,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
contract_source_location('doc_ocs_313_2024',81,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0081','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Quinto / VI.','VI. obrigações trabalhistas e previdenciárias de qualquer natureza, não adimplidas pelo CONTRATADO, quando o objeto contratual demandar cessão de mão de obra com dedicação exclusiva.').
clause_of('c313_2024_main_0081','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0081','doc_ocs_313_2024',paragraphs([81])).
contract_provenance_page('c313_2024_main_0081','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',82,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
contract_source_location('doc_ocs_313_2024',82,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0082','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sexto','Em caso de prorrogação da vigência ou alteração do objeto contratual, o CONTRATADO deverá notificar a entidade fiadora/seguradora, conforme o caso, no prazo de até 10 (dez) dias úteis, contados da formalização do respectivo Instrumento Contratual.').
clause_of('c313_2024_main_0082','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0082','doc_ocs_313_2024',paragraphs([82])).
contract_provenance_page('c313_2024_main_0082','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',83,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à').
contract_source_location('doc_ocs_313_2024',83,[11]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0083','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Por se tratar de garantia contratual prestada em benefício de uma Estatal, caso os documentos de caução, fiança ou seguro façam referência à Lei nº 8.666/1993 e/ou à').
clause_of('c313_2024_main_0083','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0083','doc_ocs_313_2024',paragraphs([83])).
contract_provenance_page('c313_2024_main_0083','doc_ocs_313_2024',pages([11])).
contract_source_unit('doc_ocs_313_2024',84,'CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
contract_source_location('doc_ocs_313_2024',84,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0084','CLÁUSULA DÉCIMA – GARANTIA CONTRATUAL / Parágrafo Sétimo','Lei nº 14.133/2021, aplicam-se as disposições respectivas da Lei nº 13.303/2016, no que couber.').
clause_of('c313_2024_main_0084','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0084','doc_ocs_313_2024',paragraphs([84])).
contract_provenance_page('c313_2024_main_0084','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',85,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
contract_source_location('doc_ocs_313_2024',85,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0085','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO','Além de outras obrigações estabelecidas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do CONTRATADO:').
clause_of('c313_2024_main_0085','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0085','doc_ocs_313_2024',paragraphs([85])).
contract_provenance_page('c313_2024_main_0085','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',86,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
contract_source_location('doc_ocs_313_2024',86,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0086','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / I.','I. manter durante a vigência deste Contrato todas as condições de habilitação e a ausência de impedimentos exigidas quando da contratação, comprovando-as sempre que solicitado pelo BNDES;').
clause_of('c313_2024_main_0086','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0086','doc_ocs_313_2024',paragraphs([86])).
contract_provenance_page('c313_2024_main_0086','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',87,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
contract_source_location('doc_ocs_313_2024',87,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0087','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / II.','II. comunicar a imposição de penalidade que acarrete o impedimento de contratar com o BNDES, bem como a eventual perda dos pressupostos para a licitação;').
clause_of('c313_2024_main_0087','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0087','doc_ocs_313_2024',paragraphs([87])).
contract_provenance_page('c313_2024_main_0087','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',88,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
contract_source_location('doc_ocs_313_2024',88,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0088','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / III.','III. reparar, corrigir, remover, reconstruir ou substituir, às suas expensas, no total ou em parte, o objeto do Contrato em que se verificarem vícios, defeitos ou incorreções decorrentes da execução;').
clause_of('c313_2024_main_0088','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0088','doc_ocs_313_2024',paragraphs([88])).
contract_provenance_page('c313_2024_main_0088','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',89,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
contract_source_location('doc_ocs_313_2024',89,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0089','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IV.','IV. reparar todos os danos e prejuízos causados ao BNDES ou a terceiros, não restando excluída ou reduzida esta responsabilidade pela presença de fiscalização ou pelo acompanhamento da execução por parte do Gestor do Contrato;').
clause_of('c313_2024_main_0089','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0089','doc_ocs_313_2024',paragraphs([89])).
contract_provenance_page('c313_2024_main_0089','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',90,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
contract_source_location('doc_ocs_313_2024',90,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0090','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / V.','V. pagar todos os encargos e tributos, que incidam ou venham a incidir, direta ou indiretamente, sobre o objeto deste Contrato, podendo o BNDES, a qualquer momento, exigir do CONTRATADO a comprovação de sua regularidade;').
clause_of('c313_2024_main_0090','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0090','doc_ocs_313_2024',paragraphs([90])).
contract_provenance_page('c313_2024_main_0090','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',91,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
contract_source_location('doc_ocs_313_2024',91,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0091','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VI.','VI. assumir a responsabilidade integral por quaisquer ônus que venham a ser impostos ao BNDES em virtude de documento fiscal que seja emitido em desacordo com a legislação aplicável;').
clause_of('c313_2024_main_0091','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0091','doc_ocs_313_2024',paragraphs([91])).
contract_provenance_page('c313_2024_main_0091','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',92,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
contract_source_location('doc_ocs_313_2024',92,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0092','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VII.','VII. providenciar, perante a Receita Federal do Brasil - RFB, comprovando ao BNDES, sua exclusão obrigatória do Simples Nacional, no prazo estipulado pelo artigo 30 da Lei Complementar nº 123/2006, se o CONTRATADO, quando optante:').
clause_of('c313_2024_main_0092','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0092','doc_ocs_313_2024',paragraphs([92])).
contract_provenance_page('c313_2024_main_0092','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',93,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
contract_source_location('doc_ocs_313_2024',93,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0093','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) extrapolar o limite de receita bruta anual previsto no artigo 3º da Lei Complementar nº 123/2006, ao longo da vigência deste Contrato; ou').
clause_of('c313_2024_main_0093','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0093','doc_ocs_313_2024',paragraphs([93])).
contract_provenance_page('c313_2024_main_0093','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',94,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
contract_source_location('doc_ocs_313_2024',94,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0094','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / b)','b) enquadrar-se em alguma das situações previstas no artigo 17 da Lei Complementar nº 123/2006;').
clause_of('c313_2024_main_0094','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0094','doc_ocs_313_2024',paragraphs([94])).
contract_provenance_page('c313_2024_main_0094','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',95,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
contract_source_location('doc_ocs_313_2024',95,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0095','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / VIII.','VIII. permitir vistorias e acompanhamento da execução do objeto pelo Gestor do Contrato;').
clause_of('c313_2024_main_0095','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0095','doc_ocs_313_2024',paragraphs([95])).
contract_provenance_page('c313_2024_main_0095','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',96,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
contract_source_location('doc_ocs_313_2024',96,[12]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0096','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / IX.','IX. obedecer às instruções e aos procedimentos, estabelecidos pelo BNDES, para a adequada execução do Contrato;').
clause_of('c313_2024_main_0096','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0096','doc_ocs_313_2024',paragraphs([96])).
contract_provenance_page('c313_2024_main_0096','doc_ocs_313_2024',pages([12])).
contract_source_unit('doc_ocs_313_2024',97,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
contract_source_location('doc_ocs_313_2024',97,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0097','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / X.','X. designar 01 (um) preposto como responsável pelo Contrato firmado com o BNDES, para participar de eventuais reuniões e ser o interlocutor do CONTRATADO, zelando pelo fiel cumprimento das obrigações previstas neste Instrumento;').
clause_of('c313_2024_main_0097','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0097','doc_ocs_313_2024',paragraphs([97])).
contract_provenance_page('c313_2024_main_0097','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',98,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
contract_source_location('doc_ocs_313_2024',98,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0098','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XI.','XI. fornecer informações para o gerenciamento, por parte do BNDES, de riscos social, ambiental ou climático, relacionados ao objeto do contrato.').
clause_of('c313_2024_main_0098','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0098','doc_ocs_313_2024',paragraphs([98])).
contract_provenance_page('c313_2024_main_0098','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',99,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
contract_source_location('doc_ocs_313_2024',99,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0099','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XII.','XII. apresentar, em até 10 (dez) dias úteis após a convocação, a Declaração de Informações para Fornecimento - DIF, adequadamente preenchida, sob pena de instauração de procedimento punitivo para aplicação de penalidade, e de retenção tributária, pelo BNDES, nos casos previstos em lei, da alíquota que entender adequada;').
clause_of('c313_2024_main_0099','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0099','doc_ocs_313_2024',paragraphs([99])).
contract_provenance_page('c313_2024_main_0099','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',100,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
contract_source_location('doc_ocs_313_2024',100,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0100','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / a)','a) as informações inseridas na Declaração de Informações para Fornecimento – DIF não deverão divergir das constantes do documento fiscal ou equivalente legal.').
clause_of('c313_2024_main_0100','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0100','doc_ocs_313_2024',paragraphs([100])).
contract_provenance_page('c313_2024_main_0100','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',101,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica).').
contract_source_location('doc_ocs_313_2024',101,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0101','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIII.','XIII. fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica).').
clause_of('c313_2024_main_0101','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0101','doc_ocs_313_2024',paragraphs([101])).
contract_provenance_page('c313_2024_main_0101','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',102,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica).').
contract_source_location('doc_ocs_313_2024',102,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0102','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIV.','XIV. Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica).').
clause_of('c313_2024_main_0102','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0102','doc_ocs_313_2024',paragraphs([102])).
contract_provenance_page('c313_2024_main_0102','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',103,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica).').
contract_source_location('doc_ocs_313_2024',103,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0103','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XV.','XV. Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica).').
clause_of('c313_2024_main_0103','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0103','doc_ocs_313_2024',paragraphs([103])).
contract_provenance_page('c313_2024_main_0103','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',104,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_source_location('doc_ocs_313_2024',104,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0104','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVI.','XVI. Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c313_2024_main_0104','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0104','doc_ocs_313_2024',paragraphs([104])).
contract_provenance_page('c313_2024_main_0104','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',105,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_source_location('doc_ocs_313_2024',105,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0105','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVII.','XVII. Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c313_2024_main_0105','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0105','doc_ocs_313_2024',paragraphs([105])).
contract_provenance_page('c313_2024_main_0105','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',106,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
contract_source_location('doc_ocs_313_2024',106,[13]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0106','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XVIII.','XVIII. Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c313_2024_main_0106','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0106','doc_ocs_313_2024',paragraphs([106])).
contract_provenance_page('c313_2024_main_0106','doc_ocs_313_2024',pages([13])).
contract_source_unit('doc_ocs_313_2024',107,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIX.','XIX. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
contract_source_location('doc_ocs_313_2024',107,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0107','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XIX.','XIX. Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c313_2024_main_0107','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0107','doc_ocs_313_2024',paragraphs([107])).
contract_provenance_page('c313_2024_main_0107','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',108,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XX.','XX. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_source_location('doc_ocs_313_2024',108,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0108','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XX.','XX. Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c313_2024_main_0108','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0108','doc_ocs_313_2024',paragraphs([108])).
contract_provenance_page('c313_2024_main_0108','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',109,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXI.','XXI. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
contract_source_location('doc_ocs_313_2024',109,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0109','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXI.','XXI. Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c313_2024_main_0109','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0109','doc_ocs_313_2024',paragraphs([109])).
contract_provenance_page('c313_2024_main_0109','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',110,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXII.','XXII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica);').
contract_source_location('doc_ocs_313_2024',110,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0110','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXII.','XXII. Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela que consta da especificação técnica);').
clause_of('c313_2024_main_0110','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0110','doc_ocs_313_2024',paragraphs([110])).
contract_provenance_page('c313_2024_main_0110','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',111,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIII.','XXIII. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
contract_source_location('doc_ocs_313_2024',111,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0111','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIII.','XXIII. Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c313_2024_main_0111','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0111','doc_ocs_313_2024',paragraphs([111])).
contract_provenance_page('c313_2024_main_0111','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',112,'CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIV.','XXIV. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_source_location('doc_ocs_313_2024',112,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0112','CLÁUSULA DÉCIMA PRIMEIRA – OBRIGAÇÕES DO CONTRATADO / XXIV.','XXIV. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c313_2024_main_0112','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0112','doc_ocs_313_2024',paragraphs([112])).
contract_provenance_page('c313_2024_main_0112','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',113,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
contract_source_location('doc_ocs_313_2024',113,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0113','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO','BNDES O CONTRATADO e o BNDES comprometem-se a manter a integridade nas relações público-privadas, agindo de boa-fé e de acordo com os princípios da moralidade administrativa e da impessoalidade, além de pautar sua conduta por preceitos éticos e, em especial, por sua responsabilidade socioambiental.').
clause_of('c313_2024_main_0113','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0113','doc_ocs_313_2024',paragraphs([113])).
contract_provenance_page('c313_2024_main_0113','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',114,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
contract_source_location('doc_ocs_313_2024',114,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0114','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro','Em atendimento ao disposto no caput desta Cláusula, o CONTRATADO obriga-se, inclusive, a:').
clause_of('c313_2024_main_0114','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0114','doc_ocs_313_2024',paragraphs([114])).
contract_provenance_page('c313_2024_main_0114','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',115,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
contract_source_location('doc_ocs_313_2024',115,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0115','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / I.','I. não oferecer, prometer, dar, autorizar, solicitar ou aceitar, direta ou indiretamente, qualquer vantagem indevida, seja pecuniária ou de outra natureza, consistente em fraude, ato de corrupção ou qualquer outra violação de dever legal, relacionada com este Contrato, bem como a tomar todas as medidas ao seu alcance para impedir administradores, empregados, agentes, representantes, fornecedores, contratados ou subcontratados, seus ou de suas controladas, de fazê-lo;').
clause_of('c313_2024_main_0115','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0115','doc_ocs_313_2024',paragraphs([115])).
contract_provenance_page('c313_2024_main_0115','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',116,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
contract_source_location('doc_ocs_313_2024',116,[14]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0116','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / II.','II. impedir o favorecimento ou a participação de empregado ou dirigente do Sistema BNDES (BNDES e suas subsidiárias) na execução do objeto do presente Contrato;').
clause_of('c313_2024_main_0116','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0116','doc_ocs_313_2024',paragraphs([116])).
contract_provenance_page('c313_2024_main_0116','doc_ocs_313_2024',pages([14])).
contract_source_unit('doc_ocs_313_2024',117,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
contract_source_location('doc_ocs_313_2024',117,[15]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0117','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / III.','III. providenciar para que não sejam alocados, na execução dos serviços, familiares de dirigente ou empregado do Sistema BNDES, considerando-se familiar o cônjuge, o companheiro ou o parente em linha reta ou colateral, por consanguinidade ou afinidade, até o terceiro grau;').
clause_of('c313_2024_main_0117','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0117','doc_ocs_313_2024',paragraphs([117])).
contract_provenance_page('c313_2024_main_0117','doc_ocs_313_2024',pages([15])).
contract_source_unit('doc_ocs_313_2024',118,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
contract_source_location('doc_ocs_313_2024',118,[15]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0118','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / IV.','IV. observar a Política para Transações com Partes Relacionadas e o Código de Ética do Sistema BNDES vigentes ao tempo da contratação, bem como a Política Corporativa de Integridade do Sistema BNDES, assegurando-se de que seus representantes, administradores, todos os profissionais envolvidos na execução do objeto e eventuais subcontratados pautem seu comportamento e sua atuação pelos princípios neles constantes;').
clause_of('c313_2024_main_0118','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0118','doc_ocs_313_2024',paragraphs([118])).
contract_provenance_page('c313_2024_main_0118','doc_ocs_313_2024',pages([15])).
contract_source_unit('doc_ocs_313_2024',119,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
contract_source_location('doc_ocs_313_2024',119,[15]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0119','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / V.','V. adotar, na execução dos serviços, boas práticas de sustentabilidade ambiental, de otimização de recursos, de redução de desperdícios e de redução da poluição;').
clause_of('c313_2024_main_0119','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0119','doc_ocs_313_2024',paragraphs([119])).
contract_provenance_page('c313_2024_main_0119','doc_ocs_313_2024',pages([15])).
contract_source_unit('doc_ocs_313_2024',120,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
contract_source_location('doc_ocs_313_2024',120,[15]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0120','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VI.','VI. informar imediatamente ao BNDES a ocorrência de potencial situação de conflito de interesses, comunicando na mesma oportunidade as medidas que serão adotadas para o tratamento da questão; e').
clause_of('c313_2024_main_0120','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0120','doc_ocs_313_2024',paragraphs([120])).
contract_provenance_page('c313_2024_main_0120','doc_ocs_313_2024',pages([15])).
contract_source_unit('doc_ocs_313_2024',121,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
contract_source_location('doc_ocs_313_2024',121,[15]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0121','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Primeiro / VII.','VII. notificar imediatamente o BNDES sobre qualquer investigação ou procedimento iniciado por autoridade governamental relacionado à violação de Leis Anticorrupção (nacional ou estrangeira) e/ou de obrigações da empresa, de seus administradores, diretores, prepostos, empregados, representantes ou terceiros a seu serviço, incluindo subcontratados, referentes a este Contrato.').
clause_of('c313_2024_main_0121','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0121','doc_ocs_313_2024',paragraphs([121])).
contract_provenance_page('c313_2024_main_0121','doc_ocs_313_2024',pages([15])).
contract_source_unit('doc_ocs_313_2024',122,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
contract_source_location('doc_ocs_313_2024',122,[15]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0122','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Segundo','O BNDES recomenda, ao CONTRATADO, considerar em suas práticas de gestão a implantação de programa de integridade estruturado, voltado à prevenção, detecção e remediação da ocorrência de fraudes e atos de corrupção.').
clause_of('c313_2024_main_0122','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0122','doc_ocs_313_2024',paragraphs([122])).
contract_provenance_page('c313_2024_main_0122','doc_ocs_313_2024',pages([15])).
contract_source_unit('doc_ocs_313_2024',123,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
contract_source_location('doc_ocs_313_2024',123,[15]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0123','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Terceiro','Verificada uma das situações mencionadas nos incisos II e III do Parágrafo Primeiro desta Cláusula, compete ao CONTRATADO afastar imediatamente da execução do Contrato os agentes que impliquem a ocorrência dos impedimentos e favorecimentos aludidos, além de comunicar tal fato ao BNDES, sem prejuízo de apuração de sua responsabilidade, caso tenha agido de má-fé.').
clause_of('c313_2024_main_0123','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0123','doc_ocs_313_2024',paragraphs([123])).
contract_provenance_page('c313_2024_main_0123','doc_ocs_313_2024',pages([15])).
contract_source_unit('doc_ocs_313_2024',124,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
contract_source_location('doc_ocs_313_2024',124,[15,16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0124','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quarto','O CONTRATADO declara ter conhecimento do Código de Ética do Sistema BNDES, bem como da Política Corporativa de Integridade do Sistema BNDES, que poderão ser consultados por intermédio do sítio eletrônico www.bndes.gov.br ou requisitados ao Gestor do Contrato.').
clause_of('c313_2024_main_0124','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0124','doc_ocs_313_2024',paragraphs([124])).
contract_provenance_page('c313_2024_main_0124','doc_ocs_313_2024',pages([15,16])).
contract_source_unit('doc_ocs_313_2024',125,'CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
contract_source_location('doc_ocs_313_2024',125,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0125','CLÁUSULA DÉCIMA SEGUNDA – CONDUTA ÉTICA DO CONTRATADO E DO / Parágrafo Quinto','Eventuais irregularidades ou descumprimentos das normas internas do BNDES ou da legislação vigente podem ser denunciados à Ouvidoria por qualquer cidadão através dos seguintes canais: página na internet (www.bndes.gov.br/ouvidoria); correio (Caixa Postal 15054, CEP 20031-120, Rio de Janeiro – RJ); e telefone (0800 702 6307).').
clause_of('c313_2024_main_0125','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0125','doc_ocs_313_2024',paragraphs([125])).
contract_provenance_page('c313_2024_main_0125','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',126,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
contract_source_location('doc_ocs_313_2024',126,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0126','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES','Cabe ao CONTRATADO cumprir as seguintes regras de sigilo e assegurar a aceitação e adesão às mesmas por profissionais que integrem ou venham a integrar a sua equipe na prestação do objeto deste Contrato, as quais perdurarão, inclusive, após a cessação do vínculo contratual e da prestação dos serviços:').
clause_of('c313_2024_main_0126','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0126','doc_ocs_313_2024',paragraphs([126])).
contract_provenance_page('c313_2024_main_0126','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',127,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
contract_source_location('doc_ocs_313_2024',127,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0127','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / I.','I. cumprir as diretrizes e normas da Política Corporativa de Segurança da Informação do BNDES, necessárias para assegurar a integridade e o sigilo das informações;').
clause_of('c313_2024_main_0127','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0127','doc_ocs_313_2024',paragraphs([127])).
contract_provenance_page('c313_2024_main_0127','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',128,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
contract_source_location('doc_ocs_313_2024',128,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0128','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / II.','II. não acessar informações sigilosas do BNDES, salvo quando previamente autorizado por escrito;').
clause_of('c313_2024_main_0128','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0128','doc_ocs_313_2024',paragraphs([128])).
contract_provenance_page('c313_2024_main_0128','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',129,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
contract_source_location('doc_ocs_313_2024',129,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0129','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / III.','III. sempre que tiver acesso às informações mencionadas no inciso anterior:').
clause_of('c313_2024_main_0129','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0129','doc_ocs_313_2024',paragraphs([129])).
contract_provenance_page('c313_2024_main_0129','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',130,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
contract_source_location('doc_ocs_313_2024',130,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0130','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / a)','a) manter sigilo dessas informações, não podendo copiá-las, reproduzi-las, retê- las ou praticar qualquer outra forma de uso que não seja imprescindível para a adequada prestação do objeto deste Contrato;').
clause_of('c313_2024_main_0130','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0130','doc_ocs_313_2024',paragraphs([130])).
contract_provenance_page('c313_2024_main_0130','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',131,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
contract_source_location('doc_ocs_313_2024',131,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0131','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / b)','b) limitar o acesso às informações aos profissionais envolvidos na prestação dos serviços objeto deste Contrato, os quais deverão estar cientes da natureza sigilosa das informações e das obrigações e responsabilidades decorrentes do uso dessas informações; e').
clause_of('c313_2024_main_0131','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0131','doc_ocs_313_2024',paragraphs([131])).
contract_provenance_page('c313_2024_main_0131','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',132,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
contract_source_location('doc_ocs_313_2024',132,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0132','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / c)','c) informar imediatamente ao BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como dos profissionais envolvidos, adotando todas as orientações do BNDES para remediar a violação;').
clause_of('c313_2024_main_0132','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0132','doc_ocs_313_2024',paragraphs([132])).
contract_provenance_page('c313_2024_main_0132','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',133,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
contract_source_location('doc_ocs_313_2024',133,[16]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0133','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / IV.','IV. entregar ao BNDES, ao término da vigência deste Contrato, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa e registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse, assumindo o compromisso de não utilizar qualquer informação sigilosa a que teve acesso no âmbito deste Contrato;').
clause_of('c313_2024_main_0133','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0133','doc_ocs_313_2024',paragraphs([133])).
contract_provenance_page('c313_2024_main_0133','doc_ocs_313_2024',pages([16])).
contract_source_unit('doc_ocs_313_2024',134,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
contract_source_location('doc_ocs_313_2024',134,[17]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0134','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / V.','V. apresentar, antes do início da prestação dos serviços, Termos de Confidencialidade, conforme minuta constante do Anexo V (Minuta de Termo de Confidencialidade para Profissionais) deste Contrato, assinados pelos profissionais que acessarão informações sigilosas, devendo referida obrigação ser também cumprida por ocasião de substituição desses profissionais; e').
clause_of('c313_2024_main_0134','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0134','doc_ocs_313_2024',paragraphs([134])).
contract_provenance_page('c313_2024_main_0134','doc_ocs_313_2024',pages([17])).
contract_source_unit('doc_ocs_313_2024',135,'CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
contract_source_location('doc_ocs_313_2024',135,[17]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0135','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c313_2024_main_0135','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0135','doc_ocs_313_2024',paragraphs([135])).
contract_provenance_page('c313_2024_main_0135','doc_ocs_313_2024',pages([17])).
contract_source_unit('doc_ocs_313_2024',136,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
contract_source_location('doc_ocs_313_2024',136,[17]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0136','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','As partes assumem o compromisso de proteger os direitos fundamentais de liberdade e de privacidade, relativos ao tratamento de dados pessoais, nos meios físicos e digitais, devendo, para tanto, adotar medidas de boa governança sob o aspecto técnico, jurídico e administrativo, inclusive de segurança, e observar que:').
clause_of('c313_2024_main_0136','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0136','doc_ocs_313_2024',paragraphs([136])).
contract_provenance_page('c313_2024_main_0136','doc_ocs_313_2024',pages([17])).
contract_source_unit('doc_ocs_313_2024',137,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
contract_source_location('doc_ocs_313_2024',137,[17]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0137','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','I.Eventual tratamento de dados pessoais em razão do presente Contrato deverá ser realizado conforme os parâmetros previstos na legislação, especialmente na Lei n° 13.709/2018 – Lei Geral de Proteção de Dados Pessoais - LGPD, dentro de propósitos legítimos, específicos, explícitos e informados ao titular;').
clause_of('c313_2024_main_0137','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0137','doc_ocs_313_2024',paragraphs([137])).
contract_provenance_page('c313_2024_main_0137','doc_ocs_313_2024',pages([17])).
contract_source_unit('doc_ocs_313_2024',138,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
contract_source_location('doc_ocs_313_2024',138,[17]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0138','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','II.O tratamento será limitado às atividades necessárias ao atingimento das finalidades contratuais e, caso seja necessário, ao cumprimento de suas obrigações legais ou regulatórias, sejam de ordem principal ou acessória, observando-se que, em caso de necessidade de coleta de dados pessoais diretamente pelo CONTRATADO, esta será realizada mediante prévia aprovação do BNDES, responsabilizando-se o CONTRATADO por obter o consentimento dos titulares, salvo nos casos em que a legislação dispense tal medida;').
clause_of('c313_2024_main_0138','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0138','doc_ocs_313_2024',paragraphs([138])).
contract_provenance_page('c313_2024_main_0138','doc_ocs_313_2024',pages([17])).
contract_source_unit('doc_ocs_313_2024',139,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
contract_source_location('doc_ocs_313_2024',139,[17]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0139','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','III.O CONTRATADO deverá seguir as instruções recebidas do BNDES em relação ao tratamento de dados pessoais;').
clause_of('c313_2024_main_0139','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0139','doc_ocs_313_2024',paragraphs([139])).
contract_provenance_page('c313_2024_main_0139','doc_ocs_313_2024',pages([17])).
contract_source_unit('doc_ocs_313_2024',140,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
contract_source_location('doc_ocs_313_2024',140,[17]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0140','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IV.No caso de tratamento de dados pessoais realizado pelo CONTRATADO para cumprimento de suas obrigações legais ou para atendimento de suas próprias finalidades, o BNDES não será considerado “Controlador de Dados Pessoais” e, sim, o CONTRATADO;').
clause_of('c313_2024_main_0140','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0140','doc_ocs_313_2024',paragraphs([140])).
contract_provenance_page('c313_2024_main_0140','doc_ocs_313_2024',pages([17])).
contract_source_unit('doc_ocs_313_2024',141,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
contract_source_location('doc_ocs_313_2024',141,[18]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0141','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','V.Os dados coletados somente poderão ser utilizados pelas partes, seus representantes, empregados e prestadores de serviços diretamente alocados na execução contratual, sendo que, em hipótese alguma, poderão ser compartilhados ou utilizados para outros fins, sem a prévia autorização do BNDES, ou caso haja alguma ordem judicial, observando-se as medidas legalmente previstas para tanto;').
clause_of('c313_2024_main_0141','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0141','doc_ocs_313_2024',paragraphs([141])).
contract_provenance_page('c313_2024_main_0141','doc_ocs_313_2024',pages([18])).
contract_source_unit('doc_ocs_313_2024',142,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
contract_source_location('doc_ocs_313_2024',142,[18]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0142','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VI.O CONTRATADO deve manter a confidencialidade dos dados pessoais obtidos em razão do presente contrato, devendo adotar as medidas técnicas e administrativas adequadas e necessárias, visando assegurar a proteção dos dados, nos termos do artigo 46 da LGPD, de modo a garantir um nível apropriado de segurança e a prevenção e mitigação de eventuais riscos;').
clause_of('c313_2024_main_0142','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0142','doc_ocs_313_2024',paragraphs([142])).
contract_provenance_page('c313_2024_main_0142','doc_ocs_313_2024',pages([18])).
contract_source_unit('doc_ocs_313_2024',143,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
contract_source_location('doc_ocs_313_2024',143,[18]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0143','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VII.Os dados deverão ser armazenados de maneira segura pelo CONTRATADO, que utilizará recursos de segurança da informação e tecnologia adequados, inclusive quanto a mecanismos de detecção e prevenção de ataques cibernéticos e incidentes de segurança da informação.').
clause_of('c313_2024_main_0143','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0143','doc_ocs_313_2024',paragraphs([143])).
contract_provenance_page('c313_2024_main_0143','doc_ocs_313_2024',pages([18])).
contract_source_unit('doc_ocs_313_2024',144,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
contract_source_location('doc_ocs_313_2024',144,[18]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0144','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','VIII.O CONTRATADO dará conhecimento formal para seus empregados e/ou prestadores de serviço acerca das disposições previstas nesta Cláusula e na Cláusula de Sigilo das Informações, responsabilizando-se por eventual uso indevido dos dados pessoais, bem como por quaisquer falhas nos sistemas por ela empregados para o tratamento dos dados.').
clause_of('c313_2024_main_0144','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0144','doc_ocs_313_2024',paragraphs([144])).
contract_provenance_page('c313_2024_main_0144','doc_ocs_313_2024',pages([18])).
contract_source_unit('doc_ocs_313_2024',145,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
contract_source_location('doc_ocs_313_2024',145,[18]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0145','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','IX.O BNDES possui direito de regresso em face do CONTRATADO em razão de eventuais danos causados por este em decorrência do descumprimento das responsabilidades e obrigações previstas no âmbito deste contrato e da Lei Geral de Proteção de Dados Pessoais;').
clause_of('c313_2024_main_0145','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0145','doc_ocs_313_2024',paragraphs([145])).
contract_provenance_page('c313_2024_main_0145','doc_ocs_313_2024',pages([18])).
contract_source_unit('doc_ocs_313_2024',146,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
contract_source_location('doc_ocs_313_2024',146,[18]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0146','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','X.O CONTRATADO deverá disponibilizar ao titular do dado um canal ou sistema em que seja garantida consulta facilitada e gratuita sobre a forma, a duração do tratamento e a integralidade de seus dados pessoais.').
clause_of('c313_2024_main_0146','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0146','doc_ocs_313_2024',paragraphs([146])).
contract_provenance_page('c313_2024_main_0146','doc_ocs_313_2024',pages([18])).
contract_source_unit('doc_ocs_313_2024',147,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
contract_source_location('doc_ocs_313_2024',147,[18]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0147','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XI.O CONTRATADO deverá informar imediatamente ao BNDES todas as solicitações recebidas em razão do exercício dos direitos pelo titular dos dados relacionados a este Contrato, seguindo as orientações fixadas pelo BNDES e pela legislação em vigor para o adequado endereçamento das demandas.').
clause_of('c313_2024_main_0147','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0147','doc_ocs_313_2024',paragraphs([147])).
contract_provenance_page('c313_2024_main_0147','doc_ocs_313_2024',pages([18])).
contract_source_unit('doc_ocs_313_2024',148,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
contract_source_location('doc_ocs_313_2024',148,[19]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0148','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XII.O CONTRATADO deverá manter registro de todas as operações de tratamento de dados pessoais que realizar no âmbito do Contrato disponibilizando, sempre que solicitado pelo BNDES, as informações necessárias à produção do Relatório de Impacto de Dados Pessoais, disposto no artigo 5º, XVII, da Lei Geral de Proteção de Dados Pessoais.').
clause_of('c313_2024_main_0148','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0148','doc_ocs_313_2024',paragraphs([148])).
contract_provenance_page('c313_2024_main_0148','doc_ocs_313_2024',pages([19])).
contract_source_unit('doc_ocs_313_2024',149,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
contract_source_location('doc_ocs_313_2024',149,[19]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0149','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIII.Qualquer incidente ao qual o CONTRATADO tiver dado causa e que implique em violação ou risco de violação ou vazamento de dados pessoais deverá ser prontamente comunicado ao BNDES, informando-se também todas as providências adotadas e os dados pessoais eventualmente afetados, cabendo ao CONTRATADO disponibilizar as informações e documentos solicitados e colaborar com qualquer investigação ou auditoria que venha a ser realizada.').
clause_of('c313_2024_main_0149','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0149','doc_ocs_313_2024',paragraphs([149])).
contract_provenance_page('c313_2024_main_0149','doc_ocs_313_2024',pages([19])).
contract_source_unit('doc_ocs_313_2024',150,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_313_2024',150,[19]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0150','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS','XIV.Ao final da vigência do Contrato, o CONTRATADO deverá eliminar de sua base de informações todo e qualquer dado pessoal que tenha tido acesso em razão da execução do objeto contratado, salvo quando tenha que manter a informação para o cumprimento de obrigação legal.').
clause_of('c313_2024_main_0150','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0150','doc_ocs_313_2024',paragraphs([150])).
contract_provenance_page('c313_2024_main_0150','doc_ocs_313_2024',pages([19])).
contract_source_unit('doc_ocs_313_2024',151,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
contract_source_location('doc_ocs_313_2024',151,[19]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0151','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Primeiro','As Partes reconhecem que, se durante a execução do Contrato armazenarem, coletarem, tratarem ou de qualquer outra forma processarem dados pessoais, no sentido dado pela legislação vigente aplicável, o BNDES será considerado “Controlador de Dados”, e o CONTRATADO “Operador” ou “Processador de Dados”, salvo nas situações expressas em contrário nesse Contrato. Contudo, caso o CONTRATADO descumpra as obrigações prevista na legislação de proteção de dados ou as instruções do BNDES, será equiparado a “Controlador de Dados”, inclusive para fins de sua responsabilização por eventuais danos causados.').
clause_of('c313_2024_main_0151','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0151','doc_ocs_313_2024',paragraphs([151])).
contract_provenance_page('c313_2024_main_0151','doc_ocs_313_2024',pages([19])).
contract_source_unit('doc_ocs_313_2024',152,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
contract_source_location('doc_ocs_313_2024',152,[19]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0152','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Segundo','Cada uma das Partes será controladora independente, para os fins desse CONTRATO, cabendo definir individualmente as bases legais apropriadas e diretrizes para as operações de tratamento, em relação aos seguintes dados pessoais: (i) que vierem a coletar diretamente junto aos respectivos titulares, desde que essa operação de tratamento se dê com base em suas próprias decisões; (ii) oriundos de suas próprias bases de dados; e (iii) relativos ao seu corpo de colaboradores, funcionários e/ou prepostos envolvidos para a regular execução deste Contrato.').
clause_of('c313_2024_main_0152','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0152','doc_ocs_313_2024',paragraphs([152])).
contract_provenance_page('c313_2024_main_0152','doc_ocs_313_2024',pages([19])).
contract_source_unit('doc_ocs_313_2024',153,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
contract_source_location('doc_ocs_313_2024',153,[20]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0153','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Terceiro','Caso o CONTRATADO disponibilize dados de terceiros, além das obrigações no caput desta Cláusula, deve se responsabilizar por eventuais danos que o BNDES venha a sofrer em decorrência de uso indevido de dados pessoais por parte do CONTRATADO, sempre que ficar comprovado que houve falha de segurança técnica e administrativa, descumprimento de regras previstas na legislação de proteção à privacidade e dados pessoais, e das orientações do BNDES, sem prejuízo das penalidades deste Contrato.').
clause_of('c313_2024_main_0153','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0153','doc_ocs_313_2024',paragraphs([153])).
contract_provenance_page('c313_2024_main_0153','doc_ocs_313_2024',pages([20])).
contract_source_unit('doc_ocs_313_2024',154,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
contract_source_location('doc_ocs_313_2024',154,[20]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0154','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quarto','A assinatura deste Contrato importa na manifestação de inequívoco consentimento do titular, seja ele pessoa física direta ou indiretamente relacionada ao CONTRATADO, inclusive sócios, representantes legais, empregados, contratados e/ou terceirizados, quando for o caso, dos dados pessoais que tenham se tornados públicos como condição para participação na licitação e para contratação, para tratamento pelo BNDES, na forma da Lei nº 13.709/2018. Poderão ser solicitados pelo BNDES dados pessoais adicionais a fim de viabilizar o cumprimento de obrigação legal.').
clause_of('c313_2024_main_0154','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0154','doc_ocs_313_2024',paragraphs([154])).
contract_provenance_page('c313_2024_main_0154','doc_ocs_313_2024',pages([20])).
contract_source_unit('doc_ocs_313_2024',155,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
contract_source_location('doc_ocs_313_2024',155,[20]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0155','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Quinto','Os representantes legais signatários do presente autorizam a divulgação dos dados pessoais expressamente contidos nos documentos decorrentes do procedimento de licitação, tais como nome, CPF, e-mail, telefone e cargo, para fins de publicidade das contratações administrativas no site institucional do BNDES e em cumprimento à Lei nº 12.527/ 2011 (Lei de Acesso à Informação).').
clause_of('c313_2024_main_0155','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0155','doc_ocs_313_2024',paragraphs([155])).
contract_provenance_page('c313_2024_main_0155','doc_ocs_313_2024',pages([20])).
contract_source_unit('doc_ocs_313_2024',156,'CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
contract_source_location('doc_ocs_313_2024',156,[20]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0156','CLÁUSULA DÉCIMA QUARTA – ACESSO E PROTEÇÃO DE DADOS PESSOAIS / Parágrafo Sexto','As partes comprometem-se a coletar o consentimento, quando necessário, conforme previsto na Lei nº 13.709/2018 (Lei Geral de Proteção de Dados Pessoais - LGPD), bem como informar aos titulares dos dados pessoais mencionados no presente instrumento, para as finalidades descritas no parágrafo acima.').
clause_of('c313_2024_main_0156','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0156','doc_ocs_313_2024',paragraphs([156])).
contract_provenance_page('c313_2024_main_0156','doc_ocs_313_2024',pages([20])).
contract_source_unit('doc_ocs_313_2024',157,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
contract_source_location('doc_ocs_313_2024',157,[20]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0157','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES','Além de outras obrigações estipuladas neste Instrumento, em seus anexos ou nas leis vigentes, particularmente na Lei nº 13.303/2016, ou que entrarem em vigor, constituem obrigações do BNDES:').
clause_of('c313_2024_main_0157','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0157','doc_ocs_313_2024',paragraphs([157])).
contract_provenance_page('c313_2024_main_0157','doc_ocs_313_2024',pages([20])).
contract_source_unit('doc_ocs_313_2024',158,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
contract_source_location('doc_ocs_313_2024',158,[20]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0158','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / I.','I. realizar os pagamentos devidos ao CONTRATADO, nas condições estabelecidas neste Contrato;').
clause_of('c313_2024_main_0158','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0158','doc_ocs_313_2024',paragraphs([158])).
contract_provenance_page('c313_2024_main_0158','doc_ocs_313_2024',pages([20])).
contract_source_unit('doc_ocs_313_2024',159,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, David da Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
contract_source_location('doc_ocs_313_2024',159,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0159','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, David da Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c313_2024_main_0159','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0159','doc_ocs_313_2024',paragraphs([159])).
contract_provenance_page('c313_2024_main_0159','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',160,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
contract_source_location('doc_ocs_313_2024',160,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0160','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / III.','III. designar, como substituto do Gestor do Contrato, para atuar em sua eventual ausência, quem o estiver substituindo na função;').
clause_of('c313_2024_main_0160','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0160','doc_ocs_313_2024',paragraphs([160])).
contract_provenance_page('c313_2024_main_0160','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',161,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
contract_source_location('doc_ocs_313_2024',161,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0161','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IV.','IV. alterar, quando conveniente, o Gestor do Contrato e/ou o seu substituto, por outro profissional, mediante comunicação escrita ao CONTRATADO;').
clause_of('c313_2024_main_0161','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0161','doc_ocs_313_2024',paragraphs([161])).
contract_provenance_page('c313_2024_main_0161','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',162,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
contract_source_location('doc_ocs_313_2024',162,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0162','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / V.','V. designar o Fiscal do Contrato que auxiliará o Gestor do Contrato no acompanhamento, na fiscalização e na avaliação da execução do objeto;').
clause_of('c313_2024_main_0162','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0162','doc_ocs_313_2024',paragraphs([162])).
contract_provenance_page('c313_2024_main_0162','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',163,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
contract_source_location('doc_ocs_313_2024',163,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0163','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VI.','VI. designar a Comissão de Recebimento, a quem caberá o recebimento do objeto, em conjunto com o Gestor do Contrato;').
clause_of('c313_2024_main_0163','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0163','doc_ocs_313_2024',paragraphs([163])).
contract_provenance_page('c313_2024_main_0163','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',164,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
contract_source_location('doc_ocs_313_2024',164,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0164','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VII.','VII. fornecer ao CONTRATADO, quando solicitado ao Gestor do Contrato, acesso ao Código de Ética do Sistema BNDES, da Política Corporativa de Integridade do Sistema BNDES e da Política Corporativa de Segurança da Informação do BNDES;').
clause_of('c313_2024_main_0164','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0164','doc_ocs_313_2024',paragraphs([164])).
contract_provenance_page('c313_2024_main_0164','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',165,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
contract_source_location('doc_ocs_313_2024',165,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0165','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / VIII.','VIII. colocar à disposição do CONTRATADO todas as informações necessárias à perfeita execução dos serviços objeto deste Contrato; e').
clause_of('c313_2024_main_0165','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0165','doc_ocs_313_2024',paragraphs([165])).
contract_provenance_page('c313_2024_main_0165','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',166,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
contract_source_location('doc_ocs_313_2024',166,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0166','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / IX.','IX. comunicar ao CONTRATADO, por escrito:').
clause_of('c313_2024_main_0166','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0166','doc_ocs_313_2024',paragraphs([166])).
contract_provenance_page('c313_2024_main_0166','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',167,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
contract_source_location('doc_ocs_313_2024',167,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0167','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / a)','a) quaisquer instruções ou procedimentos sobre assuntos relacionados ao Contrato;').
clause_of('c313_2024_main_0167','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0167','doc_ocs_313_2024',paragraphs([167])).
contract_provenance_page('c313_2024_main_0167','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',168,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
contract_source_location('doc_ocs_313_2024',168,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0168','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / b)','b) a abertura de procedimento administrativo para a apuração de condutas irregulares do CONTRATADO, concedendo-lhe prazo para defesa; e').
clause_of('c313_2024_main_0168','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0168','doc_ocs_313_2024',paragraphs([168])).
contract_provenance_page('c313_2024_main_0168','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',169,'CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
contract_source_location('doc_ocs_313_2024',169,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0169','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / c)','c) a aplicação de eventual penalidade, nos termos deste Contrato.').
clause_of('c313_2024_main_0169','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0169','doc_ocs_313_2024',paragraphs([169])).
contract_provenance_page('c313_2024_main_0169','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',170,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
contract_source_location('doc_ocs_313_2024',170,[21]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0170','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA','DIVERSIDADE O CONTRATADO deverá comprovar, sempre que solicitado pelo BNDES, a inexistência de decisão administrativa final sancionadora, exarada por autoridade ou órgão competente, em razão da prática de atos, pelo próprio CONTRATADO ou dirigentes, administradores ou sócios majoritários, que importem em discriminação de raça ou gênero, exploração irregular, ilegal ou criminosa do trabalho infantil ou prática relacionada ao trabalho em condições análogas à escravidão, e de sentença condenatória transitada em julgado, proferida em decorrência dos referidos atos, e, se for o caso, de outros que caracterizem assédio moral ou sexual e importem em crime contra o meio ambiente.').
clause_of('c313_2024_main_0170','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0170','doc_ocs_313_2024',paragraphs([170])).
contract_provenance_page('c313_2024_main_0170','doc_ocs_313_2024',pages([21])).
contract_source_unit('doc_ocs_313_2024',171,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
contract_source_location('doc_ocs_313_2024',171,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0171','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Primeiro','Na hipótese de ter havido decisão administrativa e/ou sentença condenatória, nos termos referidos no caput desta Cláusula, a execução do objeto contratual poderá ser suspensa pelo BNDES até a comprovação do cumprimento da reparação imposta ou da reabilitação do CONTRATADO ou de seus dirigentes, conforme o caso.').
clause_of('c313_2024_main_0171','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0171','doc_ocs_313_2024',paragraphs([171])).
contract_provenance_page('c313_2024_main_0171','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',172,'CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
contract_source_location('doc_ocs_313_2024',172,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0172','CLÁUSULA DÉCIMA SEXTA – EQUIDADE DE GÊNERO E VALORIZAÇÃO DA / Parágrafo Segundo','A comprovação a que se refere o caput desta Cláusula será realizada por meio de declaração, sem prejuízo da verificação do sistema informativo interno do BNDES – Sistema de Gerenciamento do Cadastro de Entidades (N02), acerca da inexistência de sanção em face do CONTRATADO e/ou de seus dirigentes, administradores ou sócios majoritários que impeça a contratação.').
clause_of('c313_2024_main_0172','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0172','doc_ocs_313_2024',paragraphs([172])).
contract_provenance_page('c313_2024_main_0172','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',173,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
contract_source_location('doc_ocs_313_2024',173,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0173','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO,','SUCESSÃO CONTRATUAL E SUBCONTRATAÇÃO É vedada a cessão deste Contrato, total ou parcialmente, ou de qualquer crédito dele decorrente, bem como a emissão, por parte do CONTRATADO, de qualquer título de crédito em razão do mesmo.').
clause_of('c313_2024_main_0173','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0173','doc_ocs_313_2024',paragraphs([173])).
contract_provenance_page('c313_2024_main_0173','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',174,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
contract_source_location('doc_ocs_313_2024',174,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0174','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro','É admitida a sucessão contratual nas hipóteses em que o CONTRATADO realizar as operações societárias de fusão, cisão ou incorporação, condicionada aos seguintes requisitos:').
clause_of('c313_2024_main_0174','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0174','doc_ocs_313_2024',paragraphs([174])).
contract_provenance_page('c313_2024_main_0174','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',175,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
contract_source_location('doc_ocs_313_2024',175,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0175','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / I.','I. aquiescência prévia do BNDES, que analisará eventuais riscos ou prejuízos decorrentes de tal alteração contratual; e').
clause_of('c313_2024_main_0175','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0175','doc_ocs_313_2024',paragraphs([175])).
contract_provenance_page('c313_2024_main_0175','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',176,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
contract_source_location('doc_ocs_313_2024',176,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0176','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Primeiro / II.','II. manutenção de todas as condições contratuais e requisitos de habilitação originais.').
clause_of('c313_2024_main_0176','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0176','doc_ocs_313_2024',paragraphs([176])).
contract_provenance_page('c313_2024_main_0176','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',177,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
contract_source_location('doc_ocs_313_2024',177,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0177','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Segundo','Caso ocorra a sucessão contratual admitida no Parágrafo anterior, o sucessor assumirá integralmente a posição do sucedido, passando a ser responsável pela execução do presente Contrato, fazendo jus, por conseguinte, ao recebimento dos créditos dele decorrentes.').
clause_of('c313_2024_main_0177','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0177','doc_ocs_313_2024',paragraphs([177])).
contract_provenance_page('c313_2024_main_0177','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',178,'CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
contract_source_location('doc_ocs_313_2024',178,[22]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0178','CLÁUSULA DÉCIMA SÉTIMA – CESSÃO DE CONTRATO OU DE CRÉDITO, / Parágrafo Terceiro','É vedada a subcontratação para a execução do objeto deste Contrato.').
clause_of('c313_2024_main_0178','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0178','doc_ocs_313_2024',paragraphs([178])).
contract_provenance_page('c313_2024_main_0178','doc_ocs_313_2024',pages([22])).
contract_source_unit('doc_ocs_313_2024',179,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
contract_source_location('doc_ocs_313_2024',179,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0179','CLÁUSULA DÉCIMA OITAVA – PENALIDADES','Em caso de inexecução total ou parcial do Contrato, inclusive de descumprimento de exigência expressamente formulada pelo BNDES ou de inobservância de qualquer obrigação legal, bem como em caso de mora, sem motivo justificado, o CONTRATADO ficará sujeito às seguintes penalidades:').
clause_of('c313_2024_main_0179','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0179','doc_ocs_313_2024',paragraphs([179])).
contract_provenance_page('c313_2024_main_0179','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',180,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
contract_source_location('doc_ocs_313_2024',180,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0180','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / I.','I. advertência;').
clause_of('c313_2024_main_0180','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0180','doc_ocs_313_2024',paragraphs([180])).
contract_provenance_page('c313_2024_main_0180','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',181,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
contract_source_location('doc_ocs_313_2024',181,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0181','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / II.','II. multa, de acordo com o Anexo I (Termo de Referência); e').
clause_of('c313_2024_main_0181','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0181','doc_ocs_313_2024',paragraphs([181])).
contract_provenance_page('c313_2024_main_0181','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',182,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
contract_source_location('doc_ocs_313_2024',182,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0182','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / III.','III. suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, por prazo não superior a 2 (dois) anos, apurado de acordo com a gravidade da infração.').
clause_of('c313_2024_main_0182','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0182','doc_ocs_313_2024',paragraphs([182])).
contract_provenance_page('c313_2024_main_0182','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',183,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_313_2024',183,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0183','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Primeiro','As penalidades serão aplicadas observadas as normas do Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c313_2024_main_0183','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0183','doc_ocs_313_2024',paragraphs([183])).
contract_provenance_page('c313_2024_main_0183','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',184,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
contract_source_location('doc_ocs_313_2024',184,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0184','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Segundo','Contra a decisão de aplicação de penalidade, o CONTRATADO poderá requerer a reconsideração para a decisão de advertência, ou interpor o recurso cabível para as demais penalidades, na forma e no prazo previstos no Regulamento de Licitações e Contratos do SISTEMA BNDES.').
clause_of('c313_2024_main_0184','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0184','doc_ocs_313_2024',paragraphs([184])).
contract_provenance_page('c313_2024_main_0184','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',185,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
contract_source_location('doc_ocs_313_2024',185,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0185','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Terceiro','A imposição de penalidade prevista nesta Cláusula não impede a extinção do Contrato pelo BNDES, nos termos da legislação aplicável e da Cláusula de Extinção do Contrato.').
clause_of('c313_2024_main_0185','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0185','doc_ocs_313_2024',paragraphs([185])).
contract_provenance_page('c313_2024_main_0185','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',186,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
contract_source_location('doc_ocs_313_2024',186,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0186','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quarto','A multa poderá ser aplicada juntamente com as demais penalidades.').
clause_of('c313_2024_main_0186','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0186','doc_ocs_313_2024',paragraphs([186])).
contract_provenance_page('c313_2024_main_0186','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',187,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
contract_source_location('doc_ocs_313_2024',187,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0187','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Quinto','A multa aplicada ao CONTRATADO e os prejuízos causados ao BNDES serão deduzidos de quaisquer créditos a ele devidos, assim como da garantia prestada, ressalvada a possibilidade de cobrança judicial da diferença eventualmente não coberta pelos mencionados créditos.').
clause_of('c313_2024_main_0187','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0187','doc_ocs_313_2024',paragraphs([187])).
contract_provenance_page('c313_2024_main_0187','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',188,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
contract_source_location('doc_ocs_313_2024',188,[23]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0188','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sexto','No caso de atos lesivos à Administração Pública, nacional ou estrangeira, observar-se- ão os termos da Lei nº 12.846/2013.').
clause_of('c313_2024_main_0188','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0188','doc_ocs_313_2024',paragraphs([188])).
contract_provenance_page('c313_2024_main_0188','doc_ocs_313_2024',pages([23])).
contract_source_unit('doc_ocs_313_2024',189,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
contract_source_location('doc_ocs_313_2024',189,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0189','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Sétimo','A celebração de Termo de Ajustamento de Conduta prevista no Regulamento de Licitações e Contratos do Sistema BNDES não importa em renúncia às penalidades prevista neste Contrato e no Anexo I (Termo de Referência).').
clause_of('c313_2024_main_0189','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0189','doc_ocs_313_2024',paragraphs([189])).
contract_provenance_page('c313_2024_main_0189','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',190,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
contract_source_location('doc_ocs_313_2024',190,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0190','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo','A sanção prevista no inciso III desta Cláusula também poderá ser aplicada às sociedades ou profissionais que:').
clause_of('c313_2024_main_0190','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0190','doc_ocs_313_2024',paragraphs([190])).
contract_provenance_page('c313_2024_main_0190','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',191,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
contract_source_location('doc_ocs_313_2024',191,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0191','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / I.','I. tenham sofrido condenação definitiva por praticarem, por meios dolosos, fraude fiscal no recolhimento de quaisquer tributos;').
clause_of('c313_2024_main_0191','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0191','doc_ocs_313_2024',paragraphs([191])).
contract_provenance_page('c313_2024_main_0191','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',192,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
contract_source_location('doc_ocs_313_2024',192,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0192','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / II.','II. tenham praticado atos ilícitos visando frustrar os objetivos da licitação;').
clause_of('c313_2024_main_0192','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0192','doc_ocs_313_2024',paragraphs([192])).
contract_provenance_page('c313_2024_main_0192','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',193,'CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
contract_source_location('doc_ocs_313_2024',193,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0193','CLÁUSULA DÉCIMA OITAVA – PENALIDADES / Parágrafo Oitavo / III.','III. demonstrem não possuir idoneidade para contratar com o BNDES em virtude de atos ilícitos praticados.').
clause_of('c313_2024_main_0193','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0193','doc_ocs_313_2024',paragraphs([193])).
contract_provenance_page('c313_2024_main_0193','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',194,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
contract_source_location('doc_ocs_313_2024',194,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0194','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS','O presente Contrato poderá ser alterado, por acordo entre as partes, nas hipóteses disciplinadas no art. 81 da Lei nº 13.303/2016, entre outras legal ou contratualmente previstas, observando-se que:').
clause_of('c313_2024_main_0194','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0194','doc_ocs_313_2024',paragraphs([194])).
contract_provenance_page('c313_2024_main_0194','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',195,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
contract_source_location('doc_ocs_313_2024',195,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0195','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / I.','I. as alterações devem preservar o equilíbrio econômico-financeiro do Contrato; e').
clause_of('c313_2024_main_0195','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0195','doc_ocs_313_2024',paragraphs([195])).
contract_provenance_page('c313_2024_main_0195','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',196,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
contract_source_location('doc_ocs_313_2024',196,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0196','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / II.','II. é vedada a modificação contratual que desnature o objeto da contratação ou afete as condições essenciais previstas no Termo de Referência (Anexo I deste Contrato).').
clause_of('c313_2024_main_0196','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0196','doc_ocs_313_2024',paragraphs([196])).
contract_provenance_page('c313_2024_main_0196','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',197,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
contract_source_location('doc_ocs_313_2024',197,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0197','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Primeiro','Em atenção aos princípios que regem as relações contratuais, nas hipóteses em que for imprescindível a alteração deste Contrato para viabilizar sua plena execução, conforme demonstrado em processo administrativo, não caberá a recusa das partes à respectiva formalização, salvo em caso de justo motivo, devidamente comprovado pela parte que o alegar.').
clause_of('c313_2024_main_0197','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0197','doc_ocs_313_2024',paragraphs([197])).
contract_provenance_page('c313_2024_main_0197','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',198,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
contract_source_location('doc_ocs_313_2024',198,[24]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0198','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Segundo','A parte que, injustificadamente, se recusar a promover a alteração contratual indicada no Parágrafo anterior, deverá responder pelos danos eventualmente causados, sem prejuízo das demais consequências previstas neste Instrumento e na legislação vigente.').
clause_of('c313_2024_main_0198','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0198','doc_ocs_313_2024',paragraphs([198])).
contract_provenance_page('c313_2024_main_0198','doc_ocs_313_2024',pages([24])).
contract_source_unit('doc_ocs_313_2024',199,'CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
contract_source_location('doc_ocs_313_2024',199,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0199','CLÁUSULA DÉCIMA NONA – ALTERAÇÕES CONTRATUAIS / Parágrafo Terceiro','As alterações contratuais serão formalizadas mediante instrumento aditivo, ressalvadas as hipóteses legais que admitem a alteração por apostilamento, os ajustes necessários à eventual correção de erros materiais ou à alteração de dados acessórios do Contrato e alterações de preços decorrentes decorrente de reajuste, repactuação ou revisão de preços causada por alterações na legislação tributária, que poderão ser celebrados por meio epistolar.').
clause_of('c313_2024_main_0199','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0199','doc_ocs_313_2024',paragraphs([199])).
contract_provenance_page('c313_2024_main_0199','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',200,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
contract_source_location('doc_ocs_313_2024',200,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0200','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO','O presente Contrato poderá ser extinto de acordo com as hipóteses previstas na legislação, e ainda:').
clause_of('c313_2024_main_0200','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0200','doc_ocs_313_2024',paragraphs([200])).
contract_provenance_page('c313_2024_main_0200','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',201,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
contract_source_location('doc_ocs_313_2024',201,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0201','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / I.','I. consensualmente, formalizada em autorização escrita e fundamentada do BNDES, mediante aviso prévio por escrito, com antecedência mínima de 90 (noventa) dias ou de prazo menor a ser negociado pelas partes à época da rescisão;').
clause_of('c313_2024_main_0201','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0201','doc_ocs_313_2024',paragraphs([201])).
contract_provenance_page('c313_2024_main_0201','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',202,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
contract_source_location('doc_ocs_313_2024',202,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0202','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / II.','II. em razão do inadimplemento total ou parcial de qualquer de suas obrigações, cabendo à parte inocente notificar a outra por escrito, assinalando-lhe prazo razoável para o cumprimento das obrigações, quando o mesmo não for previamente fixado neste instrumento ou em seus anexos;').
clause_of('c313_2024_main_0202','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0202','doc_ocs_313_2024',paragraphs([202])).
contract_provenance_page('c313_2024_main_0202','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',203,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
contract_source_location('doc_ocs_313_2024',203,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0203','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / III.','III. na ausência de liberação, por parte do BNDES, de área, local ou objeto necessário para a sua execução, nos prazos contratuais;').
clause_of('c313_2024_main_0203','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0203','doc_ocs_313_2024',paragraphs([203])).
contract_provenance_page('c313_2024_main_0203','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',204,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
contract_source_location('doc_ocs_313_2024',204,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0204','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IV.','IV. em virtude da suspensão da execução do Contrato, por ordem escrita do BNDES, por prazo superior a 120 (cento e vinte) dias ou ainda por repetidas suspensões que totalizem o mesmo prazo;').
clause_of('c313_2024_main_0204','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0204','doc_ocs_313_2024',paragraphs([204])).
contract_provenance_page('c313_2024_main_0204','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',205,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
contract_source_location('doc_ocs_313_2024',205,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0205','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / V.','V. quando for decretada a falência do CONTRATADO;').
clause_of('c313_2024_main_0205','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0205','doc_ocs_313_2024',paragraphs([205])).
contract_provenance_page('c313_2024_main_0205','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',206,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
contract_source_location('doc_ocs_313_2024',206,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0206','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VI.','VI. caso o CONTRATADO perca uma das condições de habilitação exigidas quando da contratação;').
clause_of('c313_2024_main_0206','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0206','doc_ocs_313_2024',paragraphs([206])).
contract_provenance_page('c313_2024_main_0206','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',207,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
contract_source_location('doc_ocs_313_2024',207,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0207','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VII.','VII. na hipótese de descumprimento do previsto na Cláusula de Cessão de Contrato ou de Crédito, Sucessão Contratual e Subcontratação;').
clause_of('c313_2024_main_0207','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0207','doc_ocs_313_2024',paragraphs([207])).
contract_provenance_page('c313_2024_main_0207','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',208,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
contract_source_location('doc_ocs_313_2024',208,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0208','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / VIII.','VIII. caso o CONTRATADO seja declarada inidônea pela União, por Estado ou pelo Distrito Federal;').
clause_of('c313_2024_main_0208','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0208','doc_ocs_313_2024',paragraphs([208])).
contract_provenance_page('c313_2024_main_0208','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',209,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
contract_source_location('doc_ocs_313_2024',209,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0209','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / IX.','IX. em função da suspensão do direito de o CONTRATADO licitar ou contratar com o BNDES;').
clause_of('c313_2024_main_0209','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0209','doc_ocs_313_2024',paragraphs([209])).
contract_provenance_page('c313_2024_main_0209','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',210,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
contract_source_location('doc_ocs_313_2024',210,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0210','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / X.','X. na hipótese de caracterização de ato lesivo à Administração Pública, nos termos da Lei nº 12.846/2013, cometido pelo CONTRATADO no processo de contratação ou por ocasião da execução contratual;').
clause_of('c313_2024_main_0210','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0210','doc_ocs_313_2024',paragraphs([210])).
contract_provenance_page('c313_2024_main_0210','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',211,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
contract_source_location('doc_ocs_313_2024',211,[25]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0211','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XI.','XI. em razão da dissolução do CONTRATADO;').
clause_of('c313_2024_main_0211','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0211','doc_ocs_313_2024',paragraphs([211])).
contract_provenance_page('c313_2024_main_0211','doc_ocs_313_2024',pages([25])).
contract_source_unit('doc_ocs_313_2024',212,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
contract_source_location('doc_ocs_313_2024',212,[26]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0212','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / XII.','XII. quando da ocorrência de caso fortuito ou de força maior, regularmente comprovado, impeditivo da execução do Contrato.').
clause_of('c313_2024_main_0212','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0212','doc_ocs_313_2024',paragraphs([212])).
contract_provenance_page('c313_2024_main_0212','doc_ocs_313_2024',pages([26])).
contract_source_unit('doc_ocs_313_2024',213,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
contract_source_location('doc_ocs_313_2024',213,[26]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0213','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Primeiro','Caracteriza inadimplemento das obrigações de pagamento pecuniário do presente Contrato, a mora superior a 90 (noventa) dias.').
clause_of('c313_2024_main_0213','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0213','doc_ocs_313_2024',paragraphs([213])).
contract_provenance_page('c313_2024_main_0213','doc_ocs_313_2024',pages([26])).
contract_source_unit('doc_ocs_313_2024',214,'CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
contract_source_location('doc_ocs_313_2024',214,[26]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0214','CLÁUSULA VIGÉSIMA – EXTINÇÃO DO CONTRATO / Parágrafo Segundo','Os casos de extinção contratual convencionados no caput desta Cláusula deverão ser precedidos de notificação escrita à outra parte do Contrato, e de oportunidade de defesa, dispensada a necessidade de interpelação judicial.').
clause_of('c313_2024_main_0214','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0214','doc_ocs_313_2024',paragraphs([214])).
contract_provenance_page('c313_2024_main_0214','doc_ocs_313_2024',pages([26])).
contract_source_unit('doc_ocs_313_2024',215,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
contract_source_location('doc_ocs_313_2024',215,[26]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0215','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS','Este Contrato representa todo o acordo entre as partes com relação ao objeto nele previsto.').
clause_of('c313_2024_main_0215','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0215','doc_ocs_313_2024',paragraphs([215])).
contract_provenance_page('c313_2024_main_0215','doc_ocs_313_2024',pages([26])).
contract_source_unit('doc_ocs_313_2024',216,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 018/2024 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
contract_source_location('doc_ocs_313_2024',216,[26]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0216','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Primeiro','Integram o presente Contrato: Anexo I - Termo de Referência do Pregão Eletrônico nº 018/2024 - BNDES Anexo II - Proposta Anexo III - Matriz de Risco Anexo IV - Termo de Confidencialidade para Representante Legal Anexo V - Minuta de Termo de Confidencialidade para Profissionais').
clause_of('c313_2024_main_0216','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0216','doc_ocs_313_2024',paragraphs([216])).
contract_provenance_page('c313_2024_main_0216','doc_ocs_313_2024',pages([26])).
contract_source_unit('doc_ocs_313_2024',217,'CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
contract_source_location('doc_ocs_313_2024',217,[26]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0217','CLÁUSULA VIGÉSIMA PRIMEIRA – DISPOSIÇÕES FINAIS / Parágrafo Segundo','A omissão ou tolerância quanto à exigência do estrito cumprimento das obrigações contratuais ou ao exercício de prerrogativa decorrente deste Contrato não constituirá renúncia ou novação nem impedirá as partes de exercerem os seus direitos a qualquer tempo.').
clause_of('c313_2024_main_0217','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0217','doc_ocs_313_2024',paragraphs([217])).
contract_provenance_page('c313_2024_main_0217','doc_ocs_313_2024',pages([26])).
contract_source_unit('doc_ocs_313_2024',218,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
contract_source_location('doc_ocs_313_2024',218,[26]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0218','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','É competente o foro da cidade do Rio de Janeiro para solucionar eventuais litígios decorrentes deste Contrato, afastado qualquer outro, por mais privilegiado que seja.').
clause_of('c313_2024_main_0218','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0218','doc_ocs_313_2024',paragraphs([218])).
contract_provenance_page('c313_2024_main_0218','doc_ocs_313_2024',pages([26])).
contract_source_unit('doc_ocs_313_2024',219,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
contract_source_location('doc_ocs_313_2024',219,[27]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0219','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As partes consideram, para todos os efeitos, a data da última assinatura digital como a data de formalização jurídica deste instrumento.').
clause_of('c313_2024_main_0219','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0219','doc_ocs_313_2024',paragraphs([219])).
contract_provenance_page('c313_2024_main_0219','doc_ocs_313_2024',pages([27])).
contract_source_unit('doc_ocs_313_2024',220,'CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ NCT INFORMÁTICA LTDA').
contract_source_location('doc_ocs_313_2024',220,[27]).
contract_clause('contrato_ocs_313_2024','c313_2024_main_0220','CLÁUSULA VIGÉSIMA SEGUNDA – FORO','As folhas deste contrato foram conferidas por Márcio Oliveira da Rocha, advogado do BNDES, por autorização do representante legal que o assina. _____________________________________________________________________ BANCO NACIONAL DE DESENVOLVIMENTO ECONÔMICO E SOCIAL – BNDES _____________________________________________________________________ NCT INFORMÁTICA LTDA').
clause_of('c313_2024_main_0220','contrato_ocs_313_2024').
contract_provenance('c313_2024_main_0220','doc_ocs_313_2024',paragraphs([220])).
contract_provenance_page('c313_2024_main_0220','doc_ocs_313_2024',pages([27])).
et_source_paragraph('et_ocs_313_2024',1,'ANEXO I – TERMO DE REFERÊNCIA').
et_source_item('et_ocs_313_2024',1,'preamble').
et_source_location('et_ocs_313_2024',1,pages([28])).
et_specification('et_ocs_313_2024',1,'fortinet_firewall_support_and_mentoring','documented_item','ANEXO I – TERMO DE REFERÊNCIA').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0001','preamble','ANEXO I – TERMO DE REFERÊNCIA').
clause_of('c313_2024_et_0001','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0001','et_ocs_313_2024',paragraphs([1])).
et_provenance_page('c313_2024_et_0001','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',2,'1. OBJETO').
et_source_item('et_ocs_313_2024',2,'1').
et_source_location('et_ocs_313_2024',2,pages([28])).
et_specification('et_ocs_313_2024',2,'fortinet_firewall_support_and_mentoring','documented_item','1. OBJETO').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0002','1','1. OBJETO').
clause_of('c313_2024_et_0002','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0002','et_ocs_313_2024',paragraphs([2])).
et_provenance_page('c313_2024_et_0002','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',3,'Contratação de serviços de suporte técnico especializado na solução de firewall da marca “Fortinet” em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda.').
et_source_item('et_ocs_313_2024',3,'1').
et_source_location('et_ocs_313_2024',3,pages([28])).
et_specification('et_ocs_313_2024',3,'fortinet_firewall_support_and_mentoring','documented_item','Contratação de serviços de suporte técnico especializado na solução de firewall da marca “Fortinet” em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0003','1','Contratação de serviços de suporte técnico especializado na solução de firewall da marca “Fortinet” em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda.').
clause_of('c313_2024_et_0003','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0003','et_ocs_313_2024',paragraphs([3])).
et_provenance_page('c313_2024_et_0003','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',4,'2. UNIDADES FUNCIONAIS DO BNDES').
et_source_item('et_ocs_313_2024',4,'2').
et_source_location('et_ocs_313_2024',4,pages([28])).
et_specification('et_ocs_313_2024',4,'fortinet_firewall_support_and_mentoring','documented_item','2. UNIDADES FUNCIONAIS DO BNDES').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0004','2','2. UNIDADES FUNCIONAIS DO BNDES').
clause_of('c313_2024_et_0004','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0004','et_ocs_313_2024',paragraphs([4])).
et_provenance_page('c313_2024_et_0004','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',5,'Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
et_source_item('et_ocs_313_2024',5,'2').
et_source_location('et_ocs_313_2024',5,pages([28])).
et_specification('et_ocs_313_2024',5,'fortinet_firewall_support_and_mentoring','documented_item','Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0005','2','Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto).').
clause_of('c313_2024_et_0005','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0005','et_ocs_313_2024',paragraphs([5])).
et_provenance_page('c313_2024_et_0005','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',6,'Unidades Funcionais A. Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 – Centro CEP: 20031-917 - Rio de Janeiro – RJ').
et_source_item('et_ocs_313_2024',6,'2').
et_source_location('et_ocs_313_2024',6,pages([28])).
et_specification('et_ocs_313_2024',6,'fortinet_firewall_support_and_mentoring','documented_item','Unidades Funcionais A. Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 – Centro CEP: 20031-917 - Rio de Janeiro – RJ').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0006','2','Unidades Funcionais A. Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 – Centro CEP: 20031-917 - Rio de Janeiro – RJ').
clause_of('c313_2024_et_0006','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0006','et_ocs_313_2024',paragraphs([6])).
et_provenance_page('c313_2024_et_0006','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',7,'B. Rio de Janeiro (datacenter alternativo) TIVIT Estrada dos Bandeirantes 10.916 – Vargem Pequena CEP: 22783-111 – Rio de Janeiro - RJ').
et_source_item('et_ocs_313_2024',7,'2').
et_source_location('et_ocs_313_2024',7,pages([28])).
et_specification('et_ocs_313_2024',7,'fortinet_firewall_support_and_mentoring','documented_item','B. Rio de Janeiro (datacenter alternativo) TIVIT Estrada dos Bandeirantes 10.916 – Vargem Pequena CEP: 22783-111 – Rio de Janeiro - RJ').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0007','2','B. Rio de Janeiro (datacenter alternativo) TIVIT Estrada dos Bandeirantes 10.916 – Vargem Pequena CEP: 22783-111 – Rio de Janeiro - RJ').
clause_of('c313_2024_et_0007','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0007','et_ocs_313_2024',paragraphs([7])).
et_provenance_page('c313_2024_et_0007','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',8,'C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510 – Vila Nova Conceição CEP: 04543-906 – São Paulo - SP').
et_source_item('et_ocs_313_2024',8,'2').
et_source_location('et_ocs_313_2024',8,pages([28])).
et_specification('et_ocs_313_2024',8,'fortinet_firewall_support_and_mentoring','documented_item','C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510 – Vila Nova Conceição CEP: 04543-906 – São Paulo - SP').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0008','2','C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510 – Vila Nova Conceição CEP: 04543-906 – São Paulo - SP').
clause_of('c313_2024_et_0008','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0008','et_ocs_313_2024',paragraphs([8])).
et_provenance_page('c313_2024_et_0008','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',9,'D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C CEP: 70308-200 – Brasília - DF').
et_source_item('et_ocs_313_2024',9,'2').
et_source_location('et_ocs_313_2024',9,pages([28])).
et_specification('et_ocs_313_2024',9,'fortinet_firewall_support_and_mentoring','documented_item','D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C CEP: 70308-200 – Brasília - DF').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0009','2','D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C CEP: 70308-200 – Brasília - DF').
clause_of('c313_2024_et_0009','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0009','et_ocs_313_2024',paragraphs([9])).
et_provenance_page('c313_2024_et_0009','et_ocs_313_2024',pages([28])).
et_source_paragraph('et_ocs_313_2024',10,'E. Recife DENOR – Departamento Regional Nordeste Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar Rua Padre Carapuceiro 858 – Boa Viagem CEP: 51020-280 – Recife - PE [Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restrico: Ale a data do pubicagdo do Edita').
et_source_item('et_ocs_313_2024',10,'2').
et_source_location('et_ocs_313_2024',10,pages([28,29])).
et_specification('et_ocs_313_2024',10,'fortinet_firewall_support_and_mentoring','documented_item','E. Recife DENOR – Departamento Regional Nordeste Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar Rua Padre Carapuceiro 858 – Boa Viagem CEP: 51020-280 – Recife - PE [Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restrico: Ale a data do pubicagdo do Edita').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0010','2','E. Recife DENOR – Departamento Regional Nordeste Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar Rua Padre Carapuceiro 858 – Boa Viagem CEP: 51020-280 – Recife - PE [Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restrico: Ale a data do pubicagdo do Edita').
clause_of('c313_2024_et_0010','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0010','et_ocs_313_2024',paragraphs([10])).
et_provenance_page('c313_2024_et_0010','et_ocs_313_2024',pages([28,29])).
et_source_paragraph('et_ocs_313_2024',11,'BYBNDES etic co sceso:tnron do Ssura NOES').
et_source_item('et_ocs_313_2024',11,'2').
et_source_location('et_ocs_313_2024',11,pages([29])).
et_specification('et_ocs_313_2024',11,'fortinet_firewall_support_and_mentoring','documented_item','BYBNDES etic co sceso:tnron do Ssura NOES').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0011','2','BYBNDES etic co sceso:tnron do Ssura NOES').
clause_of('c313_2024_et_0011','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0011','et_ocs_313_2024',paragraphs([11])).
et_provenance_page('c313_2024_et_0011','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',12,'2.2. Durante a vigéncia do CONTRATO o BNDES podera mover seus virtual appliances entre as suas unidades sem prejuizo ao servigo de suporte técnico prestado pela CONTRATADA.').
et_source_item('et_ocs_313_2024',12,'2.2').
et_source_location('et_ocs_313_2024',12,pages([29])).
et_specification('et_ocs_313_2024',12,'fortinet_firewall_support_and_mentoring','documented_item','2.2. Durante a vigéncia do CONTRATO o BNDES podera mover seus virtual appliances entre as suas unidades sem prejuizo ao servigo de suporte técnico prestado pela CONTRATADA.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0012','2.2','2.2. Durante a vigéncia do CONTRATO o BNDES podera mover seus virtual appliances entre as suas unidades sem prejuizo ao servigo de suporte técnico prestado pela CONTRATADA.').
clause_of('c313_2024_et_0012','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0012','et_ocs_313_2024',paragraphs([12])).
et_provenance_page('c313_2024_et_0012','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',13,'2.3. Em relagao as localidades listadas no item 2.1, podera haver alteragao de enderego dentro do mesmo municipio na vigéncia do CONTRATO, devendo ser mantidas as obrigagdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES.').
et_source_item('et_ocs_313_2024',13,'2.3').
et_source_location('et_ocs_313_2024',13,pages([29])).
et_specification('et_ocs_313_2024',13,'fortinet_firewall_support_and_mentoring','documented_item','2.3. Em relagao as localidades listadas no item 2.1, podera haver alteragao de enderego dentro do mesmo municipio na vigéncia do CONTRATO, devendo ser mantidas as obrigagdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0013','2.3','2.3. Em relagao as localidades listadas no item 2.1, podera haver alteragao de enderego dentro do mesmo municipio na vigéncia do CONTRATO, devendo ser mantidas as obrigagdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES.').
clause_of('c313_2024_et_0013','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0013','et_ocs_313_2024',paragraphs([13])).
et_provenance_page('c313_2024_et_0013','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',14,'2.4. O BNDES tera o direito de uso perpétuo de todos os softwares integrantes da solugao ofertada com todas as funcionalidades e versées disponiveis quando do término do CONTRATO, mesmo aquelas as quais tenha direito de instalagaéo, mas que ainda nao estejam efetivamente instaladas na infraestrutura do BNDES quando do encerramento do CONTRATO. Seus virtual appliances poderao ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus enderegos.').
et_source_item('et_ocs_313_2024',14,'2.4').
et_source_location('et_ocs_313_2024',14,pages([29])).
et_specification('et_ocs_313_2024',14,'fortinet_firewall_support_and_mentoring','documented_item','2.4. O BNDES tera o direito de uso perpétuo de todos os softwares integrantes da solugao ofertada com todas as funcionalidades e versées disponiveis quando do término do CONTRATO, mesmo aquelas as quais tenha direito de instalagaéo, mas que ainda nao estejam efetivamente instaladas na infraestrutura do BNDES quando do encerramento do CONTRATO. Seus virtual appliances poderao ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus enderegos.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0014','2.4','2.4. O BNDES tera o direito de uso perpétuo de todos os softwares integrantes da solugao ofertada com todas as funcionalidades e versées disponiveis quando do término do CONTRATO, mesmo aquelas as quais tenha direito de instalagaéo, mas que ainda nao estejam efetivamente instaladas na infraestrutura do BNDES quando do encerramento do CONTRATO. Seus virtual appliances poderao ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus enderegos.').
clause_of('c313_2024_et_0014','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0014','et_ocs_313_2024',paragraphs([14])).
et_provenance_page('c313_2024_et_0014','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',15,'3. ATIVOS OBJETO DOS SERVICOS DE SUPORTE, ATUALIZACAO E CORRECAO').
et_source_item('et_ocs_313_2024',15,'3').
et_source_location('et_ocs_313_2024',15,pages([29])).
et_specification('et_ocs_313_2024',15,'fortinet_firewall_support_and_mentoring','documented_item','3. ATIVOS OBJETO DOS SERVICOS DE SUPORTE, ATUALIZACAO E CORRECAO').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0015','3','3. ATIVOS OBJETO DOS SERVICOS DE SUPORTE, ATUALIZACAO E CORRECAO').
clause_of('c313_2024_et_0015','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0015','et_ocs_313_2024',paragraphs([15])).
et_provenance_page('c313_2024_et_0015','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',16,'3.1. Atualmente, o BNDES possui os seguintes virtual appliances da Fortinet e respectivos licenciamentos, que deverao ser cobertos pelos servigos de suporte técnico previstos nestas especificagées técnicas:').
et_source_item('et_ocs_313_2024',16,'3.1').
et_source_location('et_ocs_313_2024',16,pages([29])).
et_specification('et_ocs_313_2024',16,'fortinet_firewall_support_and_mentoring','documented_item','3.1. Atualmente, o BNDES possui os seguintes virtual appliances da Fortinet e respectivos licenciamentos, que deverao ser cobertos pelos servigos de suporte técnico previstos nestas especificagées técnicas:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0016','3.1','3.1. Atualmente, o BNDES possui os seguintes virtual appliances da Fortinet e respectivos licenciamentos, que deverao ser cobertos pelos servigos de suporte técnico previstos nestas especificagées técnicas:').
clause_of('c313_2024_et_0016','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0016','et_ocs_313_2024',paragraphs([16])).
et_provenance_page('c313_2024_et_0016','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',17,'Serial na sku [FortiAnalyzer (FAZI) [FortiAnalyzer VM license for 3 G8/Day and 1,5 TB storage capacity, FAZ-vio000026356_|FLVMS0022237 | FAZ-VIVLBASE_|FortiAnalyzer VM base license for 1 GB/Day and 500 GB storage capacity AZ-vivo000026356 _|FLVMS0022240 | FAZ-VW-GB1__[FortiAnalyzer VM upgrade license for 1 GB/Day and 500 GB storage capacity az-viwooooa26356_|Fuvisoo42se2__[FAZ-VW.G81 _[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity [FortiAnalyzer (FAZ2) [FortiAnalyzer VM license for 3 GB/Day and 1,5 TB storage capacity, FAZ.VMo000026357 _|FLVMS0022238 | FAZ:VM-BASE__|FortiAnalyzer VM base license for 1 G8/Day and 500 GB storage capacity Az-viwooo0026357_|uvisooz2241 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity FAZ.Vio000026357 _|FLVMS0022242 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity').
et_source_item('et_ocs_313_2024',17,'3.1').
et_source_location('et_ocs_313_2024',17,pages([29])).
et_specification('et_ocs_313_2024',17,'fortinet_firewall_support_and_mentoring','documented_item','Serial na sku [FortiAnalyzer (FAZI) [FortiAnalyzer VM license for 3 G8/Day and 1,5 TB storage capacity, FAZ-vio000026356_|FLVMS0022237 | FAZ-VIVLBASE_|FortiAnalyzer VM base license for 1 GB/Day and 500 GB storage capacity AZ-vivo000026356 _|FLVMS0022240 | FAZ-VW-GB1__[FortiAnalyzer VM upgrade license for 1 GB/Day and 500 GB storage capacity az-viwooooa26356_|Fuvisoo42se2__[FAZ-VW.G81 _[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity [FortiAnalyzer (FAZ2) [FortiAnalyzer VM license for 3 GB/Day and 1,5 TB storage capacity, FAZ.VMo000026357 _|FLVMS0022238 | FAZ:VM-BASE__|FortiAnalyzer VM base license for 1 G8/Day and 500 GB storage capacity Az-viwooo0026357_|uvisooz2241 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity FAZ.Vio000026357 _|FLVMS0022242 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0017','3.1','Serial na sku [FortiAnalyzer (FAZI) [FortiAnalyzer VM license for 3 G8/Day and 1,5 TB storage capacity, FAZ-vio000026356_|FLVMS0022237 | FAZ-VIVLBASE_|FortiAnalyzer VM base license for 1 GB/Day and 500 GB storage capacity AZ-vivo000026356 _|FLVMS0022240 | FAZ-VW-GB1__[FortiAnalyzer VM upgrade license for 1 GB/Day and 500 GB storage capacity az-viwooooa26356_|Fuvisoo42se2__[FAZ-VW.G81 _[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity [FortiAnalyzer (FAZ2) [FortiAnalyzer VM license for 3 GB/Day and 1,5 TB storage capacity, FAZ.VMo000026357 _|FLVMS0022238 | FAZ:VM-BASE__|FortiAnalyzer VM base license for 1 G8/Day and 500 GB storage capacity Az-viwooo0026357_|uvisooz2241 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity FAZ.Vio000026357 _|FLVMS0022242 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity').
clause_of('c313_2024_et_0017','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0017','et_ocs_313_2024',paragraphs([17])).
et_provenance_page('c313_2024_et_0017','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',18,'[FortiGate Regionals [FortiGate VM license for NGFW, IPS and SDWAN. FevMo1TM20001957 |FGvVM4713490638 _[FG-VMO1__[FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM FevMorTM20001958 |FcvMa713490639_[FG-VM01__|FortiGate.VM forall supported platforms - 1x vCPU core unlimited RAM FevmorTM20001959 |FevMa713490640_[FG-VM01 | FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM [FortiGate HOM [FortiGate VM license for NGFW, IPS and SDWAN').
et_source_item('et_ocs_313_2024',18,'3.1').
et_source_location('et_ocs_313_2024',18,pages([29])).
et_specification('et_ocs_313_2024',18,'fortinet_firewall_support_and_mentoring','documented_item','[FortiGate Regionals [FortiGate VM license for NGFW, IPS and SDWAN. FevMo1TM20001957 |FGvVM4713490638 _[FG-VMO1__[FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM FevMorTM20001958 |FcvMa713490639_[FG-VM01__|FortiGate.VM forall supported platforms - 1x vCPU core unlimited RAM FevmorTM20001959 |FevMa713490640_[FG-VM01 | FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM [FortiGate HOM [FortiGate VM license for NGFW, IPS and SDWAN').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0018','3.1','[FortiGate Regionals [FortiGate VM license for NGFW, IPS and SDWAN. FevMo1TM20001957 |FGvVM4713490638 _[FG-VMO1__[FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM FevMorTM20001958 |FcvMa713490639_[FG-VM01__|FortiGate.VM forall supported platforms - 1x vCPU core unlimited RAM FevmorTM20001959 |FevMa713490640_[FG-VM01 | FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM [FortiGate HOM [FortiGate VM license for NGFW, IPS and SDWAN').
clause_of('c313_2024_et_0018','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0018','et_ocs_313_2024',paragraphs([18])).
et_provenance_page('c313_2024_et_0018','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',19,'Fevm020000115804 |FGvMa713177372_[FG-VMO2 _[FortiGate-VM forall supported platforms - 2x vCPU core unlimited RAM FGvM020000115804_|FTMTRIALO1962011 | FTVLLIC-TRIAL [Trial SofkToken License').
et_source_item('et_ocs_313_2024',19,'3.1').
et_source_location('et_ocs_313_2024',19,pages([29])).
et_specification('et_ocs_313_2024',19,'fortinet_firewall_support_and_mentoring','documented_item','Fevm020000115804 |FGvMa713177372_[FG-VMO2 _[FortiGate-VM forall supported platforms - 2x vCPU core unlimited RAM FGvM020000115804_|FTMTRIALO1962011 | FTVLLIC-TRIAL [Trial SofkToken License').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0019','3.1','Fevm020000115804 |FGvMa713177372_[FG-VMO2 _[FortiGate-VM forall supported platforms - 2x vCPU core unlimited RAM FGvM020000115804_|FTMTRIALO1962011 | FTVLLIC-TRIAL [Trial SofkToken License').
clause_of('c313_2024_et_0019','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0019','et_ocs_313_2024',paragraphs([19])).
et_provenance_page('c313_2024_et_0019','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',20,'FortiGate PRD [FortiGate VM license for NGFW, IPS and SDWAN FGVM160000117361_|FGVMA713177373 [FG-VMI6 __|FortiGate-VM forall supported platforms - 16 x vCPU core unlimited RAM FGVN160000117361_|FTMTRIALO1972009 [FTV-LIC-TRIAL [Trial SofkToken License').
et_source_item('et_ocs_313_2024',20,'3.1').
et_source_location('et_ocs_313_2024',20,pages([29])).
et_specification('et_ocs_313_2024',20,'fortinet_firewall_support_and_mentoring','documented_item','FortiGate PRD [FortiGate VM license for NGFW, IPS and SDWAN FGVM160000117361_|FGVMA713177373 [FG-VMI6 __|FortiGate-VM forall supported platforms - 16 x vCPU core unlimited RAM FGVN160000117361_|FTMTRIALO1972009 [FTV-LIC-TRIAL [Trial SofkToken License').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0020','3.1','FortiGate PRD [FortiGate VM license for NGFW, IPS and SDWAN FGVM160000117361_|FGVMA713177373 [FG-VMI6 __|FortiGate-VM forall supported platforms - 16 x vCPU core unlimited RAM FGVN160000117361_|FTMTRIALO1972009 [FTV-LIC-TRIAL [Trial SofkToken License').
clause_of('c313_2024_et_0020','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0020','et_ocs_313_2024',paragraphs([20])).
et_provenance_page('c313_2024_et_0020','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',21,'[FGvM160000117370 |FcvMa713177374_|[FG-VMI6___|FortiGate.VM forall supported platforms - 16x vCPU core unlimited RAM FGVN160000117370_|FTMTRIALO1973209 [FTM-LIC-TRIAL [Trial SofkToken License').
et_source_item('et_ocs_313_2024',21,'3.1').
et_source_location('et_ocs_313_2024',21,pages([29])).
et_specification('et_ocs_313_2024',21,'fortinet_firewall_support_and_mentoring','documented_item','[FGvM160000117370 |FcvMa713177374_|[FG-VMI6___|FortiGate.VM forall supported platforms - 16x vCPU core unlimited RAM FGVN160000117370_|FTMTRIALO1973209 [FTM-LIC-TRIAL [Trial SofkToken License').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0021','3.1','[FGvM160000117370 |FcvMa713177374_|[FG-VMI6___|FortiGate.VM forall supported platforms - 16x vCPU core unlimited RAM FGVN160000117370_|FTMTRIALO1973209 [FTM-LIC-TRIAL [Trial SofkToken License').
clause_of('c313_2024_et_0021','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0021','et_ocs_313_2024',paragraphs([21])).
et_provenance_page('c313_2024_et_0021','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',22,'[FortiManager [Fortivanager VM license for 1 GB/Day and 1006B storage capacity').
et_source_item('et_ocs_313_2024',22,'3.1').
et_source_location('et_ocs_313_2024',22,pages([29])).
et_specification('et_ocs_313_2024',22,'fortinet_firewall_support_and_mentoring','documented_item','[FortiManager [Fortivanager VM license for 1 GB/Day and 1006B storage capacity').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0022','3.1','[FortiManager [Fortivanager VM license for 1 GB/Day and 1006B storage capacity').
clause_of('c313_2024_et_0022','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0022','et_ocs_313_2024',paragraphs([22])).
et_provenance_page('c313_2024_et_0022','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',23,'Fi. viT¥vi20003125 |FImvM4713480634 | FMG. VM-BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota FG. VMT¥i20003128 | FMVM4713490635_ | FMG. VM BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota.').
et_source_item('et_ocs_313_2024',23,'3.1').
et_source_location('et_ocs_313_2024',23,pages([29])).
et_specification('et_ocs_313_2024',23,'fortinet_firewall_support_and_mentoring','documented_item','Fi. viT¥vi20003125 |FImvM4713480634 | FMG. VM-BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota FG. VMT¥i20003128 | FMVM4713490635_ | FMG. VM BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0023','3.1','Fi. viT¥vi20003125 |FImvM4713480634 | FMG. VM-BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota FG. VMT¥i20003128 | FMVM4713490635_ | FMG. VM BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota.').
clause_of('c313_2024_et_0023','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0023','et_ocs_313_2024',paragraphs([23])).
et_provenance_page('c313_2024_et_0023','et_ocs_313_2024',pages([29])).
et_source_paragraph('et_ocs_313_2024',24,'3.2. Adicionalmente, aos virtual appliances fornecidos no item 6 também deverao estar contemplados pelo servigo de suporte, atualizagado e correcao previstos nestas especificagdes técnicas os produtos a seguir: [Blassiicagao: Documento Cantrolade — Lain 18.303/2016').
et_source_item('et_ocs_313_2024',24,'3.2').
et_source_location('et_ocs_313_2024',24,pages([29,30])).
et_specification('et_ocs_313_2024',24,'fortinet_firewall_support_and_mentoring','documented_item','3.2. Adicionalmente, aos virtual appliances fornecidos no item 6 também deverao estar contemplados pelo servigo de suporte, atualizagado e correcao previstos nestas especificagdes técnicas os produtos a seguir: [Blassiicagao: Documento Cantrolade — Lain 18.303/2016').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0024','3.2','3.2. Adicionalmente, aos virtual appliances fornecidos no item 6 também deverao estar contemplados pelo servigo de suporte, atualizagado e correcao previstos nestas especificagdes técnicas os produtos a seguir: [Blassiicagao: Documento Cantrolade — Lain 18.303/2016').
clause_of('c313_2024_et_0024','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0024','et_ocs_313_2024',paragraphs([24])).
et_provenance_page('c313_2024_et_0024','et_ocs_313_2024',pages([29,30])).
et_source_paragraph('et_ocs_313_2024',25,'Prazo da Restilo: A clade puta do Eta BYBNDES resscso se scese:troreses 0 Stora BES').
et_source_item('et_ocs_313_2024',25,'3.2').
et_source_location('et_ocs_313_2024',25,pages([30])).
et_specification('et_ocs_313_2024',25,'fortinet_firewall_support_and_mentoring','documented_item','Prazo da Restilo: A clade puta do Eta BYBNDES resscso se scese:troreses 0 Stora BES').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0025','3.2','Prazo da Restilo: A clade puta do Eta BYBNDES resscso se scese:troreses 0 Stora BES').
clause_of('c313_2024_et_0025','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0025','et_ocs_313_2024',paragraphs([25])).
et_provenance_page('c313_2024_et_0025','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',26,'Produto').
et_source_item('et_ocs_313_2024',26,'3.2').
et_source_location('et_ocs_313_2024',26,pages([30])).
et_specification('et_ocs_313_2024',26,'fortinet_firewall_support_and_mentoring','documented_item','Produto').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0026','3.2','Produto').
clause_of('c313_2024_et_0026','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0026','et_ocs_313_2024',paragraphs([26])).
et_provenance_page('c313_2024_et_0026','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',27,'Quantidade SKU Descricio FortiAnalyzer VM license for 2768/day per node’').
et_source_item('et_ocs_313_2024',27,'3.2').
et_source_location('et_ocs_313_2024',27,pages([30])).
et_specification('et_ocs_313_2024',27,'fortinet_firewall_support_and_mentoring','documented_item','Quantidade SKU Descricio FortiAnalyzer VM license for 2768/day per node’').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0027','3.2','Quantidade SKU Descricio FortiAnalyzer VM license for 2768/day per node’').
clause_of('c313_2024_et_0027','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0027','et_ocs_313_2024',paragraphs([27])).
et_provenance_page('c313_2024_et_0027','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',28,'ForiAnalyzer Fortanalyzer').
et_source_item('et_ocs_313_2024',28,'3.2').
et_source_location('et_ocs_313_2024',28,pages([30])).
et_specification('et_ocs_313_2024',28,'fortinet_firewall_support_and_mentoring','documented_item','ForiAnalyzer Fortanalyzer').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0028','3.2','ForiAnalyzer Fortanalyzer').
clause_of('c313_2024_et_0028','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0028','et_ocs_313_2024',paragraphs([28])).
et_provenance_page('c313_2024_et_0028','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',29,'FAZ-VM.G82S |FortiAnalyzer VM base license for 25 GB/Day FAZ-VW-GB1_[FortiAnalyzer VM base license for 1 GB/Day').
et_source_item('et_ocs_313_2024',29,'3.2').
et_source_location('et_ocs_313_2024',29,pages([30])).
et_specification('et_ocs_313_2024',29,'fortinet_firewall_support_and_mentoring','documented_item','FAZ-VM.G82S |FortiAnalyzer VM base license for 25 GB/Day FAZ-VW-GB1_[FortiAnalyzer VM base license for 1 GB/Day').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0029','3.2','FAZ-VM.G82S |FortiAnalyzer VM base license for 25 GB/Day FAZ-VW-GB1_[FortiAnalyzer VM base license for 1 GB/Day').
clause_of('c313_2024_et_0029','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0029','et_ocs_313_2024',paragraphs([29])).
et_provenance_page('c313_2024_et_0029','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',30,'FortiGate VM license for NGFW, IPS and SDWAN').
et_source_item('et_ocs_313_2024',30,'3.2').
et_source_location('et_ocs_313_2024',30,pages([30])).
et_specification('et_ocs_313_2024',30,'fortinet_firewall_support_and_mentoring','documented_item','FortiGate VM license for NGFW, IPS and SDWAN').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0030','3.2','FortiGate VM license for NGFW, IPS and SDWAN').
clause_of('c313_2024_et_0030','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0030','et_ocs_313_2024',paragraphs([30])).
et_provenance_page('c313_2024_et_0030','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',31,'FortiGate VMOL').
et_source_item('et_ocs_313_2024',31,'3.2').
et_source_location('et_ocs_313_2024',31,pages([30])).
et_specification('et_ocs_313_2024',31,'fortinet_firewall_support_and_mentoring','documented_item','FortiGate VMOL').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0031','3.2','FortiGate VMOL').
clause_of('c313_2024_et_0031','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0031','et_ocs_313_2024',paragraphs([31])).
et_provenance_page('c313_2024_et_0031','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',32,'6 FG-VMoIv _|FortiGate-VM for all supported platforms - 1x vCPU core unlimited RAM.').
et_source_item('et_ocs_313_2024',32,'6').
et_source_location('et_ocs_313_2024',32,pages([30])).
et_specification('et_ocs_313_2024',32,'fortinet_firewall_support_and_mentoring','documented_item','6 FG-VMoIv _|FortiGate-VM for all supported platforms - 1x vCPU core unlimited RAM.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0032','6','6 FG-VMoIv _|FortiGate-VM for all supported platforms - 1x vCPU core unlimited RAM.').
clause_of('c313_2024_et_0032','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0032','et_ocs_313_2024',paragraphs([32])).
et_provenance_page('c313_2024_et_0032','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',33,'FortiGate VMO8').
et_source_item('et_ocs_313_2024',33,'6').
et_source_location('et_ocs_313_2024',33,pages([30])).
et_specification('et_ocs_313_2024',33,'fortinet_firewall_support_and_mentoring','documented_item','FortiGate VMO8').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0033','6','FortiGate VMO8').
clause_of('c313_2024_et_0033','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0033','et_ocs_313_2024',paragraphs([33])).
et_provenance_page('c313_2024_et_0033','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',34,'2 FG.VMoaV [FortiGate VM for all supported platforms 8 x vCPU core unlimited RAM.').
et_source_item('et_ocs_313_2024',34,'2').
et_source_location('et_ocs_313_2024',34,pages([30])).
et_specification('et_ocs_313_2024',34,'fortinet_firewall_support_and_mentoring','documented_item','2 FG.VMoaV [FortiGate VM for all supported platforms 8 x vCPU core unlimited RAM.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0034','2','2 FG.VMoaV [FortiGate VM for all supported platforms 8 x vCPU core unlimited RAM.').
clause_of('c313_2024_et_0034','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0034','et_ocs_313_2024',paragraphs([34])).
et_provenance_page('c313_2024_et_0034','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',35,'4. SERVICO DE SUPORTE TECNICO E ATUALIZACAO').
et_source_item('et_ocs_313_2024',35,'4').
et_source_location('et_ocs_313_2024',35,pages([30])).
et_specification('et_ocs_313_2024',35,'fortinet_firewall_support_and_mentoring','documented_item','4. SERVICO DE SUPORTE TECNICO E ATUALIZACAO').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0035','4','4. SERVICO DE SUPORTE TECNICO E ATUALIZACAO').
clause_of('c313_2024_et_0035','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0035','et_ocs_313_2024',paragraphs([35])).
et_provenance_page('c313_2024_et_0035','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',36,'4.1. Oservigo de suporte técnico devera iniciar-se a partir de 28/09/2024, ou da data de assinatura do CONTRATO, 0 que ocorrer por ultimo, devendo ser prestado por um periodo de 5 (cinco) anos.').
et_source_item('et_ocs_313_2024',36,'4.1').
et_source_location('et_ocs_313_2024',36,pages([30])).
et_specification('et_ocs_313_2024',36,'fortinet_firewall_support_and_mentoring','documented_item','4.1. Oservigo de suporte técnico devera iniciar-se a partir de 28/09/2024, ou da data de assinatura do CONTRATO, 0 que ocorrer por ultimo, devendo ser prestado por um periodo de 5 (cinco) anos.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0036','4.1','4.1. Oservigo de suporte técnico devera iniciar-se a partir de 28/09/2024, ou da data de assinatura do CONTRATO, 0 que ocorrer por ultimo, devendo ser prestado por um periodo de 5 (cinco) anos.').
clause_of('c313_2024_et_0036','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0036','et_ocs_313_2024',paragraphs([36])).
et_provenance_page('c313_2024_et_0036','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',37,'4.2. O servigo de suporte técnico deve abranger todos os equipamentos referenciados nos itens 3.1 e 3.2 e de acordo com os seguintes Part Numbers e conforme as quantidades estabelecidas abaixo:').
et_source_item('et_ocs_313_2024',37,'4.2').
et_source_location('et_ocs_313_2024',37,pages([30])).
et_specification('et_ocs_313_2024',37,'fortinet_firewall_support_and_mentoring','documented_item','4.2. O servigo de suporte técnico deve abranger todos os equipamentos referenciados nos itens 3.1 e 3.2 e de acordo com os seguintes Part Numbers e conforme as quantidades estabelecidas abaixo:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0037','4.2','4.2. O servigo de suporte técnico deve abranger todos os equipamentos referenciados nos itens 3.1 e 3.2 e de acordo com os seguintes Part Numbers e conforme as quantidades estabelecidas abaixo:').
clause_of('c313_2024_et_0037','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0037','et_ocs_313_2024',paragraphs([37])).
et_provenance_page('c313_2024_et_0037','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',38,'Part Number').
et_source_item('et_ocs_313_2024',38,'4.2').
et_source_location('et_ocs_313_2024',38,pages([30])).
et_specification('et_ocs_313_2024',38,'fortinet_firewall_support_and_mentoring','documented_item','Part Number').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0038','4.2','Part Number').
clause_of('c313_2024_et_0038','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0038','et_ocs_313_2024',paragraphs([38])).
et_provenance_page('c313_2024_et_0038','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',39,'Produto Servico cat').
et_source_item('et_ocs_313_2024',39,'4.2').
et_source_location('et_ocs_313_2024',39,pages([30])).
et_specification('et_ocs_313_2024',39,'fortinet_firewall_support_and_mentoring','documented_item','Produto Servico cat').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0039','4.2','Produto Servico cat').
clause_of('c313_2024_et_0039','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0039','et_ocs_313_2024',paragraphs([39])).
et_provenance_page('c313_2024_et_0039','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',40,'FortiGate VM16 FortiGuard IPS Service FC-10-FVM16-108-02-DD Firmware & General Updates | FC-10-FVM16-248-02-DD i i FC-1 I-11 | FortiGate VMO8V FortiGuard IPS Service ‘C-10-F G8VM-108-02-DD Firmware & General Updates | FC-10-FG8VM-248-02-DD FortiGate VMO2 FortiGuard IPS Service FC-10-FVM02-108-02-DD Firmware & General Updates | FC-10-FVM02-248-02-DD FortiGate VMO01V FortiGuard IPS Service FC-10-FVM01-108-02-DD Firmware & General Updates | FC-10-FVM01-248-02-DD FortiGate VM01 FortiGuard IPS Service FC-10-FG1VM-108-02-DD Firmware & General Updates | FC-10-FG1VM-248-02-DD FortiAnalyzer Firmware & General Updates | FC4-10-LVOVM-248-02-DD FortiManager Firmware & General Updates | FC1-10-M3004-248-02-60').
et_source_item('et_ocs_313_2024',40,'4.2').
et_source_location('et_ocs_313_2024',40,pages([30])).
et_specification('et_ocs_313_2024',40,'fortinet_firewall_support_and_mentoring','documented_item','FortiGate VM16 FortiGuard IPS Service FC-10-FVM16-108-02-DD Firmware & General Updates | FC-10-FVM16-248-02-DD i i FC-1 I-11 | FortiGate VMO8V FortiGuard IPS Service ‘C-10-F G8VM-108-02-DD Firmware & General Updates | FC-10-FG8VM-248-02-DD FortiGate VMO2 FortiGuard IPS Service FC-10-FVM02-108-02-DD Firmware & General Updates | FC-10-FVM02-248-02-DD FortiGate VMO01V FortiGuard IPS Service FC-10-FVM01-108-02-DD Firmware & General Updates | FC-10-FVM01-248-02-DD FortiGate VM01 FortiGuard IPS Service FC-10-FG1VM-108-02-DD Firmware & General Updates | FC-10-FG1VM-248-02-DD FortiAnalyzer Firmware & General Updates | FC4-10-LVOVM-248-02-DD FortiManager Firmware & General Updates | FC1-10-M3004-248-02-60').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0040','4.2','FortiGate VM16 FortiGuard IPS Service FC-10-FVM16-108-02-DD Firmware & General Updates | FC-10-FVM16-248-02-DD i i FC-1 I-11 | FortiGate VMO8V FortiGuard IPS Service ‘C-10-F G8VM-108-02-DD Firmware & General Updates | FC-10-FG8VM-248-02-DD FortiGate VMO2 FortiGuard IPS Service FC-10-FVM02-108-02-DD Firmware & General Updates | FC-10-FVM02-248-02-DD FortiGate VMO01V FortiGuard IPS Service FC-10-FVM01-108-02-DD Firmware & General Updates | FC-10-FVM01-248-02-DD FortiGate VM01 FortiGuard IPS Service FC-10-FG1VM-108-02-DD Firmware & General Updates | FC-10-FG1VM-248-02-DD FortiAnalyzer Firmware & General Updates | FC4-10-LVOVM-248-02-DD FortiManager Firmware & General Updates | FC1-10-M3004-248-02-60').
clause_of('c313_2024_et_0040','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0040','et_ocs_313_2024',paragraphs([40])).
et_provenance_page('c313_2024_et_0040','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',41,'4.3.').
et_source_item('et_ocs_313_2024',41,'4.2').
et_source_location('et_ocs_313_2024',41,pages([30])).
et_specification('et_ocs_313_2024',41,'fortinet_firewall_support_and_mentoring','documented_item','4.3.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0041','4.2','4.3.').
clause_of('c313_2024_et_0041','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0041','et_ocs_313_2024',paragraphs([41])).
et_provenance_page('c313_2024_et_0041','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',42,'4.4.').
et_source_item('et_ocs_313_2024',42,'4.2').
et_source_location('et_ocs_313_2024',42,pages([30])).
et_specification('et_ocs_313_2024',42,'fortinet_firewall_support_and_mentoring','documented_item','4.4.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0042','4.2','4.4.').
clause_of('c313_2024_et_0042','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0042','et_ocs_313_2024',paragraphs([42])).
et_provenance_page('c313_2024_et_0042','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',43,'O servigo de suporte técnico abrangera todos os softwares e componentes acessorios e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 7.').
et_source_item('et_ocs_313_2024',43,'4.3').
et_source_location('et_ocs_313_2024',43,pages([30])).
et_specification('et_ocs_313_2024',43,'fortinet_firewall_support_and_mentoring','documented_item','O servigo de suporte técnico abrangera todos os softwares e componentes acessorios e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 7.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0043','4.3','O servigo de suporte técnico abrangera todos os softwares e componentes acessorios e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 7.').
clause_of('c313_2024_et_0043','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0043','et_ocs_313_2024',paragraphs([43])).
et_provenance_page('c313_2024_et_0043','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',44,'4.3.1. _Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
et_source_item('et_ocs_313_2024',44,'4.3.1').
et_source_location('et_ocs_313_2024',44,pages([30])).
et_specification('et_ocs_313_2024',44,'fortinet_firewall_support_and_mentoring','documented_item','4.3.1. _Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0044','4.3.1','4.3.1. _Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
clause_of('c313_2024_et_0044','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0044','et_ocs_313_2024',paragraphs([44])).
et_provenance_page('c313_2024_et_0044','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',45,'A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
et_source_item('et_ocs_313_2024',45,'4.4').
et_source_location('et_ocs_313_2024',45,pages([30])).
et_specification('et_ocs_313_2024',45,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0045','4.4','A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana.').
clause_of('c313_2024_et_0045','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0045','et_ocs_313_2024',paragraphs([45])).
et_provenance_page('c313_2024_et_0045','et_ocs_313_2024',pages([30])).
et_source_paragraph('et_ocs_313_2024',46,'Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES.').
et_source_item('et_ocs_313_2024',46,'4.5').
et_source_location('et_ocs_313_2024',46,pages([31])).
et_specification('et_ocs_313_2024',46,'fortinet_firewall_support_and_mentoring','documented_item','Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0046','4.5','Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES.').
clause_of('c313_2024_et_0046','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0046','et_ocs_313_2024',paragraphs([46])).
et_provenance_page('c313_2024_et_0046','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',47,'O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer virtual appliance afetado retorne ao seu estado normal de operação.').
et_source_item('et_ocs_313_2024',47,'4.6').
et_source_location('et_ocs_313_2024',47,pages([31])).
et_specification('et_ocs_313_2024',47,'fortinet_firewall_support_and_mentoring','documented_item','O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer virtual appliance afetado retorne ao seu estado normal de operação.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0047','4.6','O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer virtual appliance afetado retorne ao seu estado normal de operação.').
clause_of('c313_2024_et_0047','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0047','et_ocs_313_2024',paragraphs([47])).
et_provenance_page('c313_2024_et_0047','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',48,'A CONTRATADA arcará com todas as despesas com seus técnicos.').
et_source_item('et_ocs_313_2024',48,'4.7').
et_source_location('et_ocs_313_2024',48,pages([31])).
et_specification('et_ocs_313_2024',48,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA arcará com todas as despesas com seus técnicos.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0048','4.7','A CONTRATADA arcará com todas as despesas com seus técnicos.').
clause_of('c313_2024_et_0048','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0048','et_ocs_313_2024',paragraphs([48])).
et_provenance_page('c313_2024_et_0048','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',49,'O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
et_source_item('et_ocs_313_2024',49,'4.8').
et_source_location('et_ocs_313_2024',49,pages([31])).
et_specification('et_ocs_313_2024',49,'fortinet_firewall_support_and_mentoring','documented_item','O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0049','4.8','O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução:').
clause_of('c313_2024_et_0049','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0049','et_ocs_313_2024',paragraphs([49])).
et_provenance_page('c313_2024_et_0049','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',50,'Manutenção preventiva e corretiva dos virtual appliances da solução;').
et_source_item('et_ocs_313_2024',50,'4.8.1').
et_source_location('et_ocs_313_2024',50,pages([31])).
et_specification('et_ocs_313_2024',50,'fortinet_firewall_support_and_mentoring','documented_item','Manutenção preventiva e corretiva dos virtual appliances da solução;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0050','4.8.1','Manutenção preventiva e corretiva dos virtual appliances da solução;').
clause_of('c313_2024_et_0050','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0050','et_ocs_313_2024',paragraphs([50])).
et_provenance_page('c313_2024_et_0050','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',51,'Atendimento, nas dependências do BNDES, para a resolução de problemas de operação e configuração de funcionalidades dos virtual appliances;').
et_source_item('et_ocs_313_2024',51,'4.8.2').
et_source_location('et_ocs_313_2024',51,pages([31])).
et_specification('et_ocs_313_2024',51,'fortinet_firewall_support_and_mentoring','documented_item','Atendimento, nas dependências do BNDES, para a resolução de problemas de operação e configuração de funcionalidades dos virtual appliances;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0051','4.8.2','Atendimento, nas dependências do BNDES, para a resolução de problemas de operação e configuração de funcionalidades dos virtual appliances;').
clause_of('c313_2024_et_0051','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0051','et_ocs_313_2024',paragraphs([51])).
et_provenance_page('c313_2024_et_0051','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',52,'Fornecimento das licenças e execução da instalação ou atualização de todas as novas versões ou releases dos virtual appliances, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos virtual appliances, nas instalações do BNDES.').
et_source_item('et_ocs_313_2024',52,'4.8.3').
et_source_location('et_ocs_313_2024',52,pages([31])).
et_specification('et_ocs_313_2024',52,'fortinet_firewall_support_and_mentoring','documented_item','Fornecimento das licenças e execução da instalação ou atualização de todas as novas versões ou releases dos virtual appliances, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos virtual appliances, nas instalações do BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0052','4.8.3','Fornecimento das licenças e execução da instalação ou atualização de todas as novas versões ou releases dos virtual appliances, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos virtual appliances, nas instalações do BNDES.').
clause_of('c313_2024_et_0052','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0052','et_ocs_313_2024',paragraphs([52])).
et_provenance_page('c313_2024_et_0052','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',53,'Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos virtual appliances;').
et_source_item('et_ocs_313_2024',53,'4.8.4').
et_source_location('et_ocs_313_2024',53,pages([31])).
et_specification('et_ocs_313_2024',53,'fortinet_firewall_support_and_mentoring','documented_item','Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos virtual appliances;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0053','4.8.4','Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos virtual appliances;').
clause_of('c313_2024_et_0053','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0053','et_ocs_313_2024',paragraphs([53])).
et_provenance_page('c313_2024_et_0053','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',54,'Resolução de problemas relativos ao desempenho dos virtual appliances;').
et_source_item('et_ocs_313_2024',54,'4.8.5').
et_source_location('et_ocs_313_2024',54,pages([31])).
et_specification('et_ocs_313_2024',54,'fortinet_firewall_support_and_mentoring','documented_item','Resolução de problemas relativos ao desempenho dos virtual appliances;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0054','4.8.5','Resolução de problemas relativos ao desempenho dos virtual appliances;').
clause_of('c313_2024_et_0054','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0054','et_ocs_313_2024',paragraphs([54])).
et_provenance_page('c313_2024_et_0054','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',55,'Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
et_source_item('et_ocs_313_2024',55,'4.9').
et_source_location('et_ocs_313_2024',55,pages([31])).
et_specification('et_ocs_313_2024',55,'fortinet_firewall_support_and_mentoring','documented_item','Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0055','4.9','Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
clause_of('c313_2024_et_0055','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0055','et_ocs_313_2024',paragraphs([55])).
et_provenance_page('c313_2024_et_0055','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',56,'A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos virtual appliances, incluindo seus softwares e firmwares, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos virtual appliances e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
et_source_item('et_ocs_313_2024',56,'4.10').
et_source_location('et_ocs_313_2024',56,pages([31])).
et_specification('et_ocs_313_2024',56,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos virtual appliances, incluindo seus softwares e firmwares, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos virtual appliances e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0056','4.10','A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos virtual appliances, incluindo seus softwares e firmwares, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos virtual appliances e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
clause_of('c313_2024_et_0056','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0056','et_ocs_313_2024',paragraphs([56])).
et_provenance_page('c313_2024_et_0056','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',57,'A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o').
et_source_item('et_ocs_313_2024',57,'4.11').
et_source_location('et_ocs_313_2024',57,pages([31])).
et_specification('et_ocs_313_2024',57,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0057','4.11','A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o').
clause_of('c313_2024_et_0057','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0057','et_ocs_313_2024',paragraphs([57])).
et_provenance_page('c313_2024_et_0057','et_ocs_313_2024',pages([31])).
et_source_paragraph('et_ocs_313_2024',58,'acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções dos virtual appliances, durante o prazo de vigência do serviço de suporte técnico.').
et_source_item('et_ocs_313_2024',58,'4.3.1').
et_source_location('et_ocs_313_2024',58,pages([32])).
et_specification('et_ocs_313_2024',58,'fortinet_firewall_support_and_mentoring','documented_item','acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções dos virtual appliances, durante o prazo de vigência do serviço de suporte técnico.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0058','4.3.1','acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções dos virtual appliances, durante o prazo de vigência do serviço de suporte técnico.').
clause_of('c313_2024_et_0058','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0058','et_ocs_313_2024',paragraphs([58])).
et_provenance_page('c313_2024_et_0058','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',59,'Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
et_source_item('et_ocs_313_2024',59,'4.3.1').
et_source_location('et_ocs_313_2024',59,pages([32])).
et_specification('et_ocs_313_2024',59,'fortinet_firewall_support_and_mentoring','documented_item','Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0059','4.3.1','Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo:').
clause_of('c313_2024_et_0059','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0059','et_ocs_313_2024',paragraphs([59])).
et_provenance_page('c313_2024_et_0059','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',60,'Número do chamado;').
et_source_item('et_ocs_313_2024',60,'4.3.1').
et_source_location('et_ocs_313_2024',60,pages([32])).
et_specification('et_ocs_313_2024',60,'fortinet_firewall_support_and_mentoring','documented_item','Número do chamado;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0060','4.3.1','Número do chamado;').
clause_of('c313_2024_et_0060','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0060','et_ocs_313_2024',paragraphs([60])).
et_provenance_page('c313_2024_et_0060','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',61,'Data e hora do chamado;').
et_source_item('et_ocs_313_2024',61,'4.3.1').
et_source_location('et_ocs_313_2024',61,pages([32])).
et_specification('et_ocs_313_2024',61,'fortinet_firewall_support_and_mentoring','documented_item','Data e hora do chamado;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0061','4.3.1','Data e hora do chamado;').
clause_of('c313_2024_et_0061','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0061','et_ocs_313_2024',paragraphs([61])).
et_provenance_page('c313_2024_et_0061','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',62,'Data e hora do início e do término do atendimento;').
et_source_item('et_ocs_313_2024',62,'4.3.1').
et_source_location('et_ocs_313_2024',62,pages([32])).
et_specification('et_ocs_313_2024',62,'fortinet_firewall_support_and_mentoring','documented_item','Data e hora do início e do término do atendimento;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0062','4.3.1','Data e hora do início e do término do atendimento;').
clause_of('c313_2024_et_0062','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0062','et_ocs_313_2024',paragraphs([62])).
et_provenance_page('c313_2024_et_0062','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',63,'Identificação do defeito;').
et_source_item('et_ocs_313_2024',63,'4.3.1').
et_source_location('et_ocs_313_2024',63,pages([32])).
et_specification('et_ocs_313_2024',63,'fortinet_firewall_support_and_mentoring','documented_item','Identificação do defeito;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0063','4.3.1','Identificação do defeito;').
clause_of('c313_2024_et_0063','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0063','et_ocs_313_2024',paragraphs([63])).
et_provenance_page('c313_2024_et_0063','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',64,'Identificação unívoca do virtual appliance (componente que apresentou problema);').
et_source_item('et_ocs_313_2024',64,'4.3.1').
et_source_location('et_ocs_313_2024',64,pages([32])).
et_specification('et_ocs_313_2024',64,'fortinet_firewall_support_and_mentoring','documented_item','Identificação unívoca do virtual appliance (componente que apresentou problema);').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0064','4.3.1','Identificação unívoca do virtual appliance (componente que apresentou problema);').
clause_of('c313_2024_et_0064','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0064','et_ocs_313_2024',paragraphs([64])).
et_provenance_page('c313_2024_et_0064','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',65,'Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
et_source_item('et_ocs_313_2024',65,'4.3.1').
et_source_location('et_ocs_313_2024',65,pages([32])).
et_specification('et_ocs_313_2024',65,'fortinet_firewall_support_and_mentoring','documented_item','Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0065','4.3.1','Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento.').
clause_of('c313_2024_et_0065','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0065','et_ocs_313_2024',paragraphs([65])).
et_provenance_page('c313_2024_et_0065','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',66,'A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
et_source_item('et_ocs_313_2024',66,'4.3.1').
et_source_location('et_ocs_313_2024',66,pages([32])).
et_specification('et_ocs_313_2024',66,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0066','4.3.1','A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico.').
clause_of('c313_2024_et_0066','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0066','et_ocs_313_2024',paragraphs([66])).
et_provenance_page('c313_2024_et_0066','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',67,'A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
et_source_item('et_ocs_313_2024',67,'4.3.1').
et_source_location('et_ocs_313_2024',67,pages([32])).
et_specification('et_ocs_313_2024',67,'fortinet_firewall_support_and_mentoring','documented_item','A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0067','4.3.1','A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES.').
clause_of('c313_2024_et_0067','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0067','et_ocs_313_2024',paragraphs([67])).
et_provenance_page('c313_2024_et_0067','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',68,'O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7.').
et_source_item('et_ocs_313_2024',68,'4.3.1').
et_source_location('et_ocs_313_2024',68,pages([32])).
et_specification('et_ocs_313_2024',68,'fortinet_firewall_support_and_mentoring','documented_item','O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0068','4.3.1','O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7.').
clause_of('c313_2024_et_0068','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0068','et_ocs_313_2024',paragraphs([68])).
et_provenance_page('c313_2024_et_0068','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',69,'5. SERVIÇO DE MENTORIA').
et_source_item('et_ocs_313_2024',69,'5').
et_source_location('et_ocs_313_2024',69,pages([32])).
et_specification('et_ocs_313_2024',69,'fortinet_firewall_support_and_mentoring','documented_item','5. SERVIÇO DE MENTORIA').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0069','5','5. SERVIÇO DE MENTORIA').
clause_of('c313_2024_et_0069','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0069','et_ocs_313_2024',paragraphs([69])).
et_provenance_page('c313_2024_et_0069','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',70,'Com objetivo de garantir o correto e eficiente uso dos novos recursos e funcionalidades da solução, acrescentados a cada atualização de versão, como, por exemplo, na implantação da funcionalidade de SDWAN, constitui parte integrante do objeto destas especificações o serviço de mentoria.').
et_source_item('et_ocs_313_2024',70,'5').
et_source_location('et_ocs_313_2024',70,pages([32])).
et_specification('et_ocs_313_2024',70,'fortinet_firewall_support_and_mentoring','documented_item','Com objetivo de garantir o correto e eficiente uso dos novos recursos e funcionalidades da solução, acrescentados a cada atualização de versão, como, por exemplo, na implantação da funcionalidade de SDWAN, constitui parte integrante do objeto destas especificações o serviço de mentoria.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0070','5','Com objetivo de garantir o correto e eficiente uso dos novos recursos e funcionalidades da solução, acrescentados a cada atualização de versão, como, por exemplo, na implantação da funcionalidade de SDWAN, constitui parte integrante do objeto destas especificações o serviço de mentoria.').
clause_of('c313_2024_et_0070','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0070','et_ocs_313_2024',paragraphs([70])).
et_provenance_page('c313_2024_et_0070','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',71,'O objetivo do serviço de mentoria é manter atualizados os profissionais e colaboradores do BNDES, que atuam no suporte à solução, quanto aos procedimentos de instalação, atualização, configuração e operação das funcionalidades da solução Fortinet utilizada no BNDES, assim como quanto aos procedimentos de resolução de problemas.').
et_source_item('et_ocs_313_2024',71,'5').
et_source_location('et_ocs_313_2024',71,pages([32])).
et_specification('et_ocs_313_2024',71,'fortinet_firewall_support_and_mentoring','documented_item','O objetivo do serviço de mentoria é manter atualizados os profissionais e colaboradores do BNDES, que atuam no suporte à solução, quanto aos procedimentos de instalação, atualização, configuração e operação das funcionalidades da solução Fortinet utilizada no BNDES, assim como quanto aos procedimentos de resolução de problemas.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0071','5','O objetivo do serviço de mentoria é manter atualizados os profissionais e colaboradores do BNDES, que atuam no suporte à solução, quanto aos procedimentos de instalação, atualização, configuração e operação das funcionalidades da solução Fortinet utilizada no BNDES, assim como quanto aos procedimentos de resolução de problemas.').
clause_of('c313_2024_et_0071','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0071','et_ocs_313_2024',paragraphs([71])).
et_provenance_page('c313_2024_et_0071','et_ocs_313_2024',pages([32])).
et_source_paragraph('et_ocs_313_2024',72,'Os treinamentos oficiais do fabricante deverão ser utilizados como referência para a preparação e execução do serviço de mentoria no BNDES.').
et_source_item('et_ocs_313_2024',72,'5').
et_source_location('et_ocs_313_2024',72,pages([33])).
et_specification('et_ocs_313_2024',72,'fortinet_firewall_support_and_mentoring','documented_item','Os treinamentos oficiais do fabricante deverão ser utilizados como referência para a preparação e execução do serviço de mentoria no BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0072','5','Os treinamentos oficiais do fabricante deverão ser utilizados como referência para a preparação e execução do serviço de mentoria no BNDES.').
clause_of('c313_2024_et_0072','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0072','et_ocs_313_2024',paragraphs([72])).
et_provenance_page('c313_2024_et_0072','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',73,'A mentoria deverá considerar a configuração de uso aplicada no BNDES e contemplar a aplicabilidade dos novos recursos, melhoria nas configurações e gaps de conhecimento apontados pela equipe do BNDES.').
et_source_item('et_ocs_313_2024',73,'5').
et_source_location('et_ocs_313_2024',73,pages([33])).
et_specification('et_ocs_313_2024',73,'fortinet_firewall_support_and_mentoring','documented_item','A mentoria deverá considerar a configuração de uso aplicada no BNDES e contemplar a aplicabilidade dos novos recursos, melhoria nas configurações e gaps de conhecimento apontados pela equipe do BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0073','5','A mentoria deverá considerar a configuração de uso aplicada no BNDES e contemplar a aplicabilidade dos novos recursos, melhoria nas configurações e gaps de conhecimento apontados pela equipe do BNDES.').
clause_of('c313_2024_et_0073','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0073','et_ocs_313_2024',paragraphs([73])).
et_provenance_page('c313_2024_et_0073','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',74,'Deverá ser realizada por profissionais devidamente capacitados, sendo que tal capacitação poderá ser comprovada por meio de declarações ou certificações emitidas pelos fabricantes ou por meio de experiência profissional, mediante apresentação de atestados ou referências de mentoria ministradas em outros clientes, que possam ser diligenciadas pelo BNDES. Tais comprovações deverão ser apresentadas quando demandado o serviço.').
et_source_item('et_ocs_313_2024',74,'5').
et_source_location('et_ocs_313_2024',74,pages([33])).
et_specification('et_ocs_313_2024',74,'fortinet_firewall_support_and_mentoring','documented_item','Deverá ser realizada por profissionais devidamente capacitados, sendo que tal capacitação poderá ser comprovada por meio de declarações ou certificações emitidas pelos fabricantes ou por meio de experiência profissional, mediante apresentação de atestados ou referências de mentoria ministradas em outros clientes, que possam ser diligenciadas pelo BNDES. Tais comprovações deverão ser apresentadas quando demandado o serviço.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0074','5','Deverá ser realizada por profissionais devidamente capacitados, sendo que tal capacitação poderá ser comprovada por meio de declarações ou certificações emitidas pelos fabricantes ou por meio de experiência profissional, mediante apresentação de atestados ou referências de mentoria ministradas em outros clientes, que possam ser diligenciadas pelo BNDES. Tais comprovações deverão ser apresentadas quando demandado o serviço.').
clause_of('c313_2024_et_0074','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0074','et_ocs_313_2024',paragraphs([74])).
et_provenance_page('c313_2024_et_0074','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',75,'A CONTRATADA, a partir do chamado para execução do serviço de mentoria para o BNDES, que deverá conter os tópicos a serem cobertos pelo respectivo serviço, deverá submeter à análise do BNDES, em até').
et_source_item('et_ocs_313_2024',75,'5').
et_source_location('et_ocs_313_2024',75,pages([33])).
et_specification('et_ocs_313_2024',75,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA, a partir do chamado para execução do serviço de mentoria para o BNDES, que deverá conter os tópicos a serem cobertos pelo respectivo serviço, deverá submeter à análise do BNDES, em até').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0075','5','A CONTRATADA, a partir do chamado para execução do serviço de mentoria para o BNDES, que deverá conter os tópicos a serem cobertos pelo respectivo serviço, deverá submeter à análise do BNDES, em até').
clause_of('c313_2024_et_0075','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0075','et_ocs_313_2024',paragraphs([75])).
et_provenance_page('c313_2024_et_0075','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',76,'15 (quinze) dias corridos:').
et_source_item('et_ocs_313_2024',76,'15').
et_source_location('et_ocs_313_2024',76,pages([33])).
et_specification('et_ocs_313_2024',76,'fortinet_firewall_support_and_mentoring','documented_item','15 (quinze) dias corridos:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0076','15','15 (quinze) dias corridos:').
clause_of('c313_2024_et_0076','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0076','et_ocs_313_2024',paragraphs([76])).
et_provenance_page('c313_2024_et_0076','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',77,'Uma proposta de material didático e ementa para a atividade de mentoria considerando o disposto no item 5.2 e subitens.').
et_source_item('et_ocs_313_2024',77,'15').
et_source_location('et_ocs_313_2024',77,pages([33])).
et_specification('et_ocs_313_2024',77,'fortinet_firewall_support_and_mentoring','documented_item','Uma proposta de material didático e ementa para a atividade de mentoria considerando o disposto no item 5.2 e subitens.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0077','15','Uma proposta de material didático e ementa para a atividade de mentoria considerando o disposto no item 5.2 e subitens.').
clause_of('c313_2024_et_0077','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0077','et_ocs_313_2024',paragraphs([77])).
et_provenance_page('c313_2024_et_0077','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',78,'Uma amostra do material didático em formato eletrônico, compatível com a ementa proposta, que será utilizada na mentoria.').
et_source_item('et_ocs_313_2024',78,'15').
et_source_location('et_ocs_313_2024',78,pages([33])).
et_specification('et_ocs_313_2024',78,'fortinet_firewall_support_and_mentoring','documented_item','Uma amostra do material didático em formato eletrônico, compatível com a ementa proposta, que será utilizada na mentoria.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0078','15','Uma amostra do material didático em formato eletrônico, compatível com a ementa proposta, que será utilizada na mentoria.').
clause_of('c313_2024_et_0078','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0078','et_ocs_313_2024',paragraphs([78])).
et_provenance_page('c313_2024_et_0078','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',79,'Proposta de carga horária para conteúdo teórico e hands on (atividade prática de configuração, por exemplo).').
et_source_item('et_ocs_313_2024',79,'15').
et_source_location('et_ocs_313_2024',79,pages([33])).
et_specification('et_ocs_313_2024',79,'fortinet_firewall_support_and_mentoring','documented_item','Proposta de carga horária para conteúdo teórico e hands on (atividade prática de configuração, por exemplo).').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0079','15','Proposta de carga horária para conteúdo teórico e hands on (atividade prática de configuração, por exemplo).').
clause_of('c313_2024_et_0079','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0079','et_ocs_313_2024',paragraphs([79])).
et_provenance_page('c313_2024_et_0079','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',80,'A relação dos profissionais que irão participar da mentoria, doravante denominados consultores, bem como a documentação comprobatória de sua experiência e capacitação junto ao fabricante, se houverem, para ministrar treinamentos/mentoria.').
et_source_item('et_ocs_313_2024',80,'15').
et_source_location('et_ocs_313_2024',80,pages([33])).
et_specification('et_ocs_313_2024',80,'fortinet_firewall_support_and_mentoring','documented_item','A relação dos profissionais que irão participar da mentoria, doravante denominados consultores, bem como a documentação comprobatória de sua experiência e capacitação junto ao fabricante, se houverem, para ministrar treinamentos/mentoria.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0080','15','A relação dos profissionais que irão participar da mentoria, doravante denominados consultores, bem como a documentação comprobatória de sua experiência e capacitação junto ao fabricante, se houverem, para ministrar treinamentos/mentoria.').
clause_of('c313_2024_et_0080','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0080','et_ocs_313_2024',paragraphs([80])).
et_provenance_page('c313_2024_et_0080','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',81,'O BNDES, após avaliação da proposta enviada pela CONTRATADA, definirá a data para a execução da mentoria em até 15 (quinze) dias corridos. Caso seja necessária alguma adequação no material ou do profissional destacado para realizar a mentoria, a CONTRATADA terá').
et_source_item('et_ocs_313_2024',81,'15').
et_source_location('et_ocs_313_2024',81,pages([33])).
et_specification('et_ocs_313_2024',81,'fortinet_firewall_support_and_mentoring','documented_item','O BNDES, após avaliação da proposta enviada pela CONTRATADA, definirá a data para a execução da mentoria em até 15 (quinze) dias corridos. Caso seja necessária alguma adequação no material ou do profissional destacado para realizar a mentoria, a CONTRATADA terá').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0081','15','O BNDES, após avaliação da proposta enviada pela CONTRATADA, definirá a data para a execução da mentoria em até 15 (quinze) dias corridos. Caso seja necessária alguma adequação no material ou do profissional destacado para realizar a mentoria, a CONTRATADA terá').
clause_of('c313_2024_et_0081','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0081','et_ocs_313_2024',paragraphs([81])).
et_provenance_page('c313_2024_et_0081','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',82,'15 (quinze) dias corridos, após ser comunicada, para realizar os ajustes e apresentar uma proposta final.').
et_source_item('et_ocs_313_2024',82,'15').
et_source_location('et_ocs_313_2024',82,pages([33])).
et_specification('et_ocs_313_2024',82,'fortinet_firewall_support_and_mentoring','documented_item','15 (quinze) dias corridos, após ser comunicada, para realizar os ajustes e apresentar uma proposta final.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0082','15','15 (quinze) dias corridos, após ser comunicada, para realizar os ajustes e apresentar uma proposta final.').
clause_of('c313_2024_et_0082','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0082','et_ocs_313_2024',paragraphs([82])).
et_provenance_page('c313_2024_et_0082','et_ocs_313_2024',pages([33])).
et_source_paragraph('et_ocs_313_2024',83,'Após a conclusão do serviço de mentoria, será emitido o “Termo de Recebimento do Serviço de Mentoria”, em até 10 (dez) dias corridos para que seja faturado pela CONTRATADA. 5.9.').
et_source_item('et_ocs_313_2024',83,'15').
et_source_location('et_ocs_313_2024',83,pages([33,34])).
et_specification('et_ocs_313_2024',83,'fortinet_firewall_support_and_mentoring','documented_item','Após a conclusão do serviço de mentoria, será emitido o “Termo de Recebimento do Serviço de Mentoria”, em até 10 (dez) dias corridos para que seja faturado pela CONTRATADA. 5.9.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0083','15','Após a conclusão do serviço de mentoria, será emitido o “Termo de Recebimento do Serviço de Mentoria”, em até 10 (dez) dias corridos para que seja faturado pela CONTRATADA. 5.9.').
clause_of('c313_2024_et_0083','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0083','et_ocs_313_2024',paragraphs([83])).
et_provenance_page('c313_2024_et_0083','et_ocs_313_2024',pages([33,34])).
et_source_paragraph('et_ocs_313_2024',84,'5.10.').
et_source_item('et_ocs_313_2024',84,'15').
et_source_location('et_ocs_313_2024',84,pages([34])).
et_specification('et_ocs_313_2024',84,'fortinet_firewall_support_and_mentoring','documented_item','5.10.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0084','15','5.10.').
clause_of('c313_2024_et_0084','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0084','et_ocs_313_2024',paragraphs([84])).
et_provenance_page('c313_2024_et_0084','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',85,'5.11.').
et_source_item('et_ocs_313_2024',85,'15').
et_source_location('et_ocs_313_2024',85,pages([34])).
et_specification('et_ocs_313_2024',85,'fortinet_firewall_support_and_mentoring','documented_item','5.11.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0085','15','5.11.').
clause_of('c313_2024_et_0085','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0085','et_ocs_313_2024',paragraphs([85])).
et_provenance_page('c313_2024_et_0085','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',86,'5.12.').
et_source_item('et_ocs_313_2024',86,'15').
et_source_location('et_ocs_313_2024',86,pages([34])).
et_specification('et_ocs_313_2024',86,'fortinet_firewall_support_and_mentoring','documented_item','5.12.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0086','15','5.12.').
clause_of('c313_2024_et_0086','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0086','et_ocs_313_2024',paragraphs([86])).
et_provenance_page('c313_2024_et_0086','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',87,'[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Pr').
et_source_item('et_ocs_313_2024',87,'15').
et_source_location('et_ocs_313_2024',87,pages([34])).
et_specification('et_ocs_313_2024',87,'fortinet_firewall_support_and_mentoring','documented_item','[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Pr').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0087','15','[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Pr').
clause_of('c313_2024_et_0087','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0087','et_ocs_313_2024',paragraphs([87])).
et_provenance_page('c313_2024_et_0087','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',88,'‘da RestrigSo: Até a data de pubscagio do Ekta').
et_source_item('et_ocs_313_2024',88,'15').
et_source_location('et_ocs_313_2024',88,pages([34])).
et_specification('et_ocs_313_2024',88,'fortinet_firewall_support_and_mentoring','documented_item','‘da RestrigSo: Até a data de pubscagio do Ekta').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0088','15','‘da RestrigSo: Até a data de pubscagio do Ekta').
clause_of('c313_2024_et_0088','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0088','et_ocs_313_2024',paragraphs([88])).
et_provenance_page('c313_2024_et_0088','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',89,'BNDES jews acoso: revs do Sterna BNDES,').
et_source_item('et_ocs_313_2024',89,'15').
et_source_location('et_ocs_313_2024',89,pages([34])).
et_specification('et_ocs_313_2024',89,'fortinet_firewall_support_and_mentoring','documented_item','BNDES jews acoso: revs do Sterna BNDES,').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0089','15','BNDES jews acoso: revs do Sterna BNDES,').
clause_of('c313_2024_et_0089','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0089','et_ocs_313_2024',paragraphs([89])).
et_provenance_page('c313_2024_et_0089','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',90,'A CONTRATADA estara sujeita aos ajustes de pagamento previstos no subitem 7.3, no caso de atraso em relagao as datas estabelecidas para entrega das informagées do item 5.6, 5.7 e inicio do servigo de mentoria.').
et_source_item('et_ocs_313_2024',90,'15').
et_source_location('et_ocs_313_2024',90,pages([34])).
et_specification('et_ocs_313_2024',90,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA estara sujeita aos ajustes de pagamento previstos no subitem 7.3, no caso de atraso em relagao as datas estabelecidas para entrega das informagées do item 5.6, 5.7 e inicio do servigo de mentoria.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0090','15','A CONTRATADA estara sujeita aos ajustes de pagamento previstos no subitem 7.3, no caso de atraso em relagao as datas estabelecidas para entrega das informagées do item 5.6, 5.7 e inicio do servigo de mentoria.').
clause_of('c313_2024_et_0090','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0090','et_ocs_313_2024',paragraphs([90])).
et_provenance_page('c313_2024_et_0090','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',91,'Cada demanda do servigo de mentoria, pacote, tera carga horaria de 21 (vinte e uma) horas, sendo até 7 (sete) horas por dia, podendo ser utilizadas em dias alternados ou apenas, de forma parcial, em um periodo do dia (manha ou tarde), a critério do BNDES.').
et_source_item('et_ocs_313_2024',91,'15').
et_source_location('et_ocs_313_2024',91,pages([34])).
et_specification('et_ocs_313_2024',91,'fortinet_firewall_support_and_mentoring','documented_item','Cada demanda do servigo de mentoria, pacote, tera carga horaria de 21 (vinte e uma) horas, sendo até 7 (sete) horas por dia, podendo ser utilizadas em dias alternados ou apenas, de forma parcial, em um periodo do dia (manha ou tarde), a critério do BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0091','15','Cada demanda do servigo de mentoria, pacote, tera carga horaria de 21 (vinte e uma) horas, sendo até 7 (sete) horas por dia, podendo ser utilizadas em dias alternados ou apenas, de forma parcial, em um periodo do dia (manha ou tarde), a critério do BNDES.').
clause_of('c313_2024_et_0091','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0091','et_ocs_313_2024',paragraphs([91])).
et_provenance_page('c313_2024_et_0091','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',92,'O material didatico devera ser fornecido em formato eletrénico, pela CONTRATADA, nos idiomas portugués (Brasil) ou inglés (Estados Unidos). Todo o material de mentoria entregue, disponibilizado e utilizado pela CONTRATADA terao concedidos direito de uso e de reprodugao ao BNDES, de forma irrestrita, para sua aplicagao e uso em mentorias internas para funcionarios do BNDES.').
et_source_item('et_ocs_313_2024',92,'15').
et_source_location('et_ocs_313_2024',92,pages([34])).
et_specification('et_ocs_313_2024',92,'fortinet_firewall_support_and_mentoring','documented_item','O material didatico devera ser fornecido em formato eletrénico, pela CONTRATADA, nos idiomas portugués (Brasil) ou inglés (Estados Unidos). Todo o material de mentoria entregue, disponibilizado e utilizado pela CONTRATADA terao concedidos direito de uso e de reprodugao ao BNDES, de forma irrestrita, para sua aplicagao e uso em mentorias internas para funcionarios do BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0092','15','O material didatico devera ser fornecido em formato eletrénico, pela CONTRATADA, nos idiomas portugués (Brasil) ou inglés (Estados Unidos). Todo o material de mentoria entregue, disponibilizado e utilizado pela CONTRATADA terao concedidos direito de uso e de reprodugao ao BNDES, de forma irrestrita, para sua aplicagao e uso em mentorias internas para funcionarios do BNDES.').
clause_of('c313_2024_et_0092','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0092','et_ocs_313_2024',paragraphs([92])).
et_provenance_page('c313_2024_et_0092','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',93,'A CONTRATADA nao podera subcontratar o referido servigo de mentoria.').
et_source_item('et_ocs_313_2024',93,'15').
et_source_location('et_ocs_313_2024',93,pages([34])).
et_specification('et_ocs_313_2024',93,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA nao podera subcontratar o referido servigo de mentoria.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0093','15','A CONTRATADA nao podera subcontratar o referido servigo de mentoria.').
clause_of('c313_2024_et_0093','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0093','et_ocs_313_2024',paragraphs([93])).
et_provenance_page('c313_2024_et_0093','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',94,'6. FORNECIMENTO DE LICENCAS').
et_source_item('et_ocs_313_2024',94,'6').
et_source_location('et_ocs_313_2024',94,pages([34])).
et_specification('et_ocs_313_2024',94,'fortinet_firewall_support_and_mentoring','documented_item','6. FORNECIMENTO DE LICENCAS').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0094','6','6. FORNECIMENTO DE LICENCAS').
clause_of('c313_2024_et_0094','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0094','et_ocs_313_2024',paragraphs([94])).
et_provenance_page('c313_2024_et_0094','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',95,'6.1. Deverao ser fornecidas as seguintes licencas adicionais para expansao da plataforma de firewalls do BNDES: Produto ‘Quantidade SKU Descrigio |FortiAnalyzer VM license for 27GB/day per node forianalyzer 2 FAZVM.GB25_|FortiAnalyzer VM base license for 25 G5/Day Forianalyzer a FAZVW.GB1_[FortiAnalyzer VM base lcense for 1 G8/Day [FortiGate VM license for NGFW, PS and SDWAN').
et_source_item('et_ocs_313_2024',95,'6.1').
et_source_location('et_ocs_313_2024',95,pages([34])).
et_specification('et_ocs_313_2024',95,'fortinet_firewall_support_and_mentoring','documented_item','6.1. Deverao ser fornecidas as seguintes licencas adicionais para expansao da plataforma de firewalls do BNDES: Produto ‘Quantidade SKU Descrigio |FortiAnalyzer VM license for 27GB/day per node forianalyzer 2 FAZVM.GB25_|FortiAnalyzer VM base license for 25 G5/Day Forianalyzer a FAZVW.GB1_[FortiAnalyzer VM base lcense for 1 G8/Day [FortiGate VM license for NGFW, PS and SDWAN').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0095','6.1','6.1. Deverao ser fornecidas as seguintes licencas adicionais para expansao da plataforma de firewalls do BNDES: Produto ‘Quantidade SKU Descrigio |FortiAnalyzer VM license for 27GB/day per node forianalyzer 2 FAZVM.GB25_|FortiAnalyzer VM base license for 25 G5/Day Forianalyzer a FAZVW.GB1_[FortiAnalyzer VM base lcense for 1 G8/Day [FortiGate VM license for NGFW, PS and SDWAN').
clause_of('c313_2024_et_0095','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0095','et_ocs_313_2024',paragraphs([95])).
et_provenance_page('c313_2024_et_0095','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',96,'FortiGate VMOL').
et_source_item('et_ocs_313_2024',96,'6.1').
et_source_location('et_ocs_313_2024',96,pages([34])).
et_specification('et_ocs_313_2024',96,'fortinet_firewall_support_and_mentoring','documented_item','FortiGate VMOL').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0096','6.1','FortiGate VMOL').
clause_of('c313_2024_et_0096','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0096','et_ocs_313_2024',paragraphs([96])).
et_provenance_page('c313_2024_et_0096','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',97,'6 FG-VMOIV _|FortiGate-VM for all supported platforms - Lx vCPU core unlimited RAM').
et_source_item('et_ocs_313_2024',97,'6').
et_source_location('et_ocs_313_2024',97,pages([34])).
et_specification('et_ocs_313_2024',97,'fortinet_firewall_support_and_mentoring','documented_item','6 FG-VMOIV _|FortiGate-VM for all supported platforms - Lx vCPU core unlimited RAM').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0097','6','6 FG-VMOIV _|FortiGate-VM for all supported platforms - Lx vCPU core unlimited RAM').
clause_of('c313_2024_et_0097','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0097','et_ocs_313_2024',paragraphs([97])).
et_provenance_page('c313_2024_et_0097','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',98,'6.2.').
et_source_item('et_ocs_313_2024',98,'6').
et_source_location('et_ocs_313_2024',98,pages([34])).
et_specification('et_ocs_313_2024',98,'fortinet_firewall_support_and_mentoring','documented_item','6.2.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0098','6','6.2.').
clause_of('c313_2024_et_0098','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0098','et_ocs_313_2024',paragraphs([98])).
et_provenance_page('c313_2024_et_0098','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',99,'FortiGate VMO8 2 FG.VMOaV — [FortiGate-VM for alls a atforms 8 x vCPU core unlimited RAM').
et_source_item('et_ocs_313_2024',99,'6').
et_source_location('et_ocs_313_2024',99,pages([34])).
et_specification('et_ocs_313_2024',99,'fortinet_firewall_support_and_mentoring','documented_item','FortiGate VMO8 2 FG.VMOaV — [FortiGate-VM for alls a atforms 8 x vCPU core unlimited RAM').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0099','6','FortiGate VMO8 2 FG.VMOaV — [FortiGate-VM for alls a atforms 8 x vCPU core unlimited RAM').
clause_of('c313_2024_et_0099','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0099','et_ocs_313_2024',paragraphs([99])).
et_provenance_page('c313_2024_et_0099','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',100,'A implantagao das novas licengas sera demandada pelo BNDES como um chamado(s) de prioridade baixa, dentro do escopo do servigo de suporte técnico.').
et_source_item('et_ocs_313_2024',100,'6').
et_source_location('et_ocs_313_2024',100,pages([34])).
et_specification('et_ocs_313_2024',100,'fortinet_firewall_support_and_mentoring','documented_item','A implantagao das novas licengas sera demandada pelo BNDES como um chamado(s) de prioridade baixa, dentro do escopo do servigo de suporte técnico.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0100','6','A implantagao das novas licengas sera demandada pelo BNDES como um chamado(s) de prioridade baixa, dentro do escopo do servigo de suporte técnico.').
clause_of('c313_2024_et_0100','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0100','et_ocs_313_2024',paragraphs([100])).
et_provenance_page('c313_2024_et_0100','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',101,'7. NIVEIS DE SERVICO (NS)').
et_source_item('et_ocs_313_2024',101,'7').
et_source_location('et_ocs_313_2024',101,pages([34])).
et_specification('et_ocs_313_2024',101,'fortinet_firewall_support_and_mentoring','documented_item','7. NIVEIS DE SERVICO (NS)').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0101','7','7. NIVEIS DE SERVICO (NS)').
clause_of('c313_2024_et_0101','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0101','et_ocs_313_2024',paragraphs([101])).
et_provenance_page('c313_2024_et_0101','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',102,'7A.').
et_source_item('et_ocs_313_2024',102,'7').
et_source_location('et_ocs_313_2024',102,pages([34])).
et_specification('et_ocs_313_2024',102,'fortinet_firewall_support_and_mentoring','documented_item','7A.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0102','7','7A.').
clause_of('c313_2024_et_0102','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0102','et_ocs_313_2024',paragraphs([102])).
et_provenance_page('c313_2024_et_0102','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',103,'7.2.').
et_source_item('et_ocs_313_2024',103,'7').
et_source_location('et_ocs_313_2024',103,pages([34])).
et_specification('et_ocs_313_2024',103,'fortinet_firewall_support_and_mentoring','documented_item','7.2.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0103','7','7.2.').
clause_of('c313_2024_et_0103','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0103','et_ocs_313_2024',paragraphs([103])).
et_provenance_page('c313_2024_et_0103','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',104,'Os Niveis de Servigo consistem em bases compreensiveis, tangiveis, objetivamente observaveis e comprovaveis de niveis esperados de qualidade da prestagao do servigo, parametros para os respectivos ajustes e adequagées de pagamento.').
et_source_item('et_ocs_313_2024',104,'7').
et_source_location('et_ocs_313_2024',104,pages([34])).
et_specification('et_ocs_313_2024',104,'fortinet_firewall_support_and_mentoring','documented_item','Os Niveis de Servigo consistem em bases compreensiveis, tangiveis, objetivamente observaveis e comprovaveis de niveis esperados de qualidade da prestagao do servigo, parametros para os respectivos ajustes e adequagées de pagamento.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0104','7','Os Niveis de Servigo consistem em bases compreensiveis, tangiveis, objetivamente observaveis e comprovaveis de niveis esperados de qualidade da prestagao do servigo, parametros para os respectivos ajustes e adequagées de pagamento.').
clause_of('c313_2024_et_0104','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0104','et_ocs_313_2024',paragraphs([104])).
et_provenance_page('c313_2024_et_0104','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',105,'Os Niveis de Servigo ora estabelecidos serao exigidos para o cumprimento dos prazos do servigo de mentoria e de suporte técnico.').
et_source_item('et_ocs_313_2024',105,'7').
et_source_location('et_ocs_313_2024',105,pages([34])).
et_specification('et_ocs_313_2024',105,'fortinet_firewall_support_and_mentoring','documented_item','Os Niveis de Servigo ora estabelecidos serao exigidos para o cumprimento dos prazos do servigo de mentoria e de suporte técnico.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0105','7','Os Niveis de Servigo ora estabelecidos serao exigidos para o cumprimento dos prazos do servigo de mentoria e de suporte técnico.').
clause_of('c313_2024_et_0105','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0105','et_ocs_313_2024',paragraphs([105])).
et_provenance_page('c313_2024_et_0105','et_ocs_313_2024',pages([34])).
et_source_paragraph('et_ocs_313_2024',106,'Na hipótese do não atendimento dos prazos estabelecidos nestas Especificações Técnicas, referentes ao serviço de mentoria, item 5, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos respectivos serviços de mentoria:').
et_source_item('et_ocs_313_2024',106,'7').
et_source_location('et_ocs_313_2024',106,pages([35])).
et_specification('et_ocs_313_2024',106,'fortinet_firewall_support_and_mentoring','documented_item','Na hipótese do não atendimento dos prazos estabelecidos nestas Especificações Técnicas, referentes ao serviço de mentoria, item 5, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos respectivos serviços de mentoria:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0106','7','Na hipótese do não atendimento dos prazos estabelecidos nestas Especificações Técnicas, referentes ao serviço de mentoria, item 5, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos respectivos serviços de mentoria:').
clause_of('c313_2024_et_0106','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0106','et_ocs_313_2024',paragraphs([106])).
et_provenance_page('c313_2024_et_0106','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',107,'Período de Ajuste no pagamento do serviço de mentoria descumprimento De 1 (um) até 15 (quinze) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor do serviço por dia corrido de atraso. Superior a 15 (quinze) dias Redução de 15% (quinze por cento) do pagamento corridos de atraso referente ao valor do serviço referente aos 15 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no subitem 12.1.2.').
et_source_item('et_ocs_313_2024',107,'7').
et_source_location('et_ocs_313_2024',107,pages([35])).
et_specification('et_ocs_313_2024',107,'fortinet_firewall_support_and_mentoring','documented_item','Período de Ajuste no pagamento do serviço de mentoria descumprimento De 1 (um) até 15 (quinze) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor do serviço por dia corrido de atraso. Superior a 15 (quinze) dias Redução de 15% (quinze por cento) do pagamento corridos de atraso referente ao valor do serviço referente aos 15 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no subitem 12.1.2.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0107','7','Período de Ajuste no pagamento do serviço de mentoria descumprimento De 1 (um) até 15 (quinze) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor do serviço por dia corrido de atraso. Superior a 15 (quinze) dias Redução de 15% (quinze por cento) do pagamento corridos de atraso referente ao valor do serviço referente aos 15 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no subitem 12.1.2.').
clause_of('c313_2024_et_0107','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0107','et_ocs_313_2024',paragraphs([107])).
et_provenance_page('c313_2024_et_0107','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',108,'Os ajustes de pagamento estabelecidos no subitem 7.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento dos Serviços.').
et_source_item('et_ocs_313_2024',108,'7').
et_source_location('et_ocs_313_2024',108,pages([35])).
et_specification('et_ocs_313_2024',108,'fortinet_firewall_support_and_mentoring','documented_item','Os ajustes de pagamento estabelecidos no subitem 7.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento dos Serviços.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0108','7','Os ajustes de pagamento estabelecidos no subitem 7.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento dos Serviços.').
clause_of('c313_2024_et_0108','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0108','et_ocs_313_2024',paragraphs([108])).
et_provenance_page('c313_2024_et_0108','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',109,'Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
et_source_item('et_ocs_313_2024',109,'7').
et_source_location('et_ocs_313_2024',109,pages([35])).
et_specification('et_ocs_313_2024',109,'fortinet_firewall_support_and_mentoring','documented_item','Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0109','7','Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado.').
clause_of('c313_2024_et_0109','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0109','et_ocs_313_2024',paragraphs([109])).
et_provenance_page('c313_2024_et_0109','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',110,'Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir:').
et_source_item('et_ocs_313_2024',110,'7').
et_source_location('et_ocs_313_2024',110,pages([35])).
et_specification('et_ocs_313_2024',110,'fortinet_firewall_support_and_mentoring','documented_item','Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0110','7','Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir:').
clause_of('c313_2024_et_0110','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0110','et_ocs_313_2024',paragraphs([110])).
et_provenance_page('c313_2024_et_0110','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',111,'Prioridade Descrição').
et_source_item('et_ocs_313_2024',111,'7').
et_source_location('et_ocs_313_2024',111,pages([35])).
et_specification('et_ocs_313_2024',111,'fortinet_firewall_support_and_mentoring','documented_item','Prioridade Descrição').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0111','7','Prioridade Descrição').
clause_of('c313_2024_et_0111','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0111','et_ocs_313_2024',paragraphs([111])).
et_provenance_page('c313_2024_et_0111','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',112,'Chamados referentes a falhas nos VIRTUAL APPLIANCES que resultem em indisponibilidade ALTA ou degradação dos serviços no ambiente de produção.').
et_source_item('et_ocs_313_2024',112,'7').
et_source_location('et_ocs_313_2024',112,pages([35])).
et_specification('et_ocs_313_2024',112,'fortinet_firewall_support_and_mentoring','documented_item','Chamados referentes a falhas nos VIRTUAL APPLIANCES que resultem em indisponibilidade ALTA ou degradação dos serviços no ambiente de produção.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0112','7','Chamados referentes a falhas nos VIRTUAL APPLIANCES que resultem em indisponibilidade ALTA ou degradação dos serviços no ambiente de produção.').
clause_of('c313_2024_et_0112','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0112','et_ocs_313_2024',paragraphs([112])).
et_provenance_page('c313_2024_et_0112','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',113,'Chamados referentes a falhas nos VIRTUAL APPLIANCES que não resultem em MÉDIA indisponibilidade ou degradação dos serviços no ambiente de produção, mas que resultem em degradação ou perda do sistema de alta disponibilidade da solução.').
et_source_item('et_ocs_313_2024',113,'7').
et_source_location('et_ocs_313_2024',113,pages([35])).
et_specification('et_ocs_313_2024',113,'fortinet_firewall_support_and_mentoring','documented_item','Chamados referentes a falhas nos VIRTUAL APPLIANCES que não resultem em MÉDIA indisponibilidade ou degradação dos serviços no ambiente de produção, mas que resultem em degradação ou perda do sistema de alta disponibilidade da solução.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0113','7','Chamados referentes a falhas nos VIRTUAL APPLIANCES que não resultem em MÉDIA indisponibilidade ou degradação dos serviços no ambiente de produção, mas que resultem em degradação ou perda do sistema de alta disponibilidade da solução.').
clause_of('c313_2024_et_0113','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0113','et_ocs_313_2024',paragraphs([113])).
et_provenance_page('c313_2024_et_0113','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',114,'Chamados referentes a pedidos de informações, implantação de VIRTUAL APPLIANCES, ajustes e configurações dos VIRTUAL APPLIANCES não relacionados à indisponibilidade de BAIXA um dos VIRTUAL APPLIANCES ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes e homologação, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
et_source_item('et_ocs_313_2024',114,'7').
et_source_location('et_ocs_313_2024',114,pages([35])).
et_specification('et_ocs_313_2024',114,'fortinet_firewall_support_and_mentoring','documented_item','Chamados referentes a pedidos de informações, implantação de VIRTUAL APPLIANCES, ajustes e configurações dos VIRTUAL APPLIANCES não relacionados à indisponibilidade de BAIXA um dos VIRTUAL APPLIANCES ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes e homologação, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0114','7','Chamados referentes a pedidos de informações, implantação de VIRTUAL APPLIANCES, ajustes e configurações dos VIRTUAL APPLIANCES não relacionados à indisponibilidade de BAIXA um dos VIRTUAL APPLIANCES ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes e homologação, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada.').
clause_of('c313_2024_et_0114','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0114','et_ocs_313_2024',paragraphs([114])).
et_provenance_page('c313_2024_et_0114','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',115,'A cada uma das faixas de prioridade elencadas no item 7.6 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir:').
et_source_item('et_ocs_313_2024',115,'7').
et_source_location('et_ocs_313_2024',115,pages([35])).
et_specification('et_ocs_313_2024',115,'fortinet_firewall_support_and_mentoring','documented_item','A cada uma das faixas de prioridade elencadas no item 7.6 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0115','7','A cada uma das faixas de prioridade elencadas no item 7.6 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir:').
clause_of('c313_2024_et_0115','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0115','et_ocs_313_2024',paragraphs([115])).
et_provenance_page('c313_2024_et_0115','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',116,'Prioridade Tempo de Atendimento/Resolução do Chamado').
et_source_item('et_ocs_313_2024',116,'7').
et_source_location('et_ocs_313_2024',116,pages([35])).
et_specification('et_ocs_313_2024',116,'fortinet_firewall_support_and_mentoring','documented_item','Prioridade Tempo de Atendimento/Resolução do Chamado').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0116','7','Prioridade Tempo de Atendimento/Resolução do Chamado').
clause_of('c313_2024_et_0116','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0116','et_ocs_313_2024',paragraphs([116])).
et_provenance_page('c313_2024_et_0116','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',117,'ALTA Até 4 (quatro) horas corridas da abertura do chamado').
et_source_item('et_ocs_313_2024',117,'7').
et_source_location('et_ocs_313_2024',117,pages([35])).
et_specification('et_ocs_313_2024',117,'fortinet_firewall_support_and_mentoring','documented_item','ALTA Até 4 (quatro) horas corridas da abertura do chamado').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0117','7','ALTA Até 4 (quatro) horas corridas da abertura do chamado').
clause_of('c313_2024_et_0117','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0117','et_ocs_313_2024',paragraphs([117])).
et_provenance_page('c313_2024_et_0117','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',118,'MÉDIA Até 2 (dois) dias corridos da abertura do chamado').
et_source_item('et_ocs_313_2024',118,'7').
et_source_location('et_ocs_313_2024',118,pages([35])).
et_specification('et_ocs_313_2024',118,'fortinet_firewall_support_and_mentoring','documented_item','MÉDIA Até 2 (dois) dias corridos da abertura do chamado').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0118','7','MÉDIA Até 2 (dois) dias corridos da abertura do chamado').
clause_of('c313_2024_et_0118','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0118','et_ocs_313_2024',paragraphs([118])).
et_provenance_page('c313_2024_et_0118','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',119,'BAIXA Até 10 (dez) dias corridos da abertura do chamado').
et_source_item('et_ocs_313_2024',119,'7').
et_source_location('et_ocs_313_2024',119,pages([35])).
et_specification('et_ocs_313_2024',119,'fortinet_firewall_support_and_mentoring','documented_item','BAIXA Até 10 (dez) dias corridos da abertura do chamado').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0119','7','BAIXA Até 10 (dez) dias corridos da abertura do chamado').
clause_of('c313_2024_et_0119','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0119','et_ocs_313_2024',paragraphs([119])).
et_provenance_page('c313_2024_et_0119','et_ocs_313_2024',pages([35])).
et_source_paragraph('et_ocs_313_2024',120,'A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
et_source_item('et_ocs_313_2024',120,'7').
et_source_location('et_ocs_313_2024',120,pages([36])).
et_specification('et_ocs_313_2024',120,'fortinet_firewall_support_and_mentoring','documented_item','A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0120','7','A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade.').
clause_of('c313_2024_et_0120','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0120','et_ocs_313_2024',paragraphs([120])).
et_provenance_page('c313_2024_et_0120','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',121,'Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.6, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
et_source_item('et_ocs_313_2024',121,'7').
et_source_location('et_ocs_313_2024',121,pages([36])).
et_specification('et_ocs_313_2024',121,'fortinet_firewall_support_and_mentoring','documented_item','Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.6, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0121','7','Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.6, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada.').
clause_of('c313_2024_et_0121','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0121','et_ocs_313_2024',paragraphs([121])).
et_provenance_page('c313_2024_et_0121','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',122,'A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
et_source_item('et_ocs_313_2024',122,'7').
et_source_location('et_ocs_313_2024',122,pages([36])).
et_specification('et_ocs_313_2024',122,'fortinet_firewall_support_and_mentoring','documented_item','A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0122','7','A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES.').
clause_of('c313_2024_et_0122','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0122','et_ocs_313_2024',paragraphs([122])).
et_provenance_page('c313_2024_et_0122','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',123,'A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
et_source_item('et_ocs_313_2024',123,'7').
et_source_location('et_ocs_313_2024',123,pages([36])).
et_specification('et_ocs_313_2024',123,'fortinet_firewall_support_and_mentoring','documented_item','A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0123','7','A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA.').
clause_of('c313_2024_et_0123','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0123','et_ocs_313_2024',paragraphs([123])).
et_provenance_page('c313_2024_et_0123','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',124,'O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
et_source_item('et_ocs_313_2024',124,'7').
et_source_location('et_ocs_313_2024',124,pages([36])).
et_specification('et_ocs_313_2024',124,'fortinet_firewall_support_and_mentoring','documented_item','O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0124','7','O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES.').
clause_of('c313_2024_et_0124','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0124','et_ocs_313_2024',paragraphs([124])).
et_provenance_page('c313_2024_et_0124','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',125,'Na hipótese do não atendimento dos prazos estabelecidos no subitem').
et_source_item('et_ocs_313_2024',125,'7').
et_source_location('et_ocs_313_2024',125,pages([36])).
et_specification('et_ocs_313_2024',125,'fortinet_firewall_support_and_mentoring','documented_item','Na hipótese do não atendimento dos prazos estabelecidos no subitem').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0125','7','Na hipótese do não atendimento dos prazos estabelecidos no subitem').
clause_of('c313_2024_et_0125','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0125','et_ocs_313_2024',paragraphs([125])).
et_provenance_page('c313_2024_et_0125','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',126,'7.7 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas nos subitens 7.9.1 a 7.9.3, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico:').
et_source_item('et_ocs_313_2024',126,'7.7').
et_source_location('et_ocs_313_2024',126,pages([36])).
et_specification('et_ocs_313_2024',126,'fortinet_firewall_support_and_mentoring','documented_item','7.7 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas nos subitens 7.9.1 a 7.9.3, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0126','7.7','7.7 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas nos subitens 7.9.1 a 7.9.3, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico:').
clause_of('c313_2024_et_0126','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0126','et_ocs_313_2024',paragraphs([126])).
et_provenance_page('c313_2024_et_0126','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',127,'Prioridade Período de Ajuste no pagamento do serviço de suporte técnico descumprimento por por chamado com nível de serviço não atendido chamado Redução de 7,5% (sete e meio por cento) do pagamento Até 4 (quatro) horas referente ao valor mensal do serviço por hora corrida de corridas de atraso atraso ou fração proporcional. ALTA Redução de 30% (trinta por cento) do pagamento Superior a 4 (quatro) horas referente ao valor mensal do serviço, devido às 4 corridas de atraso primeiras horas corridas de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 15% (quinze por cento) do pagamento Até 2 (dois) dias corridos referente ao valor mensal do serviço por dia corrido de de atraso atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 2 (dois) dias referente ao valor mensal do serviço, devido aos 2 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 3% (três por cento) do pagamento referente Até 10 (dez) dias corridos BAIXA ao valor mensal do serviço por dia corrido de atraso ou de atraso fração proporcional.').
et_source_item('et_ocs_313_2024',127,'7.7').
et_source_location('et_ocs_313_2024',127,pages([36])).
et_specification('et_ocs_313_2024',127,'fortinet_firewall_support_and_mentoring','documented_item','Prioridade Período de Ajuste no pagamento do serviço de suporte técnico descumprimento por por chamado com nível de serviço não atendido chamado Redução de 7,5% (sete e meio por cento) do pagamento Até 4 (quatro) horas referente ao valor mensal do serviço por hora corrida de corridas de atraso atraso ou fração proporcional. ALTA Redução de 30% (trinta por cento) do pagamento Superior a 4 (quatro) horas referente ao valor mensal do serviço, devido às 4 corridas de atraso primeiras horas corridas de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 15% (quinze por cento) do pagamento Até 2 (dois) dias corridos referente ao valor mensal do serviço por dia corrido de de atraso atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 2 (dois) dias referente ao valor mensal do serviço, devido aos 2 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 3% (três por cento) do pagamento referente Até 10 (dez) dias corridos BAIXA ao valor mensal do serviço por dia corrido de atraso ou de atraso fração proporcional.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0127','7.7','Prioridade Período de Ajuste no pagamento do serviço de suporte técnico descumprimento por por chamado com nível de serviço não atendido chamado Redução de 7,5% (sete e meio por cento) do pagamento Até 4 (quatro) horas referente ao valor mensal do serviço por hora corrida de corridas de atraso atraso ou fração proporcional. ALTA Redução de 30% (trinta por cento) do pagamento Superior a 4 (quatro) horas referente ao valor mensal do serviço, devido às 4 corridas de atraso primeiras horas corridas de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 15% (quinze por cento) do pagamento Até 2 (dois) dias corridos referente ao valor mensal do serviço por dia corrido de de atraso atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 2 (dois) dias referente ao valor mensal do serviço, devido aos 2 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 3% (três por cento) do pagamento referente Até 10 (dez) dias corridos BAIXA ao valor mensal do serviço por dia corrido de atraso ou de atraso fração proporcional.').
clause_of('c313_2024_et_0127','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0127','et_ocs_313_2024',paragraphs([127])).
et_provenance_page('c313_2024_et_0127','et_ocs_313_2024',pages([36])).
et_source_paragraph('et_ocs_313_2024',128,'Redução de 30% (trinta por cento) do pagamento Superior a 10 (dez) dias referente ao valor mensal do serviço, devido aos 10 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2.').
et_source_item('et_ocs_313_2024',128,'7.7').
et_source_location('et_ocs_313_2024',128,pages([37])).
et_specification('et_ocs_313_2024',128,'fortinet_firewall_support_and_mentoring','documented_item','Redução de 30% (trinta por cento) do pagamento Superior a 10 (dez) dias referente ao valor mensal do serviço, devido aos 10 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0128','7.7','Redução de 30% (trinta por cento) do pagamento Superior a 10 (dez) dias referente ao valor mensal do serviço, devido aos 10 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2.').
clause_of('c313_2024_et_0128','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0128','et_ocs_313_2024',paragraphs([128])).
et_provenance_page('c313_2024_et_0128','et_ocs_313_2024',pages([37])).
et_source_paragraph('et_ocs_313_2024',129,'O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
et_source_item('et_ocs_313_2024',129,'7.7').
et_source_location('et_ocs_313_2024',129,pages([37])).
et_specification('et_ocs_313_2024',129,'fortinet_firewall_support_and_mentoring','documented_item','O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0129','7.7','O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo:').
clause_of('c313_2024_et_0129','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0129','et_ocs_313_2024',paragraphs([129])).
et_provenance_page('c313_2024_et_0129','et_ocs_313_2024',pages([37])).
et_source_paragraph('et_ocs_313_2024',130,'Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
et_source_item('et_ocs_313_2024',130,'7.7').
et_source_location('et_ocs_313_2024',130,pages([37])).
et_specification('et_ocs_313_2024',130,'fortinet_firewall_support_and_mentoring','documented_item','Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0130','7.7','Os prejuízos concretos que os descumprimentos tenham causado ao BNDES;').
clause_of('c313_2024_et_0130','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0130','et_ocs_313_2024',paragraphs([130])).
et_provenance_page('c313_2024_et_0130','et_ocs_313_2024',pages([37])).
et_source_paragraph('et_ocs_313_2024',131,'A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
et_source_item('et_ocs_313_2024',131,'7.7').
et_source_location('et_ocs_313_2024',131,pages([37])).
et_specification('et_ocs_313_2024',131,'fortinet_firewall_support_and_mentoring','documented_item','A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0131','7.7','A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado.').
clause_of('c313_2024_et_0131','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0131','et_ocs_313_2024',paragraphs([131])).
et_provenance_page('c313_2024_et_0131','et_ocs_313_2024',pages([37])).
et_source_paragraph('et_ocs_313_2024',132,'Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
et_source_item('et_ocs_313_2024',132,'7.7').
et_source_location('et_ocs_313_2024',132,pages([37])).
et_specification('et_ocs_313_2024',132,'fortinet_firewall_support_and_mentoring','documented_item','Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0132','7.7','Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação.').
clause_of('c313_2024_et_0132','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0132','et_ocs_313_2024',paragraphs([132])).
et_provenance_page('c313_2024_et_0132','et_ocs_313_2024',pages([37])).
et_source_paragraph('et_ocs_313_2024',133,'8. PRAZOS E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
et_source_item('et_ocs_313_2024',133,'8').
et_source_location('et_ocs_313_2024',133,pages([37])).
et_specification('et_ocs_313_2024',133,'fortinet_firewall_support_and_mentoring','documented_item','8. PRAZOS E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0133','8','8. PRAZOS E CONDIÇÕES DE ENTREGA E RECEBIMENTO').
clause_of('c313_2024_et_0133','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0133','et_ocs_313_2024',paragraphs([133])).
et_provenance_page('c313_2024_et_0133','et_ocs_313_2024',pages([37])).
et_source_paragraph('et_ocs_313_2024',134,'Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 20 (vinte) dias corridos, a ativação, pelo novo prazo de vigência, do serviço de suporte técnico junto ao fabricante dos virtual appliances listados no item 3, conforme os part numbers listados abaixo, em conjunto com o envio das novas licenças previstas no item 6. Também, a CONTRATADA deverá comprovar que continua credenciada pelo fabricante a prestar o serviço de suporte técnico e atualização, informar os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA, e o nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. ‘lassteag: Doaunerio Colds ~ein 8.300016 Prazo da Restilo: A clade puta do Eta BNDES jews acoso: revs do Sterna BNDES,').
et_source_item('et_ocs_313_2024',134,'8').
et_source_location('et_ocs_313_2024',134,pages([37,38])).
et_specification('et_ocs_313_2024',134,'fortinet_firewall_support_and_mentoring','documented_item','Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 20 (vinte) dias corridos, a ativação, pelo novo prazo de vigência, do serviço de suporte técnico junto ao fabricante dos virtual appliances listados no item 3, conforme os part numbers listados abaixo, em conjunto com o envio das novas licenças previstas no item 6. Também, a CONTRATADA deverá comprovar que continua credenciada pelo fabricante a prestar o serviço de suporte técnico e atualização, informar os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA, e o nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. ‘lassteag: Doaunerio Colds ~ein 8.300016 Prazo da Restilo: A clade puta do Eta BNDES jews acoso: revs do Sterna BNDES,').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0134','8','Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 20 (vinte) dias corridos, a ativação, pelo novo prazo de vigência, do serviço de suporte técnico junto ao fabricante dos virtual appliances listados no item 3, conforme os part numbers listados abaixo, em conjunto com o envio das novas licenças previstas no item 6. Também, a CONTRATADA deverá comprovar que continua credenciada pelo fabricante a prestar o serviço de suporte técnico e atualização, informar os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA, e o nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. ‘lassteag: Doaunerio Colds ~ein 8.300016 Prazo da Restilo: A clade puta do Eta BNDES jews acoso: revs do Sterna BNDES,').
clause_of('c313_2024_et_0134','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0134','et_ocs_313_2024',paragraphs([134])).
et_provenance_page('c313_2024_et_0134','et_ocs_313_2024',pages([37,38])).
et_source_paragraph('et_ocs_313_2024',135,'Serial sku Tipo de Suporte Nivel de Suporte FortiAnalyzer (FAZ1) FortiCare Premium FAZ-VMO0000026356 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026356 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026356 __FC1-10-LVOVM-248-02-DD_ Telephone Support Premium FortiAnalyzer (FAZ2) FortiCare Premium FAZ-VM0000026357 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026357 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026357__FC1-10-LVOVM-248-02-DD_ Telephone Support Premium').
et_source_item('et_ocs_313_2024',135,'8').
et_source_location('et_ocs_313_2024',135,pages([38])).
et_specification('et_ocs_313_2024',135,'fortinet_firewall_support_and_mentoring','documented_item','Serial sku Tipo de Suporte Nivel de Suporte FortiAnalyzer (FAZ1) FortiCare Premium FAZ-VMO0000026356 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026356 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026356 __FC1-10-LVOVM-248-02-DD_ Telephone Support Premium FortiAnalyzer (FAZ2) FortiCare Premium FAZ-VM0000026357 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026357 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026357__FC1-10-LVOVM-248-02-DD_ Telephone Support Premium').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0135','8','Serial sku Tipo de Suporte Nivel de Suporte FortiAnalyzer (FAZ1) FortiCare Premium FAZ-VMO0000026356 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026356 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026356 __FC1-10-LVOVM-248-02-DD_ Telephone Support Premium FortiAnalyzer (FAZ2) FortiCare Premium FAZ-VM0000026357 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026357 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026357__FC1-10-LVOVM-248-02-DD_ Telephone Support Premium').
clause_of('c313_2024_et_0135','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0135','et_ocs_313_2024',paragraphs([135])).
et_provenance_page('c313_2024_et_0135','et_ocs_313_2024',pages([38])).
et_source_paragraph('et_ocs_313_2024',136,'Serial sku Tipo de Suporte Nivel de Suporte FortiManager (FMG1) FortiCare Premium FMG-VMTM20003125 FC1-10-M3004-248-02-60 _ Firmware & General Updates Web/Online FMG-VMTM20003125 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003125_FC1-10-M3004-248-02-60 _ Telephone Support Premium FortiManager (FMG2) FortiCare Premium FMG-VMTM20003128 FC1-10-M3004-248-02-60 Firmware & General Updates Web/Online FMG-VMTM20003128 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003128_FC1-10-M3004-248-02-60__ Telephone Support Premium [Blassiicagao: Documento Cantrolade — Lain 18.303/2016').
et_source_item('et_ocs_313_2024',136,'8').
et_source_location('et_ocs_313_2024',136,pages([38,39])).
et_specification('et_ocs_313_2024',136,'fortinet_firewall_support_and_mentoring','documented_item','Serial sku Tipo de Suporte Nivel de Suporte FortiManager (FMG1) FortiCare Premium FMG-VMTM20003125 FC1-10-M3004-248-02-60 _ Firmware & General Updates Web/Online FMG-VMTM20003125 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003125_FC1-10-M3004-248-02-60 _ Telephone Support Premium FortiManager (FMG2) FortiCare Premium FMG-VMTM20003128 FC1-10-M3004-248-02-60 Firmware & General Updates Web/Online FMG-VMTM20003128 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003128_FC1-10-M3004-248-02-60__ Telephone Support Premium [Blassiicagao: Documento Cantrolade — Lain 18.303/2016').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0136','8','Serial sku Tipo de Suporte Nivel de Suporte FortiManager (FMG1) FortiCare Premium FMG-VMTM20003125 FC1-10-M3004-248-02-60 _ Firmware & General Updates Web/Online FMG-VMTM20003125 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003125_FC1-10-M3004-248-02-60 _ Telephone Support Premium FortiManager (FMG2) FortiCare Premium FMG-VMTM20003128 FC1-10-M3004-248-02-60 Firmware & General Updates Web/Online FMG-VMTM20003128 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003128_FC1-10-M3004-248-02-60__ Telephone Support Premium [Blassiicagao: Documento Cantrolade — Lain 18.303/2016').
clause_of('c313_2024_et_0136','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0136','et_ocs_313_2024',paragraphs([136])).
et_provenance_page('c313_2024_et_0136','et_ocs_313_2024',pages([38,39])).
et_source_paragraph('et_ocs_313_2024',137,'Prazo da Restrigdo: Al a data de pubieagdo do Ea BNDES _fresticio de scesso:Enpreses do Sse BNDES, Serial sku Tipo de Suporte Nivel de Suporte FortiGate DESUL FortiCare Premium FGVMO1TM20001957 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVM01TM20001957 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO01TM20001957 FC-10-FVM01-248-02-60 _ Telephone Support Premium FGVM01TM20001957 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001957_ FC-10-FVM01-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DEREG Fortiare Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001958 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001958_FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DENOR FortiCare Premium FGVMO1TM20001959 FC-10-FVM01-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001959 FC-10-FVM01-248-02-60 _ Enhanced Support Premium FGVMO01TM20001959 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001959 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001959_FC-10-FVMO1-108-02-12 __ FortiGuard IPS Service Web/Online FortiGate HOM FortiCare Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Firmware & General Updates Web/Online FGVMO020000115804 FC-10-FVM02-248-02-60 _ Enhanced Support Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Telephone Support Premium FGVM020000115804__FC-10-FVM02-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD1 FortiCare Premium FGVM160000117361 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117361 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117361 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117361 FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FGVM160000117361__FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD2 FortiCare Premium FGVM160000117370 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117370 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117370 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117370 FC-10-FVM16-108-02-12 __ FortiGuard IPS Service Web/Online FGVM160000117370 _FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online').
et_source_item('et_ocs_313_2024',137,'8').
et_source_location('et_ocs_313_2024',137,pages([39])).
et_specification('et_ocs_313_2024',137,'fortinet_firewall_support_and_mentoring','documented_item','Prazo da Restrigdo: Al a data de pubieagdo do Ea BNDES _fresticio de scesso:Enpreses do Sse BNDES, Serial sku Tipo de Suporte Nivel de Suporte FortiGate DESUL FortiCare Premium FGVMO1TM20001957 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVM01TM20001957 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO01TM20001957 FC-10-FVM01-248-02-60 _ Telephone Support Premium FGVM01TM20001957 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001957_ FC-10-FVM01-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DEREG Fortiare Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001958 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001958_FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DENOR FortiCare Premium FGVMO1TM20001959 FC-10-FVM01-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001959 FC-10-FVM01-248-02-60 _ Enhanced Support Premium FGVMO01TM20001959 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001959 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001959_FC-10-FVMO1-108-02-12 __ FortiGuard IPS Service Web/Online FortiGate HOM FortiCare Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Firmware & General Updates Web/Online FGVMO020000115804 FC-10-FVM02-248-02-60 _ Enhanced Support Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Telephone Support Premium FGVM020000115804__FC-10-FVM02-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD1 FortiCare Premium FGVM160000117361 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117361 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117361 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117361 FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FGVM160000117361__FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD2 FortiCare Premium FGVM160000117370 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117370 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117370 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117370 FC-10-FVM16-108-02-12 __ FortiGuard IPS Service Web/Online FGVM160000117370 _FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0137','8','Prazo da Restrigdo: Al a data de pubieagdo do Ea BNDES _fresticio de scesso:Enpreses do Sse BNDES, Serial sku Tipo de Suporte Nivel de Suporte FortiGate DESUL FortiCare Premium FGVMO1TM20001957 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVM01TM20001957 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO01TM20001957 FC-10-FVM01-248-02-60 _ Telephone Support Premium FGVM01TM20001957 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001957_ FC-10-FVM01-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DEREG Fortiare Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001958 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001958_FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DENOR FortiCare Premium FGVMO1TM20001959 FC-10-FVM01-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001959 FC-10-FVM01-248-02-60 _ Enhanced Support Premium FGVMO01TM20001959 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001959 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001959_FC-10-FVMO1-108-02-12 __ FortiGuard IPS Service Web/Online FortiGate HOM FortiCare Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Firmware & General Updates Web/Online FGVMO020000115804 FC-10-FVM02-248-02-60 _ Enhanced Support Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Telephone Support Premium FGVM020000115804__FC-10-FVM02-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD1 FortiCare Premium FGVM160000117361 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117361 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117361 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117361 FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FGVM160000117361__FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD2 FortiCare Premium FGVM160000117370 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117370 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117370 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117370 FC-10-FVM16-108-02-12 __ FortiGuard IPS Service Web/Online FGVM160000117370 _FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online').
clause_of('c313_2024_et_0137','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0137','et_ocs_313_2024',paragraphs([137])).
et_provenance_page('c313_2024_et_0137','et_ocs_313_2024',pages([39])).
et_source_paragraph('et_ocs_313_2024',138,'8.2. Os part number listados na tabela acima poderao ser ajustados de').
et_source_item('et_ocs_313_2024',138,'8.2').
et_source_location('et_ocs_313_2024',138,pages([39])).
et_specification('et_ocs_313_2024',138,'fortinet_firewall_support_and_mentoring','documented_item','8.2. Os part number listados na tabela acima poderao ser ajustados de').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0138','8.2','8.2. Os part number listados na tabela acima poderao ser ajustados de').
clause_of('c313_2024_et_0138','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0138','et_ocs_313_2024',paragraphs([138])).
et_provenance_page('c313_2024_et_0138','et_ocs_313_2024',pages([39])).
et_source_paragraph('et_ocs_313_2024',139,'8.3.').
et_source_item('et_ocs_313_2024',139,'8.2').
et_source_location('et_ocs_313_2024',139,pages([39])).
et_specification('et_ocs_313_2024',139,'fortinet_firewall_support_and_mentoring','documented_item','8.3.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0139','8.2','8.3.').
clause_of('c313_2024_et_0139','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0139','et_ocs_313_2024',paragraphs([139])).
et_provenance_page('c313_2024_et_0139','et_ocs_313_2024',pages([39])).
et_source_paragraph('et_ocs_313_2024',140,'maneira justificada no caso de modificagdes nos cédigos feitas por parte do préprio fabricante.').
et_source_item('et_ocs_313_2024',140,'8.2').
et_source_location('et_ocs_313_2024',140,pages([39])).
et_specification('et_ocs_313_2024',140,'fortinet_firewall_support_and_mentoring','documented_item','maneira justificada no caso de modificagdes nos cédigos feitas por parte do préprio fabricante.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0140','8.2','maneira justificada no caso de modificagdes nos cédigos feitas por parte do préprio fabricante.').
clause_of('c313_2024_et_0140','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0140','et_ocs_313_2024',paragraphs([140])).
et_provenance_page('c313_2024_et_0140','et_ocs_313_2024',pages([39])).
et_source_paragraph('et_ocs_313_2024',141,'Entregues os itens listados acima e os previstos no item 6, o Gestor do CONTRATO do BNDES verificaraé a sua conformidade com as especificagdes previstas no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessérios.').
et_source_item('et_ocs_313_2024',141,'8.2').
et_source_location('et_ocs_313_2024',141,pages([39])).
et_specification('et_ocs_313_2024',141,'fortinet_firewall_support_and_mentoring','documented_item','Entregues os itens listados acima e os previstos no item 6, o Gestor do CONTRATO do BNDES verificaraé a sua conformidade com as especificagdes previstas no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessérios.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0141','8.2','Entregues os itens listados acima e os previstos no item 6, o Gestor do CONTRATO do BNDES verificaraé a sua conformidade com as especificagdes previstas no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessérios.').
clause_of('c313_2024_et_0141','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0141','et_ocs_313_2024',paragraphs([141])).
et_provenance_page('c313_2024_et_0141','et_ocs_313_2024',pages([39])).
et_source_paragraph('et_ocs_313_2024',142,'Verificado, pelo Gestor, o atendimento às condições supracitadas, será emitido o “Termo de Recebimento das Licenças” para autorizar o pagamento das novas licenças, nos termos do item 6 destas especificações técnicas, e autorizar o início dos pagamentos mensais do serviço de suporte, conforme previsto no item 4 destas especificações técnicas.').
et_source_item('et_ocs_313_2024',142,'8.2').
et_source_location('et_ocs_313_2024',142,pages([40])).
et_specification('et_ocs_313_2024',142,'fortinet_firewall_support_and_mentoring','documented_item','Verificado, pelo Gestor, o atendimento às condições supracitadas, será emitido o “Termo de Recebimento das Licenças” para autorizar o pagamento das novas licenças, nos termos do item 6 destas especificações técnicas, e autorizar o início dos pagamentos mensais do serviço de suporte, conforme previsto no item 4 destas especificações técnicas.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0142','8.2','Verificado, pelo Gestor, o atendimento às condições supracitadas, será emitido o “Termo de Recebimento das Licenças” para autorizar o pagamento das novas licenças, nos termos do item 6 destas especificações técnicas, e autorizar o início dos pagamentos mensais do serviço de suporte, conforme previsto no item 4 destas especificações técnicas.').
clause_of('c313_2024_et_0142','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0142','et_ocs_313_2024',paragraphs([142])).
et_provenance_page('c313_2024_et_0142','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',143,'9. PROPOSTA DE PREÇOS').
et_source_item('et_ocs_313_2024',143,'9').
et_source_location('et_ocs_313_2024',143,pages([40])).
et_specification('et_ocs_313_2024',143,'fortinet_firewall_support_and_mentoring','documented_item','9. PROPOSTA DE PREÇOS').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0143','9','9. PROPOSTA DE PREÇOS').
clause_of('c313_2024_et_0143','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0143','et_ocs_313_2024',paragraphs([143])).
et_provenance_page('c313_2024_et_0143','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',144,'O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico, compreendendo o fornecimento, a instalação e os demais serviços dos objetos da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, bem como o serviço de mentoria, de acordo com as exigências do edital e seus anexos.').
et_source_item('et_ocs_313_2024',144,'9').
et_source_location('et_ocs_313_2024',144,pages([40])).
et_specification('et_ocs_313_2024',144,'fortinet_firewall_support_and_mentoring','documented_item','O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico, compreendendo o fornecimento, a instalação e os demais serviços dos objetos da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, bem como o serviço de mentoria, de acordo com as exigências do edital e seus anexos.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0144','9','O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico, compreendendo o fornecimento, a instalação e os demais serviços dos objetos da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, bem como o serviço de mentoria, de acordo com as exigências do edital e seus anexos.').
clause_of('c313_2024_et_0144','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0144','et_ocs_313_2024',paragraphs([144])).
et_provenance_page('c313_2024_et_0144','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',145,'Os preços deverão ser preenchidos conforme o respectivo modelo de planilha de preços constante no Edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
et_source_item('et_ocs_313_2024',145,'9').
et_source_location('et_ocs_313_2024',145,pages([40])).
et_specification('et_ocs_313_2024',145,'fortinet_firewall_support_and_mentoring','documented_item','Os preços deverão ser preenchidos conforme o respectivo modelo de planilha de preços constante no Edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0145','9','Os preços deverão ser preenchidos conforme o respectivo modelo de planilha de preços constante no Edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante.').
clause_of('c313_2024_et_0145','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0145','et_ocs_313_2024',paragraphs([145])).
et_provenance_page('c313_2024_et_0145','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',146,'As descrições constantes na planilha de preços anexa ao Edital estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, virtual appliances, softwares e serviços a serem fornecidos.').
et_source_item('et_ocs_313_2024',146,'9').
et_source_location('et_ocs_313_2024',146,pages([40])).
et_specification('et_ocs_313_2024',146,'fortinet_firewall_support_and_mentoring','documented_item','As descrições constantes na planilha de preços anexa ao Edital estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, virtual appliances, softwares e serviços a serem fornecidos.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0146','9','As descrições constantes na planilha de preços anexa ao Edital estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, virtual appliances, softwares e serviços a serem fornecidos.').
clause_of('c313_2024_et_0146','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0146','et_ocs_313_2024',paragraphs([146])).
et_provenance_page('c313_2024_et_0146','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',147,'O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de mentoria e suporte técnico por 5 (cinco) anos, com atualização de software, conforme a Planilha de Formação de Preços contida no Edital.').
et_source_item('et_ocs_313_2024',147,'9').
et_source_location('et_ocs_313_2024',147,pages([40])).
et_specification('et_ocs_313_2024',147,'fortinet_firewall_support_and_mentoring','documented_item','O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de mentoria e suporte técnico por 5 (cinco) anos, com atualização de software, conforme a Planilha de Formação de Preços contida no Edital.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0147','9','O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de mentoria e suporte técnico por 5 (cinco) anos, com atualização de software, conforme a Planilha de Formação de Preços contida no Edital.').
clause_of('c313_2024_et_0147','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0147','et_ocs_313_2024',paragraphs([147])).
et_provenance_page('c313_2024_et_0147','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',148,'As LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços, fornecida junto ao Edital.').
et_source_item('et_ocs_313_2024',148,'9').
et_source_location('et_ocs_313_2024',148,pages([40])).
et_specification('et_ocs_313_2024',148,'fortinet_firewall_support_and_mentoring','documented_item','As LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços, fornecida junto ao Edital.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0148','9','As LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços, fornecida junto ao Edital.').
clause_of('c313_2024_et_0148','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0148','et_ocs_313_2024',paragraphs([148])).
et_provenance_page('c313_2024_et_0148','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',149,'Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
et_source_item('et_ocs_313_2024',149,'9').
et_source_location('et_ocs_313_2024',149,pages([40])).
et_specification('et_ocs_313_2024',149,'fortinet_firewall_support_and_mentoring','documented_item','Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0149','9','Serão exigidos, para aceitação da proposta, os seguintes requisitos:').
clause_of('c313_2024_et_0149','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0149','et_ocs_313_2024',paragraphs([149])).
et_provenance_page('c313_2024_et_0149','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',150,'Entrega da Planilha de Formação de Preços, conforme modelo fornecido junto ao Edital, devidamente preenchida;').
et_source_item('et_ocs_313_2024',150,'9').
et_source_location('et_ocs_313_2024',150,pages([40])).
et_specification('et_ocs_313_2024',150,'fortinet_firewall_support_and_mentoring','documented_item','Entrega da Planilha de Formação de Preços, conforme modelo fornecido junto ao Edital, devidamente preenchida;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0150','9','Entrega da Planilha de Formação de Preços, conforme modelo fornecido junto ao Edital, devidamente preenchida;').
clause_of('c313_2024_et_0150','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0150','et_ocs_313_2024',paragraphs([150])).
et_provenance_page('c313_2024_et_0150','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',151,'Declaração de que os serviços de suporte técnico serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todos os softwares fornecidos, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos produtos ofertados, conforme modelo fornecido junto ao edital.').
et_source_item('et_ocs_313_2024',151,'9').
et_source_location('et_ocs_313_2024',151,pages([40])).
et_specification('et_ocs_313_2024',151,'fortinet_firewall_support_and_mentoring','documented_item','Declaração de que os serviços de suporte técnico serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todos os softwares fornecidos, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos produtos ofertados, conforme modelo fornecido junto ao edital.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0151','9','Declaração de que os serviços de suporte técnico serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todos os softwares fornecidos, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos produtos ofertados, conforme modelo fornecido junto ao edital.').
clause_of('c313_2024_et_0151','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0151','et_ocs_313_2024',paragraphs([151])).
et_provenance_page('c313_2024_et_0151','et_ocs_313_2024',pages([40])).
et_source_paragraph('et_ocs_313_2024',152,'Documento contendo, obrigatoriamente, a descrição detalhada do contrato de suporte ofertado e licenças fornecidas em atendimento ao objeto da licitação.').
et_source_item('et_ocs_313_2024',152,'9').
et_source_location('et_ocs_313_2024',152,pages([41])).
et_specification('et_ocs_313_2024',152,'fortinet_firewall_support_and_mentoring','documented_item','Documento contendo, obrigatoriamente, a descrição detalhada do contrato de suporte ofertado e licenças fornecidas em atendimento ao objeto da licitação.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0152','9','Documento contendo, obrigatoriamente, a descrição detalhada do contrato de suporte ofertado e licenças fornecidas em atendimento ao objeto da licitação.').
clause_of('c313_2024_et_0152','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0152','et_ocs_313_2024',paragraphs([152])).
et_provenance_page('c313_2024_et_0152','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',153,'É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
et_source_item('et_ocs_313_2024',153,'9').
et_source_location('et_ocs_313_2024',153,pages([41])).
et_specification('et_ocs_313_2024',153,'fortinet_firewall_support_and_mentoring','documented_item','É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0153','9','É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados.').
clause_of('c313_2024_et_0153','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0153','et_ocs_313_2024',paragraphs([153])).
et_provenance_page('c313_2024_et_0153','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',154,'10. ATESTADO DE CAPACIDADE TÉCNICA').
et_source_item('et_ocs_313_2024',154,'10').
et_source_location('et_ocs_313_2024',154,pages([41])).
et_specification('et_ocs_313_2024',154,'fortinet_firewall_support_and_mentoring','documented_item','10. ATESTADO DE CAPACIDADE TÉCNICA').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0154','10','10. ATESTADO DE CAPACIDADE TÉCNICA').
clause_of('c313_2024_et_0154','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0154','et_ocs_313_2024',paragraphs([154])).
et_provenance_page('c313_2024_et_0154','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',155,'O Licitante que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido Licitante executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital.').
et_source_item('et_ocs_313_2024',155,'10').
et_source_location('et_ocs_313_2024',155,pages([41])).
et_specification('et_ocs_313_2024',155,'fortinet_firewall_support_and_mentoring','documented_item','O Licitante que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido Licitante executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0155','10','O Licitante que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido Licitante executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital.').
clause_of('c313_2024_et_0155','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0155','et_ocs_313_2024',paragraphs([155])).
et_provenance_page('c313_2024_et_0155','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',156,'Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar:').
et_source_item('et_ocs_313_2024',156,'10').
et_source_location('et_ocs_313_2024',156,pages([41])).
et_specification('et_ocs_313_2024',156,'fortinet_firewall_support_and_mentoring','documented_item','Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0156','10','Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar:').
clause_of('c313_2024_et_0156','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0156','et_ocs_313_2024',paragraphs([156])).
et_provenance_page('c313_2024_et_0156','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',157,'Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução de firewall Fortinet instalado em cluster e uma solução de logs FortiAnalyzer instalada em cluster por, pelo menos, 12 (doze) meses;').
et_source_item('et_ocs_313_2024',157,'10').
et_source_location('et_ocs_313_2024',157,pages([41])).
et_specification('et_ocs_313_2024',157,'fortinet_firewall_support_and_mentoring','documented_item','Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução de firewall Fortinet instalado em cluster e uma solução de logs FortiAnalyzer instalada em cluster por, pelo menos, 12 (doze) meses;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0157','10','Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução de firewall Fortinet instalado em cluster e uma solução de logs FortiAnalyzer instalada em cluster por, pelo menos, 12 (doze) meses;').
clause_of('c313_2024_et_0157','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0157','et_ocs_313_2024',paragraphs([157])).
et_provenance_page('c313_2024_et_0157','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',158,'Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço.').
et_source_item('et_ocs_313_2024',158,'10').
et_source_location('et_ocs_313_2024',158,pages([41])).
et_specification('et_ocs_313_2024',158,'fortinet_firewall_support_and_mentoring','documented_item','Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0158','10','Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço.').
clause_of('c313_2024_et_0158','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0158','et_ocs_313_2024',paragraphs([158])).
et_provenance_page('c313_2024_et_0158','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',159,'Cada atestado deverá conter as seguintes informações mínimas:').
et_source_item('et_ocs_313_2024',159,'10').
et_source_location('et_ocs_313_2024',159,pages([41])).
et_specification('et_ocs_313_2024',159,'fortinet_firewall_support_and_mentoring','documented_item','Cada atestado deverá conter as seguintes informações mínimas:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0159','10','Cada atestado deverá conter as seguintes informações mínimas:').
clause_of('c313_2024_et_0159','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0159','et_ocs_313_2024',paragraphs([159])).
et_provenance_page('c313_2024_et_0159','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',160,'CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
et_source_item('et_ocs_313_2024',160,'10').
et_source_location('et_ocs_313_2024',160,pages([41])).
et_specification('et_ocs_313_2024',160,'fortinet_firewall_support_and_mentoring','documented_item','CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0160','10','CNPJ, nome comercial, endereço e telefone da sociedade atestante;').
clause_of('c313_2024_et_0160','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0160','et_ocs_313_2024',paragraphs([160])).
et_provenance_page('c313_2024_et_0160','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',161,'Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado;').
et_source_item('et_ocs_313_2024',161,'10').
et_source_location('et_ocs_313_2024',161,pages([41])).
et_specification('et_ocs_313_2024',161,'fortinet_firewall_support_and_mentoring','documented_item','Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0161','10','Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado;').
clause_of('c313_2024_et_0161','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0161','et_ocs_313_2024',paragraphs([161])).
et_provenance_page('c313_2024_et_0161','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',162,'O período de execução do serviço;').
et_source_item('et_ocs_313_2024',162,'10').
et_source_location('et_ocs_313_2024',162,pages([41])).
et_specification('et_ocs_313_2024',162,'fortinet_firewall_support_and_mentoring','documented_item','O período de execução do serviço;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0162','10','O período de execução do serviço;').
clause_of('c313_2024_et_0162','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0162','et_ocs_313_2024',paragraphs([162])).
et_provenance_page('c313_2024_et_0162','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',163,'Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
et_source_item('et_ocs_313_2024',163,'10').
et_source_location('et_ocs_313_2024',163,pages([41])).
et_specification('et_ocs_313_2024',163,'fortinet_firewall_support_and_mentoring','documented_item','Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0163','10','Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado;').
clause_of('c313_2024_et_0163','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0163','et_ocs_313_2024',paragraphs([163])).
et_provenance_page('c313_2024_et_0163','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',164,'Data da emissão do atestado; e').
et_source_item('et_ocs_313_2024',164,'10').
et_source_location('et_ocs_313_2024',164,pages([41])).
et_specification('et_ocs_313_2024',164,'fortinet_firewall_support_and_mentoring','documented_item','Data da emissão do atestado; e').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0164','10','Data da emissão do atestado; e').
clause_of('c313_2024_et_0164','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0164','et_ocs_313_2024',paragraphs([164])).
et_provenance_page('c313_2024_et_0164','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',165,'Assinatura do representante da sociedade atestante.').
et_source_item('et_ocs_313_2024',165,'10').
et_source_location('et_ocs_313_2024',165,pages([41])).
et_specification('et_ocs_313_2024',165,'fortinet_firewall_support_and_mentoring','documented_item','Assinatura do representante da sociedade atestante.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0165','10','Assinatura do representante da sociedade atestante.').
clause_of('c313_2024_et_0165','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0165','et_ocs_313_2024',paragraphs([165])).
et_provenance_page('c313_2024_et_0165','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',166,'Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano.').
et_source_item('et_ocs_313_2024',166,'10').
et_source_location('et_ocs_313_2024',166,pages([41])).
et_specification('et_ocs_313_2024',166,'fortinet_firewall_support_and_mentoring','documented_item','Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0166','10','Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano.').
clause_of('c313_2024_et_0166','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0166','et_ocs_313_2024',paragraphs([166])).
et_provenance_page('c313_2024_et_0166','et_ocs_313_2024',pages([41])).
et_source_paragraph('et_ocs_313_2024',167,'Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas.').
et_source_item('et_ocs_313_2024',167,'10').
et_source_location('et_ocs_313_2024',167,pages([42])).
et_specification('et_ocs_313_2024',167,'fortinet_firewall_support_and_mentoring','documented_item','Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0167','10','Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas.').
clause_of('c313_2024_et_0167','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0167','et_ocs_313_2024',paragraphs([167])).
et_provenance_page('c313_2024_et_0167','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',168,'11. PAGAMENTOS').
et_source_item('et_ocs_313_2024',168,'11').
et_source_location('et_ocs_313_2024',168,pages([42])).
et_specification('et_ocs_313_2024',168,'fortinet_firewall_support_and_mentoring','documented_item','11. PAGAMENTOS').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0168','11','11. PAGAMENTOS').
clause_of('c313_2024_et_0168','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0168','et_ocs_313_2024',paragraphs([168])).
et_provenance_page('c313_2024_et_0168','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',169,'O valor referente às novas licenças poderá ser faturado após emissão do “Termo de Recebimento das Licenças”, conforme previsto no item 8.4.').
et_source_item('et_ocs_313_2024',169,'11').
et_source_location('et_ocs_313_2024',169,pages([42])).
et_specification('et_ocs_313_2024',169,'fortinet_firewall_support_and_mentoring','documented_item','O valor referente às novas licenças poderá ser faturado após emissão do “Termo de Recebimento das Licenças”, conforme previsto no item 8.4.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0169','11','O valor referente às novas licenças poderá ser faturado após emissão do “Termo de Recebimento das Licenças”, conforme previsto no item 8.4.').
clause_of('c313_2024_et_0169','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0169','et_ocs_313_2024',paragraphs([169])).
et_provenance_page('c313_2024_et_0169','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',170,'Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico mensal contratado:').
et_source_item('et_ocs_313_2024',170,'11').
et_source_location('et_ocs_313_2024',170,pages([42])).
et_specification('et_ocs_313_2024',170,'fortinet_firewall_support_and_mentoring','documented_item','Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico mensal contratado:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0170','11','Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico mensal contratado:').
clause_of('c313_2024_et_0170','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0170','et_ocs_313_2024',paragraphs([170])).
et_provenance_page('c313_2024_et_0170','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',171,'O Serviço de Suporte poderá ser faturado após cumprido o disposto no item 8.').
et_source_item('et_ocs_313_2024',171,'11').
et_source_location('et_ocs_313_2024',171,pages([42])).
et_specification('et_ocs_313_2024',171,'fortinet_firewall_support_and_mentoring','documented_item','O Serviço de Suporte poderá ser faturado após cumprido o disposto no item 8.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0171','11','O Serviço de Suporte poderá ser faturado após cumprido o disposto no item 8.').
clause_of('c313_2024_et_0171','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0171','et_ocs_313_2024',paragraphs([171])).
et_provenance_page('c313_2024_et_0171','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',172,'O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.10 e 7.11, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
et_source_item('et_ocs_313_2024',172,'11').
et_source_location('et_ocs_313_2024',172,pages([42])).
et_specification('et_ocs_313_2024',172,'fortinet_firewall_support_and_mentoring','documented_item','O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.10 e 7.11, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0172','11','O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.10 e 7.11, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado;').
clause_of('c313_2024_et_0172','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0172','et_ocs_313_2024',paragraphs([172])).
et_provenance_page('c313_2024_et_0172','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',173,'A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
et_source_item('et_ocs_313_2024',173,'11').
et_source_location('et_ocs_313_2024',173,pages([42])).
et_specification('et_ocs_313_2024',173,'fortinet_firewall_support_and_mentoring','documented_item','A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0173','11','A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço.').
clause_of('c313_2024_et_0173','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0173','et_ocs_313_2024',paragraphs([173])).
et_provenance_page('c313_2024_et_0173','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',174,'No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
et_source_item('et_ocs_313_2024',174,'11').
et_source_location('et_ocs_313_2024',174,pages([42])).
et_specification('et_ocs_313_2024',174,'fortinet_firewall_support_and_mentoring','documented_item','No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0174','11','No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada.').
clause_of('c313_2024_et_0174','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0174','et_ocs_313_2024',paragraphs([174])).
et_provenance_page('c313_2024_et_0174','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',175,'O Serviço de mentoria poderá ser faturado após a emissão do “Termo de Recebimento do Serviço de Mentoria”.').
et_source_item('et_ocs_313_2024',175,'11').
et_source_location('et_ocs_313_2024',175,pages([42])).
et_specification('et_ocs_313_2024',175,'fortinet_firewall_support_and_mentoring','documented_item','O Serviço de mentoria poderá ser faturado após a emissão do “Termo de Recebimento do Serviço de Mentoria”.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0175','11','O Serviço de mentoria poderá ser faturado após a emissão do “Termo de Recebimento do Serviço de Mentoria”.').
clause_of('c313_2024_et_0175','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0175','et_ocs_313_2024',paragraphs([175])).
et_provenance_page('c313_2024_et_0175','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',176,'A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
et_source_item('et_ocs_313_2024',176,'11').
et_source_location('et_ocs_313_2024',176,pages([42])).
et_specification('et_ocs_313_2024',176,'fortinet_firewall_support_and_mentoring','documented_item','A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0176','11','A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO.').
clause_of('c313_2024_et_0176','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0176','et_ocs_313_2024',paragraphs([176])).
et_provenance_page('c313_2024_et_0176','et_ocs_313_2024',pages([42])).
et_source_paragraph('et_ocs_313_2024',177,'12. PENALIDADES').
et_source_item('et_ocs_313_2024',177,'12').
et_source_location('et_ocs_313_2024',177,pages([43])).
et_specification('et_ocs_313_2024',177,'fortinet_firewall_support_and_mentoring','documented_item','12. PENALIDADES').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0177','12','12. PENALIDADES').
clause_of('c313_2024_et_0177','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0177','et_ocs_313_2024',paragraphs([177])).
et_provenance_page('c313_2024_et_0177','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',178,'Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
et_source_item('et_ocs_313_2024',178,'12').
et_source_location('et_ocs_313_2024',178,pages([43])).
et_specification('et_ocs_313_2024',178,'fortinet_firewall_support_and_mentoring','documented_item','Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0178','12','Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades:').
clause_of('c313_2024_et_0178','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0178','et_ocs_313_2024',paragraphs([178])).
et_provenance_page('c313_2024_et_0178','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',179,'Advertência;').
et_source_item('et_ocs_313_2024',179,'12').
et_source_location('et_ocs_313_2024',179,pages([43])).
et_specification('et_ocs_313_2024',179,'fortinet_firewall_support_and_mentoring','documented_item','Advertência;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0179','12','Advertência;').
clause_of('c313_2024_et_0179','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0179','et_ocs_313_2024',paragraphs([179])).
et_provenance_page('c313_2024_et_0179','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',180,'Multa de até 10% (dez por cento) do valor global do CONTRATO, conforme previsão constante nos subitens 7.3 e 7.10;').
et_source_item('et_ocs_313_2024',180,'12').
et_source_location('et_ocs_313_2024',180,pages([43])).
et_specification('et_ocs_313_2024',180,'fortinet_firewall_support_and_mentoring','documented_item','Multa de até 10% (dez por cento) do valor global do CONTRATO, conforme previsão constante nos subitens 7.3 e 7.10;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0180','12','Multa de até 10% (dez por cento) do valor global do CONTRATO, conforme previsão constante nos subitens 7.3 e 7.10;').
clause_of('c313_2024_et_0180','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0180','et_ocs_313_2024',paragraphs([180])).
et_provenance_page('c313_2024_et_0180','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',181,'Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas.').
et_source_item('et_ocs_313_2024',181,'12').
et_source_location('et_ocs_313_2024',181,pages([43])).
et_specification('et_ocs_313_2024',181,'fortinet_firewall_support_and_mentoring','documented_item','Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0181','12','Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas.').
clause_of('c313_2024_et_0181','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0181','et_ocs_313_2024',paragraphs([181])).
et_provenance_page('c313_2024_et_0181','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',182,'Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
et_source_item('et_ocs_313_2024',182,'12').
et_source_location('et_ocs_313_2024',182,pages([43])).
et_specification('et_ocs_313_2024',182,'fortinet_firewall_support_and_mentoring','documented_item','Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0182','12','Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração.').
clause_of('c313_2024_et_0182','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0182','et_ocs_313_2024',paragraphs([182])).
et_provenance_page('c313_2024_et_0182','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',183,'O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
et_source_item('et_ocs_313_2024',183,'12').
et_source_location('et_ocs_313_2024',183,pages([43])).
et_specification('et_ocs_313_2024',183,'fortinet_firewall_support_and_mentoring','documented_item','O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0183','12','O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO.').
clause_of('c313_2024_et_0183','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0183','et_ocs_313_2024',paragraphs([183])).
et_provenance_page('c313_2024_et_0183','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',184,'13. GARANTIA CONTRATUAL').
et_source_item('et_ocs_313_2024',184,'13').
et_source_location('et_ocs_313_2024',184,pages([43])).
et_specification('et_ocs_313_2024',184,'fortinet_firewall_support_and_mentoring','documented_item','13. GARANTIA CONTRATUAL').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0184','13','13. GARANTIA CONTRATUAL').
clause_of('c313_2024_et_0184','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0184','et_ocs_313_2024',paragraphs([184])).
et_provenance_page('c313_2024_et_0184','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',185,'A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
et_source_item('et_ocs_313_2024',185,'13').
et_source_location('et_ocs_313_2024',185,pages([43])).
et_specification('et_ocs_313_2024',185,'fortinet_firewall_support_and_mentoring','documented_item','A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0185','13','A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016.').
clause_of('c313_2024_et_0185','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0185','et_ocs_313_2024',paragraphs([185])).
et_provenance_page('c313_2024_et_0185','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',186,'14. VIGÊNCIA CONTRATUAL').
et_source_item('et_ocs_313_2024',186,'14').
et_source_location('et_ocs_313_2024',186,pages([43])).
et_specification('et_ocs_313_2024',186,'fortinet_firewall_support_and_mentoring','documented_item','14. VIGÊNCIA CONTRATUAL').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0186','14','14. VIGÊNCIA CONTRATUAL').
clause_of('c313_2024_et_0186','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0186','et_ocs_313_2024',paragraphs([186])).
et_provenance_page('c313_2024_et_0186','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',187,'Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será de 5 (cinco) anos contados a partir de 28/09/2024 ou da data de assinatura do CONTRATO, o que ocorrer por último.').
et_source_item('et_ocs_313_2024',187,'14').
et_source_location('et_ocs_313_2024',187,pages([43])).
et_specification('et_ocs_313_2024',187,'fortinet_firewall_support_and_mentoring','documented_item','Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será de 5 (cinco) anos contados a partir de 28/09/2024 ou da data de assinatura do CONTRATO, o que ocorrer por último.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0187','14','Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será de 5 (cinco) anos contados a partir de 28/09/2024 ou da data de assinatura do CONTRATO, o que ocorrer por último.').
clause_of('c313_2024_et_0187','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0187','et_ocs_313_2024',paragraphs([187])).
et_provenance_page('c313_2024_et_0187','et_ocs_313_2024',pages([43])).
et_source_paragraph('et_ocs_313_2024',188,'15. REAJUSTE').
et_source_item('et_ocs_313_2024',188,'15').
et_source_location('et_ocs_313_2024',188,pages([44])).
et_specification('et_ocs_313_2024',188,'fortinet_firewall_support_and_mentoring','documented_item','15. REAJUSTE').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0188','15','15. REAJUSTE').
clause_of('c313_2024_et_0188','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0188','et_ocs_313_2024',paragraphs([188])).
et_provenance_page('c313_2024_et_0188','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',189,'O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico e mentoria, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
et_source_item('et_ocs_313_2024',189,'15').
et_source_location('et_ocs_313_2024',189,pages([44])).
et_specification('et_ocs_313_2024',189,'fortinet_firewall_support_and_mentoring','documented_item','O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico e mentoria, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0189','15','O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico e mentoria, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior.').
clause_of('c313_2024_et_0189','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0189','et_ocs_313_2024',paragraphs([189])).
et_provenance_page('c313_2024_et_0189','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',190,'O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no CONTRATO.').
et_source_item('et_ocs_313_2024',190,'15').
et_source_location('et_ocs_313_2024',190,pages([44])).
et_specification('et_ocs_313_2024',190,'fortinet_firewall_support_and_mentoring','documented_item','O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no CONTRATO.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0190','15','O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no CONTRATO.').
clause_of('c313_2024_et_0190','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0190','et_ocs_313_2024',paragraphs([190])).
et_provenance_page('c313_2024_et_0190','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',191,'16. OBRIGAÇÕES DA CONTRATADA').
et_source_item('et_ocs_313_2024',191,'16').
et_source_location('et_ocs_313_2024',191,pages([44])).
et_specification('et_ocs_313_2024',191,'fortinet_firewall_support_and_mentoring','documented_item','16. OBRIGAÇÕES DA CONTRATADA').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0191','16','16. OBRIGAÇÕES DA CONTRATADA').
clause_of('c313_2024_et_0191','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0191','et_ocs_313_2024',paragraphs([191])).
et_provenance_page('c313_2024_et_0191','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',192,'Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
et_source_item('et_ocs_313_2024',192,'16').
et_source_location('et_ocs_313_2024',192,pages([44])).
et_specification('et_ocs_313_2024',192,'fortinet_firewall_support_and_mentoring','documented_item','Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0192','16','Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
clause_of('c313_2024_et_0192','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0192','et_ocs_313_2024',paragraphs([192])).
et_provenance_page('c313_2024_et_0192','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',193,'Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
et_source_item('et_ocs_313_2024',193,'16').
et_source_location('et_ocs_313_2024',193,pages([44])).
et_specification('et_ocs_313_2024',193,'fortinet_firewall_support_and_mentoring','documented_item','Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0193','16','Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
clause_of('c313_2024_et_0193','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0193','et_ocs_313_2024',paragraphs([193])).
et_provenance_page('c313_2024_et_0193','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',194,'Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
et_source_item('et_ocs_313_2024',194,'16').
et_source_location('et_ocs_313_2024',194,pages([44])).
et_specification('et_ocs_313_2024',194,'fortinet_firewall_support_and_mentoring','documented_item','Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0194','16','Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6).').
clause_of('c313_2024_et_0194','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0194','et_ocs_313_2024',paragraphs([194])).
et_provenance_page('c313_2024_et_0194','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',195,'Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
et_source_item('et_ocs_313_2024',195,'16').
et_source_location('et_ocs_313_2024',195,pages([44])).
et_specification('et_ocs_313_2024',195,'fortinet_firewall_support_and_mentoring','documented_item','Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0195','16','Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços;').
clause_of('c313_2024_et_0195','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0195','et_ocs_313_2024',paragraphs([195])).
et_provenance_page('c313_2024_et_0195','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',196,'Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
et_source_item('et_ocs_313_2024',196,'16').
et_source_location('et_ocs_313_2024',196,pages([44])).
et_specification('et_ocs_313_2024',196,'fortinet_firewall_support_and_mentoring','documented_item','Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0196','16','Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados;').
clause_of('c313_2024_et_0196','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0196','et_ocs_313_2024',paragraphs([196])).
et_provenance_page('c313_2024_et_0196','et_ocs_313_2024',pages([44])).
et_source_paragraph('et_ocs_313_2024',197,'Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
et_source_item('et_ocs_313_2024',197,'16').
et_source_location('et_ocs_313_2024',197,pages([45])).
et_specification('et_ocs_313_2024',197,'fortinet_firewall_support_and_mentoring','documented_item','Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0197','16','Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais;').
clause_of('c313_2024_et_0197','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0197','et_ocs_313_2024',paragraphs([197])).
et_provenance_page('c313_2024_et_0197','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',198,'Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
et_source_item('et_ocs_313_2024',198,'16').
et_source_location('et_ocs_313_2024',198,pages([45])).
et_specification('et_ocs_313_2024',198,'fortinet_firewall_support_and_mentoring','documented_item','Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0198','16','Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior;').
clause_of('c313_2024_et_0198','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0198','et_ocs_313_2024',paragraphs([198])).
et_provenance_page('c313_2024_et_0198','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',199,'Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
et_source_item('et_ocs_313_2024',199,'16').
et_source_location('et_ocs_313_2024',199,pages([45])).
et_specification('et_ocs_313_2024',199,'fortinet_firewall_support_and_mentoring','documented_item','Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0199','16','Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço;').
clause_of('c313_2024_et_0199','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0199','et_ocs_313_2024',paragraphs([199])).
et_provenance_page('c313_2024_et_0199','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',200,'Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
et_source_item('et_ocs_313_2024',200,'16').
et_source_location('et_ocs_313_2024',200,pages([45])).
et_specification('et_ocs_313_2024',200,'fortinet_firewall_support_and_mentoring','documented_item','Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0200','16','Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido;').
clause_of('c313_2024_et_0200','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0200','et_ocs_313_2024',paragraphs([200])).
et_provenance_page('c313_2024_et_0200','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',201,'Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6);').
et_source_item('et_ocs_313_2024',201,'16').
et_source_location('et_ocs_313_2024',201,pages([45])).
et_specification('et_ocs_313_2024',201,'fortinet_firewall_support_and_mentoring','documented_item','Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6);').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0201','16','Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6);').
clause_of('c313_2024_et_0201','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0201','et_ocs_313_2024',paragraphs([201])).
et_provenance_page('c313_2024_et_0201','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',202,'Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
et_source_item('et_ocs_313_2024',202,'16').
et_source_location('et_ocs_313_2024',202,pages([45])).
et_specification('et_ocs_313_2024',202,'fortinet_firewall_support_and_mentoring','documented_item','Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0202','16','Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto.').
clause_of('c313_2024_et_0202','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0202','et_ocs_313_2024',paragraphs([202])).
et_provenance_page('c313_2024_et_0202','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',203,'Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
et_source_item('et_ocs_313_2024',203,'16').
et_source_location('et_ocs_313_2024',203,pages([45])).
et_specification('et_ocs_313_2024',203,'fortinet_firewall_support_and_mentoring','documented_item','Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0203','16','Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017.').
clause_of('c313_2024_et_0203','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0203','et_ocs_313_2024',paragraphs([203])).
et_provenance_page('c313_2024_et_0203','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',204,'17. VALOR ESTIMADO DA CONTRATAÇÃO').
et_source_item('et_ocs_313_2024',204,'17').
et_source_location('et_ocs_313_2024',204,pages([45])).
et_specification('et_ocs_313_2024',204,'fortinet_firewall_support_and_mentoring','documented_item','17. VALOR ESTIMADO DA CONTRATAÇÃO').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0204','17','17. VALOR ESTIMADO DA CONTRATAÇÃO').
clause_of('c313_2024_et_0204','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0204','et_ocs_313_2024',paragraphs([204])).
et_provenance_page('c313_2024_et_0204','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',205,'O valor global máximo estimado para a contratação referente ao certame licitatório ora proposto é de R$ 2.323.619,54 (dois milhões, trezentos e vinte e três mil, seiscentos e dezenove reais e cinquenta e quatro centavos), conforme detalhado no Anexo III – Pesquisa de Preços, sendo:').
et_source_item('et_ocs_313_2024',205,'17').
et_source_location('et_ocs_313_2024',205,pages([45])).
et_specification('et_ocs_313_2024',205,'fortinet_firewall_support_and_mentoring','documented_item','O valor global máximo estimado para a contratação referente ao certame licitatório ora proposto é de R$ 2.323.619,54 (dois milhões, trezentos e vinte e três mil, seiscentos e dezenove reais e cinquenta e quatro centavos), conforme detalhado no Anexo III – Pesquisa de Preços, sendo:').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0205','17','O valor global máximo estimado para a contratação referente ao certame licitatório ora proposto é de R$ 2.323.619,54 (dois milhões, trezentos e vinte e três mil, seiscentos e dezenove reais e cinquenta e quatro centavos), conforme detalhado no Anexo III – Pesquisa de Preços, sendo:').
clause_of('c313_2024_et_0205','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0205','et_ocs_313_2024',paragraphs([205])).
et_provenance_page('c313_2024_et_0205','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',206,'Até R$ 2.053.854,00 (dois milhões, cinquenta e três mil e oitocentos e cinquenta e quatro reais) referentes ao serviço de suporte técnico e atualização;').
et_source_item('et_ocs_313_2024',206,'17').
et_source_location('et_ocs_313_2024',206,pages([45])).
et_specification('et_ocs_313_2024',206,'fortinet_firewall_support_and_mentoring','documented_item','Até R$ 2.053.854,00 (dois milhões, cinquenta e três mil e oitocentos e cinquenta e quatro reais) referentes ao serviço de suporte técnico e atualização;').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0206','17','Até R$ 2.053.854,00 (dois milhões, cinquenta e três mil e oitocentos e cinquenta e quatro reais) referentes ao serviço de suporte técnico e atualização;').
clause_of('c313_2024_et_0206','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0206','et_ocs_313_2024',paragraphs([206])).
et_provenance_page('c313_2024_et_0206','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',207,'Até R$ 257.825,54 (duzentos e cinquenta e sete mil, oitocentos e vinte e cinco reais e cinquenta e quatro centavos), referentes à aquisição de 8 (oito) licenças para novos firewalls e 2 (duas) licenças para expansão da capacidade de log; e').
et_source_item('et_ocs_313_2024',207,'17').
et_source_location('et_ocs_313_2024',207,pages([45])).
et_specification('et_ocs_313_2024',207,'fortinet_firewall_support_and_mentoring','documented_item','Até R$ 257.825,54 (duzentos e cinquenta e sete mil, oitocentos e vinte e cinco reais e cinquenta e quatro centavos), referentes à aquisição de 8 (oito) licenças para novos firewalls e 2 (duas) licenças para expansão da capacidade de log; e').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0207','17','Até R$ 257.825,54 (duzentos e cinquenta e sete mil, oitocentos e vinte e cinco reais e cinquenta e quatro centavos), referentes à aquisição de 8 (oito) licenças para novos firewalls e 2 (duas) licenças para expansão da capacidade de log; e').
clause_of('c313_2024_et_0207','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0207','et_ocs_313_2024',paragraphs([207])).
et_provenance_page('c313_2024_et_0207','et_ocs_313_2024',pages([45])).
et_source_paragraph('et_ocs_313_2024',208,'Até R$ 11.940,00 (onze mil, novecentos e quarenta reais) referentes ao serviço de mentoria de atualização tecnológica, com pagamento sob demanda.').
et_source_item('et_ocs_313_2024',208,'17').
et_source_location('et_ocs_313_2024',208,pages([45])).
et_specification('et_ocs_313_2024',208,'fortinet_firewall_support_and_mentoring','documented_item','Até R$ 11.940,00 (onze mil, novecentos e quarenta reais) referentes ao serviço de mentoria de atualização tecnológica, com pagamento sob demanda.').
contract_clause('contrato_ocs_313_2024','c313_2024_et_0208','17','Até R$ 11.940,00 (onze mil, novecentos e quarenta reais) referentes ao serviço de mentoria de atualização tecnológica, com pagamento sob demanda.').
clause_of('c313_2024_et_0208','contrato_ocs_313_2024').
et_provenance('c313_2024_et_0208','et_ocs_313_2024',paragraphs([208])).
et_provenance_page('c313_2024_et_0208','et_ocs_313_2024',pages([45])).
et_document_link('et_ocs_313_2024','contrato_ocs_313_2024','c313_2024_main_0004').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0001','CLÁUSULA PRIMEIRA – OBJETO','O presente Contrato tem por objeto a prestação continuada de serviços de suporte técnico especializado na solução de firewall do fabricante Fortinet em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda, conforme especificações constantes do Termo de Referência (Anexo I do Edital do Pregão Eletrônico nº 018/2024 - BNDES) e da proposta apresentada pelo CONTRATADO, respectivamente, Anexos I e II deste Contrato.').
clause_of('c313_2024_norm_0001','contrato_ocs_313_2024').
contract_provenance('c313_2024_norm_0001','doc_ocs_313_2024',paragraphs([4])).
contract_provenance_page('c313_2024_norm_0001','doc_ocs_313_2024',pages([1,2])).
document_unit_parent('c313_2024_norm_0001','c313_2024_main_0004').
action_type('perform_contracted_service').
action_label('perform_contracted_service','perform contracted service').
contract_legal_relation('c313_2024_norm_0001','duty_to_act','c313_2024_provider','perform_contracted_service','none','general').
contract_action_target('c313_2024_norm_0001','perform_contracted_service','contracted_scope').
legal_relation_instance('c313_2024_norm_0001','duty_to_act','c313_2024_provider','perform_contracted_service').
instance_of('c313_2024_lm_0001','duty_to_act').
instance_of('c313_2024_lm_0001','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0001','c313_2024_norm_0001').
legal_moment_bearer('c313_2024_lm_0001','c313_2024_provider').
legal_moment_action('c313_2024_lm_0001','perform_contracted_service').
legal_moment_condition('c313_2024_lm_0001','none').
legal_moment_part_of_agreement('c313_2024_lm_0001','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0002','CLÁUSULA SEXTA – PREÇO','O BNDES pagará ao CONTRATADO, pela execução do objeto contratado, o valor de R$ 2.298.000,00(dois milhões duzentos e noventa e oito mil reais), conforme proposta apresentada (Anexo II deste Contrato), observado o disposto na Cláusula de Pagamento deste Instrumento.').
clause_of('c313_2024_norm_0002','contrato_ocs_313_2024').
contract_provenance('c313_2024_norm_0002','doc_ocs_313_2024',paragraphs([10])).
contract_provenance_page('c313_2024_norm_0002','doc_ocs_313_2024',pages([3])).
document_unit_parent('c313_2024_norm_0002','c313_2024_main_0010').
action_type('pay_contract_price').
action_label('pay_contract_price','pay contract price').
contract_legal_relation('c313_2024_norm_0002','duty_to_act','c313_2024_customer','pay_contract_price','according_to_contract_payment_conditions','general').
contract_action_target('c313_2024_norm_0002','pay_contract_price','contract_price').
instance_of('c313_2024_lm_0002','duty_to_act').
instance_of('c313_2024_lm_0002','sc_burden_or_lack').
legal_moment_source('c313_2024_lm_0002','c313_2024_norm_0002').
legal_moment_bearer('c313_2024_lm_0002','c313_2024_customer').
legal_moment_action('c313_2024_lm_0002','pay_contract_price').
legal_moment_condition('c313_2024_lm_0002','according_to_contract_payment_conditions').
legal_moment_part_of_agreement('c313_2024_lm_0002','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0003','CLÁUSULA QUARTA – NÍVEIS DE SERVIÇO','Os serviços contratados deverão ser executados de acordo com os padrões de qualidade, disponibilidade e desempenho estipulados pelo BNDES, observados os níveis de serviço descritos no Anexo I (Termo de Referência) deste Contrato.').
clause_of('c313_2024_norm_0003','contrato_ocs_313_2024').
contract_provenance('c313_2024_norm_0003','doc_ocs_313_2024',paragraphs([7])).
contract_provenance_page('c313_2024_norm_0003','doc_ocs_313_2024',pages([2])).
document_unit_parent('c313_2024_norm_0003','c313_2024_main_0007').
action_type('meet_contract_service_levels').
action_label('meet_contract_service_levels','meet contract service levels').
contract_legal_relation('c313_2024_norm_0003','duty_to_act','c313_2024_provider','meet_contract_service_levels','none','general').
contract_action_target('c313_2024_norm_0003','meet_contract_service_levels','contracted_service_levels').
legal_relation_instance('c313_2024_norm_0003','duty_to_act','c313_2024_provider','meet_contract_service_levels').
instance_of('c313_2024_lm_0003','duty_to_act').
instance_of('c313_2024_lm_0003','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0003','c313_2024_norm_0003').
legal_moment_bearer('c313_2024_lm_0003','c313_2024_provider').
legal_moment_action('c313_2024_lm_0003','meet_contract_service_levels').
legal_moment_condition('c313_2024_lm_0003','none').
legal_moment_part_of_agreement('c313_2024_lm_0003','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0004','CLÁUSULA DÉCIMA TERCEIRA – SIGILO DAS INFORMAÇÕES / VI.','VI. observar o disposto no Termo de Confidencialidade assinado por seu Representante Legal, constante do Anexo IV (Termo de Confidencialidade para Representante Legal) deste Contrato.').
clause_of('c313_2024_norm_0004','contrato_ocs_313_2024').
contract_provenance('c313_2024_norm_0004','doc_ocs_313_2024',paragraphs([135])).
contract_provenance_page('c313_2024_norm_0004','doc_ocs_313_2024',pages([17])).
document_unit_parent('c313_2024_norm_0004','c313_2024_main_0135').
action_type('comply_with_signed_confidentiality_term').
action_label('comply_with_signed_confidentiality_term','comply with signed confidentiality term').
contract_legal_relation('c313_2024_norm_0004','duty_to_act','c313_2024_provider','comply_with_signed_confidentiality_term','none','general').
contract_action_target('c313_2024_norm_0004','comply_with_signed_confidentiality_term','representative_confidentiality_term').
legal_relation_instance('c313_2024_norm_0004','duty_to_act','c313_2024_provider','comply_with_signed_confidentiality_term').
instance_of('c313_2024_lm_0004','duty_to_act').
instance_of('c313_2024_lm_0004','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0004','c313_2024_norm_0004').
legal_moment_bearer('c313_2024_lm_0004','c313_2024_provider').
legal_moment_action('c313_2024_lm_0004','comply_with_signed_confidentiality_term').
legal_moment_condition('c313_2024_lm_0004','none').
legal_moment_part_of_agreement('c313_2024_lm_0004','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0005','CLÁUSULA DÉCIMA QUINTA – OBRIGAÇÕES DO BNDES / II.','II. designar, como Gestor do Contrato, David da Silva Boechat, que atualmente exerce a função de Gerente da ATI/DESET/GINF, a quem caberá o acompanhamento, a fiscalização e a avaliação da execução dos serviços, bem como a liquidação da despesa e o atestado de cumprimento das obrigações assumidas;').
clause_of('c313_2024_norm_0005','contrato_ocs_313_2024').
contract_provenance('c313_2024_norm_0005','doc_ocs_313_2024',paragraphs([159])).
contract_provenance_page('c313_2024_norm_0005','doc_ocs_313_2024',pages([21])).
document_unit_parent('c313_2024_norm_0005','c313_2024_main_0159').
action_type('audit_contract_execution').
action_label('audit_contract_execution','audit contract execution').
contract_legal_relation('c313_2024_norm_0005','right_to_action','c313_2024_customer','audit_contract_execution','none','general').
contract_action_target('c313_2024_norm_0005','audit_contract_execution','contract_execution').
legal_relation_instance('c313_2024_norm_0005','right_to_action','c313_2024_customer','audit_contract_execution').
instance_of('c313_2024_lm_0005','right_to_action').
instance_of('c313_2024_lm_0005','sc_entitlement').
legal_moment_source('c313_2024_lm_0005','c313_2024_norm_0005').
legal_moment_bearer('c313_2024_lm_0005','c313_2024_customer').
legal_moment_action('c313_2024_lm_0005','audit_contract_execution').
legal_moment_condition('c313_2024_lm_0005','none').
legal_moment_part_of_agreement('c313_2024_lm_0005','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0006','4.3','O servigo de suporte técnico abrangera todos os softwares e componentes acessorios e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 7.').
clause_of('c313_2024_norm_0006','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0006','et_ocs_313_2024',paragraphs([43])).
et_provenance_page('c313_2024_norm_0006','et_ocs_313_2024',pages([30])).
document_unit_parent('c313_2024_norm_0006','c313_2024_et_0043').
action_type('make_technician_available_for_on_site_support').
action_label('make_technician_available_for_on_site_support','make technician available for on site support').
et_legal_relation('c313_2024_norm_0006','duty_to_act','c313_2024_provider','make_technician_available_for_on_site_support','none','general').
et_action_target('c313_2024_norm_0006','make_technician_available_for_on_site_support','customer_facilities').
et_clause_scope('c313_2024_norm_0006','general').
legal_relation_instance('c313_2024_norm_0006','duty_to_act','c313_2024_provider','make_technician_available_for_on_site_support').
instance_of('c313_2024_lm_0006','duty_to_act').
instance_of('c313_2024_lm_0006','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0006','c313_2024_norm_0006').
legal_moment_bearer('c313_2024_lm_0006','c313_2024_provider').
legal_moment_action('c313_2024_lm_0006','make_technician_available_for_on_site_support').
legal_moment_condition('c313_2024_lm_0006','none').
legal_moment_part_of_agreement('c313_2024_lm_0006','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0007','4.3.1','4.3.1. _Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto.').
clause_of('c313_2024_norm_0007','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0007','et_ocs_313_2024',paragraphs([44])).
et_provenance_page('c313_2024_norm_0007','et_ocs_313_2024',pages([30])).
document_unit_parent('c313_2024_norm_0007','c313_2024_et_0044').
action_type('provide_remote_technical_support').
action_label('provide_remote_technical_support','provide remote technical support').
et_legal_relation('c313_2024_norm_0007','permission_to_act','c313_2024_provider','provide_remote_technical_support','subject_to_customer_approval','general').
et_action_target('c313_2024_norm_0007','provide_remote_technical_support','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0007','general').
instance_of('c313_2024_lm_0007','permission_to_act').
instance_of('c313_2024_lm_0007','hsp_entitlement').
legal_moment_source('c313_2024_lm_0007','c313_2024_norm_0007').
legal_moment_bearer('c313_2024_lm_0007','c313_2024_provider').
legal_moment_action('c313_2024_lm_0007','provide_remote_technical_support').
legal_moment_condition('c313_2024_lm_0007','subject_to_customer_approval').
legal_moment_part_of_agreement('c313_2024_lm_0007','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0008','4.6','O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer virtual appliance afetado retorne ao seu estado normal de operação.').
clause_of('c313_2024_norm_0008','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0008','et_ocs_313_2024',paragraphs([47])).
et_provenance_page('c313_2024_norm_0008','et_ocs_313_2024',pages([31])).
document_unit_parent('c313_2024_norm_0008','c313_2024_et_0047').
action_type('provide_technical_support_24x7').
action_label('provide_technical_support_24x7','provide technical support 24x7').
et_legal_relation('c313_2024_norm_0008','duty_to_act','c313_2024_provider','provide_technical_support_24x7','none','general').
et_action_target('c313_2024_norm_0008','provide_technical_support_24x7','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0008','general').
legal_relation_instance('c313_2024_norm_0008','duty_to_act','c313_2024_provider','provide_technical_support_24x7').
instance_of('c313_2024_lm_0008','duty_to_act').
instance_of('c313_2024_lm_0008','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0008','c313_2024_norm_0008').
legal_moment_bearer('c313_2024_lm_0008','c313_2024_provider').
legal_moment_action('c313_2024_lm_0008','provide_technical_support_24x7').
legal_moment_condition('c313_2024_lm_0008','none').
legal_moment_part_of_agreement('c313_2024_lm_0008','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0009','4.6','O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer virtual appliance afetado retorne ao seu estado normal de operação.').
clause_of('c313_2024_norm_0009','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0009','et_ocs_313_2024',paragraphs([47])).
et_provenance_page('c313_2024_norm_0009','et_ocs_313_2024',pages([31])).
document_unit_parent('c313_2024_norm_0009','c313_2024_et_0047').
action_type('restore_affected_virtual_appliance_normal_operation').
action_label('restore_affected_virtual_appliance_normal_operation','restore affected virtual appliance normal operation').
et_legal_relation('c313_2024_norm_0009','duty_to_act','c313_2024_provider','restore_affected_virtual_appliance_normal_operation','if_appliance_affected','general').
et_action_target('c313_2024_norm_0009','restore_affected_virtual_appliance_normal_operation','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0009','general').
instance_of('c313_2024_lm_0009','duty_to_act').
instance_of('c313_2024_lm_0009','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0009','c313_2024_norm_0009').
legal_moment_bearer('c313_2024_lm_0009','c313_2024_provider').
legal_moment_action('c313_2024_lm_0009','restore_affected_virtual_appliance_normal_operation').
legal_moment_condition('c313_2024_lm_0009','if_appliance_affected').
legal_moment_part_of_agreement('c313_2024_lm_0009','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0010','4.8.1','Manutenção preventiva e corretiva dos virtual appliances da solução;').
clause_of('c313_2024_norm_0010','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0010','et_ocs_313_2024',paragraphs([50])).
et_provenance_page('c313_2024_norm_0010','et_ocs_313_2024',pages([31])).
document_unit_parent('c313_2024_norm_0010','c313_2024_et_0050').
action_type('maintain_virtual_appliances').
action_label('maintain_virtual_appliances','maintain virtual appliances').
et_legal_relation('c313_2024_norm_0010','duty_to_act','c313_2024_provider','maintain_virtual_appliances','none','general').
et_action_target('c313_2024_norm_0010','maintain_virtual_appliances','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0010','general').
legal_relation_instance('c313_2024_norm_0010','duty_to_act','c313_2024_provider','maintain_virtual_appliances').
instance_of('c313_2024_lm_0010','duty_to_act').
instance_of('c313_2024_lm_0010','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0010','c313_2024_norm_0010').
legal_moment_bearer('c313_2024_lm_0010','c313_2024_provider').
legal_moment_action('c313_2024_lm_0010','maintain_virtual_appliances').
legal_moment_condition('c313_2024_lm_0010','none').
legal_moment_part_of_agreement('c313_2024_lm_0010','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0011','4.8.2','Atendimento, nas dependências do BNDES, para a resolução de problemas de operação e configuração de funcionalidades dos virtual appliances;').
clause_of('c313_2024_norm_0011','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0011','et_ocs_313_2024',paragraphs([51])).
et_provenance_page('c313_2024_norm_0011','et_ocs_313_2024',pages([31])).
document_unit_parent('c313_2024_norm_0011','c313_2024_et_0051').
action_type('resolve_operation_and_configuration_problems').
action_label('resolve_operation_and_configuration_problems','resolve operation and configuration problems').
et_legal_relation('c313_2024_norm_0011','duty_to_act','c313_2024_provider','resolve_operation_and_configuration_problems','none','general').
et_action_target('c313_2024_norm_0011','resolve_operation_and_configuration_problems','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0011','general').
legal_relation_instance('c313_2024_norm_0011','duty_to_act','c313_2024_provider','resolve_operation_and_configuration_problems').
instance_of('c313_2024_lm_0011','duty_to_act').
instance_of('c313_2024_lm_0011','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0011','c313_2024_norm_0011').
legal_moment_bearer('c313_2024_lm_0011','c313_2024_provider').
legal_moment_action('c313_2024_lm_0011','resolve_operation_and_configuration_problems').
legal_moment_condition('c313_2024_lm_0011','none').
legal_moment_part_of_agreement('c313_2024_lm_0011','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0012','4.2 / 4.8.3','4.2. O servigo de suporte técnico deve abranger todos os equipamentos referenciados nos itens 3.1 e 3.2 e de acordo com os seguintes Part Numbers e conforme as quantidades estabelecidas abaixo: Fornecimento das licenças e execução da instalação ou atualização de todas as novas versões ou releases dos virtual appliances, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos virtual appliances, nas instalações do BNDES.').
clause_of('c313_2024_norm_0012','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0012','et_ocs_313_2024',paragraphs([37,52])).
et_provenance_page('c313_2024_norm_0012','et_ocs_313_2024',pages([30,31])).
document_unit_parent('c313_2024_norm_0012','c313_2024_et_0037').
action_type('obtain_and_install_appliance_releases').
action_label('obtain_and_install_appliance_releases','obtain and install appliance releases').
et_legal_relation('c313_2024_norm_0012','duty_to_act','c313_2024_provider','obtain_and_install_appliance_releases','within_customer_license_scope','general').
et_action_target('c313_2024_norm_0012','obtain_and_install_appliance_releases','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0012','general').
instance_of('c313_2024_lm_0012','duty_to_act').
instance_of('c313_2024_lm_0012','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0012','c313_2024_norm_0012').
legal_moment_bearer('c313_2024_lm_0012','c313_2024_provider').
legal_moment_action('c313_2024_lm_0012','obtain_and_install_appliance_releases').
legal_moment_condition('c313_2024_lm_0012','within_customer_license_scope').
legal_moment_part_of_agreement('c313_2024_lm_0012','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0013','4.8.3','Fornecimento das licenças e execução da instalação ou atualização de todas as novas versões ou releases dos virtual appliances, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos virtual appliances, nas instalações do BNDES.').
clause_of('c313_2024_norm_0013','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0013','et_ocs_313_2024',paragraphs([52])).
et_provenance_page('c313_2024_norm_0013','et_ocs_313_2024',pages([31])).
document_unit_parent('c313_2024_norm_0013','c313_2024_et_0052').
action_type('apply_software_and_firmware_patches').
action_label('apply_software_and_firmware_patches','apply software and firmware patches').
et_legal_relation('c313_2024_norm_0013','duty_to_act','c313_2024_provider','apply_software_and_firmware_patches','none','general').
et_action_target('c313_2024_norm_0013','apply_software_and_firmware_patches','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0013','general').
legal_relation_instance('c313_2024_norm_0013','duty_to_act','c313_2024_provider','apply_software_and_firmware_patches').
instance_of('c313_2024_lm_0013','duty_to_act').
instance_of('c313_2024_lm_0013','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0013','c313_2024_norm_0013').
legal_moment_bearer('c313_2024_lm_0013','c313_2024_provider').
legal_moment_action('c313_2024_lm_0013','apply_software_and_firmware_patches').
legal_moment_condition('c313_2024_lm_0013','none').
legal_moment_part_of_agreement('c313_2024_lm_0013','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0014','4.9','Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução.').
clause_of('c313_2024_norm_0014','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0014','et_ocs_313_2024',paragraphs([55])).
et_provenance_page('c313_2024_norm_0014','et_ocs_313_2024',pages([31])).
document_unit_parent('c313_2024_norm_0014','c313_2024_et_0055').
action_type('deliver_technical_problem_report').
action_label('deliver_technical_problem_report','deliver technical problem report').
et_legal_relation('c313_2024_norm_0014','duty_to_act','c313_2024_provider','deliver_technical_problem_report','upon_customer_request','general').
et_action_target('c313_2024_norm_0014','deliver_technical_problem_report','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0014','general').
instance_of('c313_2024_lm_0014','duty_to_act').
instance_of('c313_2024_lm_0014','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0014','c313_2024_norm_0014').
legal_moment_bearer('c313_2024_lm_0014','c313_2024_provider').
legal_moment_action('c313_2024_lm_0014','deliver_technical_problem_report').
legal_moment_condition('c313_2024_lm_0014','upon_customer_request').
legal_moment_part_of_agreement('c313_2024_lm_0014','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0015','4.10','A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos virtual appliances, incluindo seus softwares e firmwares, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos virtual appliances e à geração de novas licenças, caso seja necessário gerá-las para a nova versão.').
clause_of('c313_2024_norm_0015','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0015','et_ocs_313_2024',paragraphs([56])).
et_provenance_page('c313_2024_norm_0015','et_ocs_313_2024',pages([31])).
document_unit_parent('c313_2024_norm_0015','c313_2024_et_0056').
action_type('deliver_new_appliance_versions_and_change_description').
action_label('deliver_new_appliance_versions_and_change_description','deliver new appliance versions and change description').
et_legal_relation('c313_2024_norm_0015','duty_to_act','c313_2024_provider','deliver_new_appliance_versions_and_change_description','upon_customer_request','general').
et_action_target('c313_2024_norm_0015','deliver_new_appliance_versions_and_change_description','customer_virtual_appliances').
et_clause_scope('c313_2024_norm_0015','general').
instance_of('c313_2024_lm_0015','duty_to_act').
instance_of('c313_2024_lm_0015','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0015','c313_2024_norm_0015').
legal_moment_bearer('c313_2024_lm_0015','c313_2024_provider').
legal_moment_action('c313_2024_lm_0015','deliver_new_appliance_versions_and_change_description').
legal_moment_condition('c313_2024_lm_0015','upon_customer_request').
legal_moment_part_of_agreement('c313_2024_lm_0015','contrato_ocs_313_2024').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0016','5','O objetivo do serviço de mentoria é manter atualizados os profissionais e colaboradores do BNDES, que atuam no suporte à solução, quanto aos procedimentos de instalação, atualização, configuração e operação das funcionalidades da solução Fortinet utilizada no BNDES, assim como quanto aos procedimentos de resolução de problemas.').
clause_of('c313_2024_norm_0016','contrato_ocs_313_2024').
et_provenance('c313_2024_norm_0016','et_ocs_313_2024',paragraphs([71])).
et_provenance_page('c313_2024_norm_0016','et_ocs_313_2024',pages([32])).
document_unit_parent('c313_2024_norm_0016','c313_2024_et_0071').
action_type('provide_technical_mentoring').
action_label('provide_technical_mentoring','provide technical mentoring').
et_legal_relation('c313_2024_norm_0016','duty_to_act','c313_2024_provider','provide_technical_mentoring','none','general').
et_action_target('c313_2024_norm_0016','provide_technical_mentoring','customer_firewall_staff').
et_clause_scope('c313_2024_norm_0016','general').
legal_relation_instance('c313_2024_norm_0016','duty_to_act','c313_2024_provider','provide_technical_mentoring').
instance_of('c313_2024_lm_0016','duty_to_act').
instance_of('c313_2024_lm_0016','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0016','c313_2024_norm_0016').
legal_moment_bearer('c313_2024_lm_0016','c313_2024_provider').
legal_moment_action('c313_2024_lm_0016','provide_technical_mentoring').
legal_moment_condition('c313_2024_lm_0016','none').
legal_moment_part_of_agreement('c313_2024_lm_0016','contrato_ocs_313_2024').
annex_document_status('contrato_ocs_313_2024',1,'executed_contract_annex').
annex_source_unit('doc_ocs_313_2024',1,'page_28',[28],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET ANEXO I – TERMO DE REFERÊNCIA 1. OBJETO Contratação de serviços de suporte técnico especializado na solução de firewall da marca “Fortinet” em conjunto com a aquisição de licenças adicionais para aprimoramento da infraestrutura atual de segurança do BNDES e serviço de mentoria sob demanda. 2. UNIDADES FUNCIONAIS DO BNDES Os escritórios do BNDES listados na tabela abaixo serão denominados, doravante, para simplificar, como Unidades Funcionais (individualmente ou em conjunto). Unidades Funcionais A. Rio de Janeiro (datacenter principal) EDSERJ - Edifício de Serviços do BNDES Avenida República do Chile 100 – Centro CEP: 20031-917 - Rio de Janeiro – RJ B. Rio de Janeiro (datacenter alternativo) TIVIT Estrada dos Bandeirantes 10.916 – Vargem Pequena CEP: 22783-111 – Rio de Janeiro - RJ C. São Paulo DESUL – Departamento Regional Sul Av. Presidente Juscelino Kubitsheck 510 – Vila Nova Conceição CEP: 04543-906 – São Paulo - SP D. Brasília DEREG – Departamento de Relações com o Governo Centro Empresarial Parque Cidade, Torre C, 12° andar Setor Comercial Sul - SCS B, Quadra 09, Lote C CEP: 70308-200 – Brasília - DF E. Recife DENOR – Departamento Regional Nordeste Centro Empresarial Queiroz Galvão, Torre Cícero Dias, 18º e 19º andar Rua Padre Carapuceiro 858 – Boa Viagem CEP: 51020-280 – Recife - PE 28').
annex_source_unit('doc_ocs_313_2024',1,'page_29',[29],'[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restrico: Ale a data do pubicagdo do Edita BYBNDES etic co sceso:tnron do Ssura NOES Unidade gestora: ATUDESET 2.2. Durante a vigéncia do CONTRATO o BNDES podera mover seus virtual appliances entre as suas unidades sem prejuizo ao servigo de suporte técnico prestado pela CONTRATADA. 2.3. Em relagao as localidades listadas no item 2.1, podera haver alteragao de enderego dentro do mesmo municipio na vigéncia do CONTRATO, devendo ser mantidas as obrigagdes da CONTRATADA listadas nestas especificagdes técnicas, sem custos adicionais para o BNDES. 2.4. O BNDES tera o direito de uso perpétuo de todos os softwares integrantes da solugao ofertada com todas as funcionalidades e versées disponiveis quando do término do CONTRATO, mesmo aquelas as quais tenha direito de instalagaéo, mas que ainda nao estejam efetivamente instaladas na infraestrutura do BNDES quando do encerramento do CONTRATO. Seus virtual appliances poderao ser utilizados em quaisquer servidores de uso do BNDES, localizados em qualquer um dos seus enderegos. 3. ATIVOS OBJETO DOS SERVICOS DE SUPORTE, ATUALIZACAO E CORRECAO 3.1. Atualmente, o BNDES possui os seguintes virtual appliances da Fortinet e respectivos licenciamentos, que deverao ser cobertos pelos servigos de suporte técnico previstos nestas especificagées técnicas: Serial na sku [FortiAnalyzer (FAZI) [FortiAnalyzer VM license for 3 G8/Day and 1,5 TB storage capacity, FAZ-vio000026356_|FLVMS0022237 | FAZ-VIVLBASE_|FortiAnalyzer VM base license for 1 GB/Day and 500 GB storage capacity AZ-vivo000026356 _|FLVMS0022240 | FAZ-VW-GB1__[FortiAnalyzer VM upgrade license for 1 GB/Day and 500 GB storage capacity az-viwooooa26356_|Fuvisoo42se2__[FAZ-VW.G81 _[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity [FortiAnalyzer (FAZ2) [FortiAnalyzer VM license for 3 GB/Day and 1,5 TB storage capacity, FAZ.VMo000026357 _|FLVMS0022238 | FAZ:VM-BASE__|FortiAnalyzer VM base license for 1 G8/Day and 500 GB storage capacity Az-viwooo0026357_|uvisooz2241 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity FAZ.Vio000026357 _|FLVMS0022242 | FAZ-VW-GB1_[FortiAnalyzer VM upgrade license for 1 G8/Day and 500 GB storage capacity [FortiGate Regionals [FortiGate VM license for NGFW, IPS and SDWAN. FevMo1TM20001957 |FGvVM4713490638 _[FG-VMO1__[FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM FevMorTM20001958 |FcvMa713490639_[FG-VM01__|FortiGate.VM forall supported platforms - 1x vCPU core unlimited RAM FevmorTM20001959 |FevMa713490640_[FG-VM01 | FortiGate-VM forall supported platforms - 1x vCPU core unlimited RAM [FortiGate HOM [FortiGate VM license for NGFW, IPS and SDWAN Fevm020000115804 |FGvMa713177372_[FG-VMO2 _[FortiGate-VM forall supported platforms - 2x vCPU core unlimited RAM FGvM020000115804_|FTMTRIALO1962011 | FTVLLIC-TRIAL [Trial SofkToken License FortiGate PRD [FortiGate VM license for NGFW, IPS and SDWAN FGVM160000117361_|FGVMA713177373 [FG-VMI6 __|FortiGate-VM forall supported platforms - 16 x vCPU core unlimited RAM FGVN160000117361_|FTMTRIALO1972009 [FTV-LIC-TRIAL [Trial SofkToken License [FGvM160000117370 |FcvMa713177374_|[FG-VMI6___|FortiGate.VM forall supported platforms - 16x vCPU core unlimited RAM FGVN160000117370_|FTMTRIALO1973209 [FTM-LIC-TRIAL [Trial SofkToken License [FortiManager [Fortivanager VM license for 1 GB/Day and 1006B storage capacity Fi. viT¥vi20003125 |FImvM4713480634 | FMG. VM-BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota FG. VMT¥i20003128 | FMVM4713490635_ | FMG. VM BASE [FortiManager VM license for 10 devices/domains, 1 GB/Day log and 100 GB device quota. 3.2. Adicionalmente, aos virtual appliances fornecidos no item 6 também deverao estar contemplados pelo servigo de suporte, atualizagado e correcao previstos nestas especificagdes técnicas os produtos a seguir: 29').
annex_source_unit('doc_ocs_313_2024',1,'page_30',[30],'[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restilo: A clade puta do Eta BYBNDES resscso se scese:troreses 0 Stora BES Produto Unidade gestora: ATUDESET Quantidade SKU Descricio FortiAnalyzer VM license for 2768/day per node’ ForiAnalyzer Fortanalyzer FAZ-VM.G82S |FortiAnalyzer VM base license for 25 GB/Day FAZ-VW-GB1_[FortiAnalyzer VM base license for 1 GB/Day FortiGate VM license for NGFW, IPS and SDWAN FortiGate VMOL 6 FG-VMoIv _|FortiGate-VM for all supported platforms - 1x vCPU core unlimited RAM. FortiGate VMO8 2 FG.VMoaV [FortiGate VM for all supported platforms 8 x vCPU core unlimited RAM. 4. SERVICO DE SUPORTE TECNICO E ATUALIZACAO 4.1. Oservigo de suporte técnico devera iniciar-se a partir de 28/09/2024, ou da data de assinatura do CONTRATO, 0 que ocorrer por ultimo, devendo ser prestado por um periodo de 5 (cinco) anos. 4.2. O servigo de suporte técnico deve abranger todos os equipamentos referenciados nos itens 3.1 e 3.2 e de acordo com os seguintes Part Numbers e conforme as quantidades estabelecidas abaixo: Part Number Produto Servico cat FortiGate VM16 FortiGuard IPS Service FC-10-FVM16-108-02-DD Firmware & General Updates | FC-10-FVM16-248-02-DD i i FC-1 I-11 | FortiGate VMO8V FortiGuard IPS Service ‘C-10-F G8VM-108-02-DD Firmware & General Updates | FC-10-FG8VM-248-02-DD FortiGate VMO2 FortiGuard IPS Service FC-10-FVM02-108-02-DD Firmware & General Updates | FC-10-FVM02-248-02-DD FortiGate VMO01V FortiGuard IPS Service FC-10-FVM01-108-02-DD Firmware & General Updates | FC-10-FVM01-248-02-DD FortiGate VM01 FortiGuard IPS Service FC-10-FG1VM-108-02-DD Firmware & General Updates | FC-10-FG1VM-248-02-DD FortiAnalyzer Firmware & General Updates | FC4-10-LVOVM-248-02-DD FortiManager Firmware & General Updates | FC1-10-M3004-248-02-60 4.3. 4.4. O servigo de suporte técnico abrangera todos os softwares e componentes acessorios e devera ser prestado nas instalagdes do BNDES, especificadas no item 2, com prazos e tempo de resolugao de acordo com as tabelas do item 7. 4.3.1. _Excepcionalmente, a critério do BNDES, podera ser permitido o atendimento remoto. A CONTRATADA devera disponibilizar, numero telefénico e enderego de correio eletrénico (e-mail) para acionamento do servigo de suporte técnico, que devera estar disponivel 24 (vinte e quatro) horas por dia, 7 (sete) dias por semana. 30').
annex_source_unit('doc_ocs_313_2024',1,'page_31',[31],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Considerar-se-á como tempo de atendimento do chamado o período compreendido entre a abertura do chamado através de telefone ou e- mail junto à CONTRATADA e a resolução final do mesmo, que deverá ser aprovada pelo BNDES. O serviço de suporte técnico deverá estar disponível 24 (vinte e quatro) horas por dia, todos os dias da semana, inclusive feriados, e englobará todos os recursos e procedimentos necessários para que qualquer virtual appliance afetado retorne ao seu estado normal de operação. A CONTRATADA arcará com todas as despesas com seus técnicos. O serviço de suporte técnico envolverá a execução das seguintes atividades, necessárias para garantir a operação contínua da solução: Manutenção preventiva e corretiva dos virtual appliances da solução; Atendimento, nas dependências do BNDES, para a resolução de problemas de operação e configuração de funcionalidades dos virtual appliances; Fornecimento das licenças e execução da instalação ou atualização de todas as novas versões ou releases dos virtual appliances, incluindo seus softwares e firmwares, disponibilizados pelo fabricante da solução, bem como a aplicação de correções (patches) dos softwares e firmwares dos virtual appliances, nas instalações do BNDES. Resolução de dúvidas e fornecimento de esclarecimentos relativos à utilização e configuração das funcionalidades dos virtual appliances; Resolução de problemas relativos ao desempenho dos virtual appliances; Sempre que solicitado pelo BNDES, a CONTRATADA deverá emitir laudo técnico, assinado por responsável técnico legalmente reconhecido, apontando as causas do problema e as ações necessárias para a sua solução. A CONTRATADA deverá encaminhar ao BNDES, quando solicitado, as novas versões dos virtual appliances, incluindo seus softwares e firmwares, com a descrição de todas as modificações implementadas pelo fabricante. Deverá ser encaminhado também todo o material necessário à atualização dos virtual appliances e à geração de novas licenças, caso seja necessário gerá-las para a nova versão. A CONTRATADA deverá disponibilizar acesso direto ao sítio web do fabricante da solução para a abertura de chamados, para o 31').
annex_source_unit('doc_ocs_313_2024',1,'page_32',[32],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET acompanhamento de chamados encaminhados para o fabricante e para o download de novas versões, releases e correções dos virtual appliances, durante o prazo de vigência do serviço de suporte técnico. Ao final de cada atendimento resultante de abertura de chamado por parte do BNDES, a CONTRATADA deverá emitir laudo técnico, se solicitado pelo BNDES, contendo, no mínimo: Número do chamado; Data e hora do chamado; Data e hora do início e do término do atendimento; Identificação do defeito; Identificação unívoca do virtual appliance (componente que apresentou problema); Relação detalhada das providências adotadas, de forma a ser possível reproduzir o procedimento. A CONTRATADA deverá designar um profissional responsável pelo acompanhamento dos chamados abertos pelo BNDES. Caberá a este profissional supervisionar os técnicos da CONTRATADA responsáveis pelo atendimento dos chamados abertos pelo BNDES. Este profissional será o contato oficial do BNDES com a CONTRATADA para assuntos relativos aos serviços de suporte técnico. A finalização de cada atendimento só poderá ser efetuada com anuência formal do responsável técnico do BNDES. O serviço de suporte técnico está sujeito aos níveis de serviço especificados no item 7. 5. SERVIÇO DE MENTORIA Com objetivo de garantir o correto e eficiente uso dos novos recursos e funcionalidades da solução, acrescentados a cada atualização de versão, como, por exemplo, na implantação da funcionalidade de SDWAN, constitui parte integrante do objeto destas especificações o serviço de mentoria. O objetivo do serviço de mentoria é manter atualizados os profissionais e colaboradores do BNDES, que atuam no suporte à solução, quanto aos procedimentos de instalação, atualização, configuração e operação das funcionalidades da solução Fortinet utilizada no BNDES, assim como quanto aos procedimentos de resolução de problemas. 32').
annex_source_unit('doc_ocs_313_2024',1,'page_33',[33],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Os treinamentos oficiais do fabricante deverão ser utilizados como referência para a preparação e execução do serviço de mentoria no BNDES. A mentoria deverá considerar a configuração de uso aplicada no BNDES e contemplar a aplicabilidade dos novos recursos, melhoria nas configurações e gaps de conhecimento apontados pela equipe do BNDES. Deverá ser realizada por profissionais devidamente capacitados, sendo que tal capacitação poderá ser comprovada por meio de declarações ou certificações emitidas pelos fabricantes ou por meio de experiência profissional, mediante apresentação de atestados ou referências de mentoria ministradas em outros clientes, que possam ser diligenciadas pelo BNDES. Tais comprovações deverão ser apresentadas quando demandado o serviço. A CONTRATADA, a partir do chamado para execução do serviço de mentoria para o BNDES, que deverá conter os tópicos a serem cobertos pelo respectivo serviço, deverá submeter à análise do BNDES, em até 15 (quinze) dias corridos: Uma proposta de material didático e ementa para a atividade de mentoria considerando o disposto no item 5.2 e subitens. Uma amostra do material didático em formato eletrônico, compatível com a ementa proposta, que será utilizada na mentoria. Proposta de carga horária para conteúdo teórico e hands on (atividade prática de configuração, por exemplo). A relação dos profissionais que irão participar da mentoria, doravante denominados consultores, bem como a documentação comprobatória de sua experiência e capacitação junto ao fabricante, se houverem, para ministrar treinamentos/mentoria. O BNDES, após avaliação da proposta enviada pela CONTRATADA, definirá a data para a execução da mentoria em até 15 (quinze) dias corridos. Caso seja necessária alguma adequação no material ou do profissional destacado para realizar a mentoria, a CONTRATADA terá 15 (quinze) dias corridos, após ser comunicada, para realizar os ajustes e apresentar uma proposta final. Após a conclusão do serviço de mentoria, será emitido o “Termo de Recebimento do Serviço de Mentoria”, em até 10 (dez) dias corridos para que seja faturado pela CONTRATADA. 33').
annex_source_unit('doc_ocs_313_2024',1,'page_34',[34],'5.9. 5.10. 5.11. 5.12. [Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Pr ‘da RestrigSo: Até a data de pubscagio do Ekta BNDES jews acoso: revs do Sterna BNDES, Unidade gestora: ATUDESET A CONTRATADA estara sujeita aos ajustes de pagamento previstos no subitem 7.3, no caso de atraso em relagao as datas estabelecidas para entrega das informagées do item 5.6, 5.7 e inicio do servigo de mentoria. Cada demanda do servigo de mentoria, pacote, tera carga horaria de 21 (vinte e uma) horas, sendo até 7 (sete) horas por dia, podendo ser utilizadas em dias alternados ou apenas, de forma parcial, em um periodo do dia (manha ou tarde), a critério do BNDES. O material didatico devera ser fornecido em formato eletrénico, pela CONTRATADA, nos idiomas portugués (Brasil) ou inglés (Estados Unidos). Todo o material de mentoria entregue, disponibilizado e utilizado pela CONTRATADA terao concedidos direito de uso e de reprodugao ao BNDES, de forma irrestrita, para sua aplicagao e uso em mentorias internas para funcionarios do BNDES. A CONTRATADA nao podera subcontratar o referido servigo de mentoria. 6. FORNECIMENTO DE LICENCAS 6.1. Deverao ser fornecidas as seguintes licencas adicionais para expansao da plataforma de firewalls do BNDES: Produto ‘Quantidade SKU Descrigio |FortiAnalyzer VM license for 27GB/day per node forianalyzer 2 FAZVM.GB25_|FortiAnalyzer VM base license for 25 G5/Day Forianalyzer a FAZVW.GB1_[FortiAnalyzer VM base lcense for 1 G8/Day [FortiGate VM license for NGFW, PS and SDWAN FortiGate VMOL 6 FG-VMOIV _|FortiGate-VM for all supported platforms - Lx vCPU core unlimited RAM 6.2. FortiGate VMO8 2 FG.VMOaV — [FortiGate-VM for alls a atforms 8 x vCPU core unlimited RAM A implantagao das novas licengas sera demandada pelo BNDES como um chamado(s) de prioridade baixa, dentro do escopo do servigo de suporte técnico. 7. NIVEIS DE SERVICO (NS) 7A. 7.2. Os Niveis de Servigo consistem em bases compreensiveis, tangiveis, objetivamente observaveis e comprovaveis de niveis esperados de qualidade da prestagao do servigo, parametros para os respectivos ajustes e adequagées de pagamento. Os Niveis de Servigo ora estabelecidos serao exigidos para o cumprimento dos prazos do servigo de mentoria e de suporte técnico. 34').
annex_source_unit('doc_ocs_313_2024',1,'page_35',[35],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Na hipótese do não atendimento dos prazos estabelecidos nestas Especificações Técnicas, referentes ao serviço de mentoria, item 5, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos aos respectivos serviços de mentoria: Período de Ajuste no pagamento do serviço de mentoria descumprimento De 1 (um) até 15 (quinze) Redução de 1% (um por cento) do pagamento referente dias corridos de atraso ao valor do serviço por dia corrido de atraso. Superior a 15 (quinze) dias Redução de 15% (quinze por cento) do pagamento corridos de atraso referente ao valor do serviço referente aos 15 primeiros dias corridos de atraso e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Os ajustes de pagamento estabelecidos no subitem 7.3 serão comunicados pelo BNDES à CONTRATADA juntamente com o(s) respectivo(s) Termo(s) de Recebimento dos Serviços. Os Níveis de Serviço para o serviço de suporte técnico apresentam faixas com referência à prioridade e ao tempo de atendimento do chamado. Os critérios que serão utilizados pelo BNDES para a classificação dos chamados, no instante de sua abertura, são apresentados na tabela a seguir: Prioridade Descrição Chamados referentes a falhas nos VIRTUAL APPLIANCES que resultem em indisponibilidade ALTA ou degradação dos serviços no ambiente de produção. Chamados referentes a falhas nos VIRTUAL APPLIANCES que não resultem em MÉDIA indisponibilidade ou degradação dos serviços no ambiente de produção, mas que resultem em degradação ou perda do sistema de alta disponibilidade da solução. Chamados referentes a pedidos de informações, implantação de VIRTUAL APPLIANCES, ajustes e configurações dos VIRTUAL APPLIANCES não relacionados à indisponibilidade de BAIXA um dos VIRTUAL APPLIANCES ou degradação do desempenho do ambiente de produção, chamados referentes aos ambientes de testes e homologação, bem como a ações administrativas ou demais solicitações sem prazo ou penalidade especificada. A cada uma das faixas de prioridade elencadas no item 7.6 corresponde um tempo de atendimento do chamado realizado pelo BNDES, apresentado na tabela a seguir: Prioridade Tempo de Atendimento/Resolução do Chamado ALTA Até 4 (quatro) horas corridas da abertura do chamado MÉDIA Até 2 (dois) dias corridos da abertura do chamado BAIXA Até 10 (dez) dias corridos da abertura do chamado 35').
annex_source_unit('doc_ocs_313_2024',1,'page_36',[36],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET A coluna “Tempo de Atendimento do Chamado” contém o tempo máximo tolerado para resolução definitiva do evento que originou o chamado sem que ocorra penalidade. Na abertura do chamado, o BNDES irá classificá-lo segundo os critérios previstos do subitem 7.6, sendo que a CONTRATADA não poderá questionar a classificação inicial realizada, devendo observar o tempo de atendimento do chamado correspondente à faixa de prioridade determinada. A contagem do tempo de atendimento do chamado poderá ser interrompida com a anuência do BNDES, desde que solicitada de forma justificada pela CONTRATADA e aprovada pelo BNDES. A extensão do tempo de atendimento do chamado poderá ser autorizada, a critério do BNDES, também após justificativas formais da CONTRATADA. O BNDES também poderá alterar o nível de prioridade do chamado ou suspender a contagem dos prazos, nos casos em que entender que o serviço não se encontra degradado ou prejudicando as atividades do BNDES. Na hipótese do não atendimento dos prazos estabelecidos no subitem 7.7 destas Especificações Técnicas, ou do prazo estabelecido pelo BNDES nas hipóteses previstas nos subitens 7.9.1 a 7.9.3, acima, referente ao Serviço de Suporte Técnico, serão aplicados os seguintes percentuais de ajuste nos pagamentos relativos ao valor mensal do Serviço de Suporte Técnico: Prioridade Período de Ajuste no pagamento do serviço de suporte técnico descumprimento por por chamado com nível de serviço não atendido chamado Redução de 7,5% (sete e meio por cento) do pagamento Até 4 (quatro) horas referente ao valor mensal do serviço por hora corrida de corridas de atraso atraso ou fração proporcional. ALTA Redução de 30% (trinta por cento) do pagamento Superior a 4 (quatro) horas referente ao valor mensal do serviço, devido às 4 corridas de atraso primeiras horas corridas de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 15% (quinze por cento) do pagamento Até 2 (dois) dias corridos referente ao valor mensal do serviço por dia corrido de de atraso atraso ou fração proporcional. MÉDIA Redução de 30% (trinta por cento) do pagamento Superior a 2 (dois) dias referente ao valor mensal do serviço, devido aos 2 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. Redução de 3% (três por cento) do pagamento referente Até 10 (dez) dias corridos BAIXA ao valor mensal do serviço por dia corrido de atraso ou de atraso fração proporcional. 36').
annex_source_unit('doc_ocs_313_2024',1,'page_37',[37],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Redução de 30% (trinta por cento) do pagamento Superior a 10 (dez) dias referente ao valor mensal do serviço, devido aos 10 corridos de atraso primeiros dias corridos de atraso, e sujeição de aplicação das penalidades previstas no subitem 12.1.2. O somatório dos percentuais de desconto relacionados ao serviço de suporte técnico está limitado a 30% do valor mensal da fatura/nota fiscal referente ao mês que tenham ocorrido os descumprimentos dos níveis de serviço. Caso os descumprimentos apurados ultrapassem o percentual máximo de desconto, além dos ajustes de pagamento, o BNDES poderá instaurar processo administrativo punitivo em face da CONTRATADA, processo este que poderá culminar na aplicação da multa prevista no item 12.1.2, que será aplicada de acordo com a gravidade da infração, considerando os seguintes fatores, individualmente ou em grupo: Os prejuízos concretos que os descumprimentos tenham causado ao BNDES; A CONTRATADA tenha, durante 3 (três) meses consecutivos ou não, dentro de um período de avaliação de 6 (seis) meses, superado o desconto máximo de 30% (trinta por cento) estabelecido no caput, sem apresentar um plano de ação, aprovado pelo Gestor do CONTRATO, para ajustes do serviço prestado. Os descontos poderão ser efetuados na fatura mensal que corresponde à competência imediatamente posterior àquela da ocorrência de violação dos níveis de serviço ou em faturas posteriores, a critério do BNDES, à exceção da cobrança referente à violação ocorrida no último mês de vigência do CONTRATO de prestação do serviço, quando o desconto deverá ser aplicado à fatura do mês de ocorrência da violação. 8. PRAZOS E CONDIÇÕES DE ENTREGA E RECEBIMENTO Após a assinatura do Contrato, a CONTRATADA deverá comprovar, em até 20 (vinte) dias corridos, a ativação, pelo novo prazo de vigência, do serviço de suporte técnico junto ao fabricante dos virtual appliances listados no item 3, conforme os part numbers listados abaixo, em conjunto com o envio das novas licenças previstas no item 6. Também, a CONTRATADA deverá comprovar que continua credenciada pelo fabricante a prestar o serviço de suporte técnico e atualização, informar os dados de contato e escalation list para acionamento do serviço de suporte técnico até, no mínimo, o nível de direção da CONTRATADA, e o nome completo, CPF, telefone e e-mail do preposto da CONTRATADA perante o BNDES. 37').
annex_source_unit('doc_ocs_313_2024',1,'page_38',[38],'‘lassteag: Doaunerio Colds ~ein 8.300016 Prazo da Restilo: A clade puta do Eta BNDES jews acoso: revs do Sterna BNDES, Unidade gestora: ATUDESET Serial sku Tipo de Suporte Nivel de Suporte FortiAnalyzer (FAZ1) FortiCare Premium FAZ-VMO0000026356 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026356 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026356 __FC1-10-LVOVM-248-02-DD_ Telephone Support Premium FortiAnalyzer (FAZ2) FortiCare Premium FAZ-VM0000026357 FC1-10-LVOVM-248-02-DD Firmware & General Updates Web/Online FAZ-VMO0000026357 _FC1-10-LVOVM-248-02-DD Enhanced Support Premium FAZ-VM0000026357__FC1-10-LVOVM-248-02-DD_ Telephone Support Premium Serial sku Tipo de Suporte Nivel de Suporte FortiManager (FMG1) FortiCare Premium FMG-VMTM20003125 FC1-10-M3004-248-02-60 _ Firmware & General Updates Web/Online FMG-VMTM20003125 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003125_FC1-10-M3004-248-02-60 _ Telephone Support Premium FortiManager (FMG2) FortiCare Premium FMG-VMTM20003128 FC1-10-M3004-248-02-60 Firmware & General Updates Web/Online FMG-VMTM20003128 FC1-10-M3004-248-02-60 Enhanced Support Premium FMG-VMTM20003128_FC1-10-M3004-248-02-60__ Telephone Support Premium 38').
annex_source_unit('doc_ocs_313_2024',1,'page_39',[39],'[Blassiicagao: Documento Cantrolade — Lain 18.303/2016 Prazo da Restrigdo: Al a data de pubieagdo do Ea BNDES _fresticio de scesso:Enpreses do Sse BNDES, Unidade gestora: ATUDESET Serial sku Tipo de Suporte Nivel de Suporte FortiGate DESUL FortiCare Premium FGVMO1TM20001957 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVM01TM20001957 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO01TM20001957 FC-10-FVM01-248-02-60 _ Telephone Support Premium FGVM01TM20001957 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001957_ FC-10-FVM01-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DEREG Fortiare Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Enhanced Support Premium FGVMO1TM20001958 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001958 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001958_FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate DENOR FortiCare Premium FGVMO1TM20001959 FC-10-FVM01-248-02-60 Firmware & General Updates Web/Online FGVMO1TM20001959 FC-10-FVM01-248-02-60 _ Enhanced Support Premium FGVMO01TM20001959 FC-10-FVMO1-248-02-60 _ Telephone Support Premium FGVM01TM20001959 FC-10-FVMO1-108-02-12 _ FortiGuard IPS Service Web/Online FGVM01TM20001959_FC-10-FVMO1-108-02-12 __ FortiGuard IPS Service Web/Online FortiGate HOM FortiCare Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Firmware & General Updates Web/Online FGVMO020000115804 FC-10-FVM02-248-02-60 _ Enhanced Support Premium FGVM020000115804 FC-10-FVM02-248-02-60 _ Telephone Support Premium FGVM020000115804__FC-10-FVM02-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD1 FortiCare Premium FGVM160000117361 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117361 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117361 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117361 FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FGVM160000117361__FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online FortiGate PRD2 FortiCare Premium FGVM160000117370 FC-10-FVM16-248-02-60 Firmware & General Updates Web/Online FGVM160000117370 FC-10-FVM16-248-02-60 _ Enhanced Support Premium FGVM160000117370 FC-10-FVM16-248-02-60 _ Telephone Support Premium FGVM160000117370 FC-10-FVM16-108-02-12 __ FortiGuard IPS Service Web/Online FGVM160000117370 _FC-10-FVM16-108-02-12 _ FortiGuard IPS Service Web/Online 8.2. Os part number listados na tabela acima poderao ser ajustados de 8.3. maneira justificada no caso de modificagdes nos cédigos feitas por parte do préprio fabricante. Entregues os itens listados acima e os previstos no item 6, o Gestor do CONTRATO do BNDES verificaraé a sua conformidade com as especificagdes previstas no CONTRATO e em seus Anexos, podendo solicitar, sem custos adicionais, esclarecimentos e ajustes que se fizerem necessérios. 39').
annex_source_unit('doc_ocs_313_2024',1,'page_40',[40],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Verificado, pelo Gestor, o atendimento às condições supracitadas, será emitido o “Termo de Recebimento das Licenças” para autorizar o pagamento das novas licenças, nos termos do item 6 destas especificações técnicas, e autorizar o início dos pagamentos mensais do serviço de suporte, conforme previsto no item 4 destas especificações técnicas. 9. PROPOSTA DE PREÇOS O LICITANTE deverá cotar, em valores unitários, totais e globais, o serviço de suporte técnico, compreendendo o fornecimento, a instalação e os demais serviços dos objetos da licitação, acrescidos de todos os componentes, acessórios, software, licenças de uso e opcionais necessários à operação plena do conjunto, bem como o serviço de mentoria, de acordo com as exigências do edital e seus anexos. Os preços deverão ser preenchidos conforme o respectivo modelo de planilha de preços constante no Edital, cabendo à equipe do BNDES, responsável pela análise técnica das propostas, a validação dos resultados dos cálculos apresentados pela licitante. As descrições constantes na planilha de preços anexa ao Edital estão apresentadas de forma resumida, sendo obrigatória, portanto, a consulta ao respectivo item das especificações técnicas para a correta definição do material, virtual appliances, softwares e serviços a serem fornecidos. O valor global da proposta comercial corresponderá ao somatório dos preços globais dos serviços de mentoria e suporte técnico por 5 (cinco) anos, com atualização de software, conforme a Planilha de Formação de Preços contida no Edital. As LICITANTES não poderão alterar a estrutura da Planilha de Formação de Preços, fornecida junto ao Edital. Serão exigidos, para aceitação da proposta, os seguintes requisitos: Entrega da Planilha de Formação de Preços, conforme modelo fornecido junto ao Edital, devidamente preenchida; Declaração de que os serviços de suporte técnico serão contratados pela LICITANTE junto ao fabricante da solução ofertada, para todos os softwares fornecidos, durante toda a vigência do serviço de suporte técnico, e de que faz parte da rede de revendas autorizadas pelo fabricante da solução para comercialização dos produtos ofertados, conforme modelo fornecido junto ao edital. 40').
annex_source_unit('doc_ocs_313_2024',1,'page_41',[41],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Documento contendo, obrigatoriamente, a descrição detalhada do contrato de suporte ofertado e licenças fornecidas em atendimento ao objeto da licitação. É facultada ao BNDES a instauração de diligência destinada a esclarecer ou a confirmar a veracidade das informações prestadas pela LICITANTE constantes de sua Proposta de Preços e de eventuais documentos a ela anexados. 10. ATESTADO DE CAPACIDADE TÉCNICA O Licitante que ofertar a melhor proposta deverá apresentar Atestado(s) de Capacidade Técnica fornecido(s) por pessoa jurídica de direito público ou privado, que comprove(m) que o referido Licitante executou ou executa, sem ressalvas quanto à qualidade, serviços pertinentes e compatíveis em características técnicas com o objeto do Edital. Para fins de aferição de pertinência e compatibilidade, o(s) atestado(s) apresentado(s) deverá(ão) mencionar: Serviço de manutenção e suporte técnico para ambiente com, no mínimo, uma solução de firewall Fortinet instalado em cluster e uma solução de logs FortiAnalyzer instalada em cluster por, pelo menos, 12 (doze) meses; Em nenhum caso será aceito o somatório de atestados para o mesmo tipo de serviço. Cada atestado deverá conter as seguintes informações mínimas: CNPJ, nome comercial, endereço e telefone da sociedade atestante; Nome, cargo/função, endereço, telefone e e-mail do representante da sociedade atestante que vier a assinar o atestado; O período de execução do serviço; Descrição do objeto atestado, contendo dados que permitam a aferição de sua similaridade com o objeto licitado; Data da emissão do atestado; e Assinatura do representante da sociedade atestante. Cada atestado deve corresponder a um período de prestação do serviço não inferior a 1 (um) ano. 41').
annex_source_unit('doc_ocs_313_2024',1,'page_42',[42],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Poderá ser realizada diligência perante o atestante, visando obter esclarecimentos sobre o serviço prestado e/ou verificar a veracidade das informações prestadas. 11. PAGAMENTOS O valor referente às novas licenças poderá ser faturado após emissão do “Termo de Recebimento das Licenças”, conforme previsto no item 8.4. Serão observados os seguintes procedimentos e prazos relativos ao pagamento do serviço de suporte técnico mensal contratado: O Serviço de Suporte poderá ser faturado após cumprido o disposto no item 8. O valor correspondente ao serviço de suporte técnico, considerando os possíveis descontos previstos nos itens 7.10 e 7.11, será pago mensalmente, no mês subsequente ao que foi prestado, em até 10 (dez) dias úteis, após ateste do Gestor do CONTRATO na Nota Fiscal / Fatura do serviço, sendo o valor do primeiro e do último mês de prestação do serviço cobrado proporcionalmente ao tempo utilizado; A data base para o pagamento das faturas mensais será definida pelo BNDES, sendo os valores do primeiro e do último mês de prestação do serviço cobrados proporcionalmente ao tempo de prestação do serviço. No caso de faturas que cheguem ao BNDES vencidas ou com prazo de pagamento inferior a 10 (dez) dias úteis, ou, ainda, no caso de faturas contestadas pelo BNDES em que seja comprovada a correção dos valores, será facultado à CONTRATADA emitir novo documento de cobrança com nova data para pagamento, respeitando o prazo mínimo de 10 (dez) dias úteis entre a data do recebimento pelo BNDES e a nova data de pagamento ou, alternativamente, emitir documento que prorrogue a data de pagamento da fatura enviada. O Serviço de mentoria poderá ser faturado após a emissão do “Termo de Recebimento do Serviço de Mentoria”. A verificação dos valores da cobrança enviada pela CONTRATADA será realizada pelo Gestor do CONTRATO. 42').
annex_source_unit('doc_ocs_313_2024',1,'page_43',[43],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET 12. PENALIDADES Em caso de descumprimento parcial ou total do CONTRATO, a CONTRATADA ficará sujeita às seguintes penalidades: Advertência; Multa de até 10% (dez por cento) do valor global do CONTRATO, conforme previsão constante nos subitens 7.3 e 7.10; Multa de até 10% (dez por cento), apurada de acordo com a gravidade da infração, incidente sobre o valor global do CONTRATO, em razão do descumprimento de outras obrigações contratuais não abrangidas pelo subitem 12.1.2 destas Especificações Técnicas. Suspensão temporária de participação em licitação e impedimento de contratar com o BNDES, pelo prazo previsto legalmente, apurado de acordo com a gravidade da infração. O valor total das multas aplicadas não poderá exceder a 30% (trinta por cento) do valor global do CONTRATO. 13. GARANTIA CONTRATUAL A Contratada deverá prestar garantia contratual, no prazo de até 10 dias úteis após a convocação pelo Gestor do CONTRATO, prorrogáveis a critério do BNDES, no valor equivalente a 5% (cinco por cento) sobre o valor global do contrato, na modalidade que vier a escolher, dentre as previstas no artigo 70, § 1º da Lei nº 13.303/2016. 14. VIGÊNCIA CONTRATUAL Conforme previsto no art. 71 da Lei nº 13.303/2016, a vigência do CONTRATO será de 5 (cinco) anos contados a partir de 28/09/2024 ou da data de assinatura do CONTRATO, o que ocorrer por último. 43').
annex_source_unit('doc_ocs_313_2024',1,'page_44',[44],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET 15. REAJUSTE O Contrato poderá ser reajustado anualmente, no que tange aos serviços de suporte técnico e mentoria, como forma de compensação dos efeitos das variações dos custos, decorridos 12 (doze) meses a contar da data da apresentação da proposta, de acordo com o art. 3º da Lei nº 10.192, de 14 de fevereiro de 2001, ou a contar do fato gerador anterior. O reajuste do preço estará limitado ao Índice de Custo de Tecnologia da Informação - ICTI, divulgado pelo Instituto de Pesquisa Econômica Aplicada – IPEA, ou outro índice que vier a substituí-lo, na forma prevista no CONTRATO. 16. OBRIGAÇÕES DA CONTRATADA Fornecer todas as informações necessárias para a utilização do serviço contratado pelo BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). Manter, durante toda a vigência do CONTRATO, o escalation list, para o serviço de suporte, atualizado até o nível de direção da empresa (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). Informar e manter atualizados o CPF e nome completo do preposto da CONTRATADA perante o BNDES (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). O preposto deverá comparecer ao BNDES para reuniões presenciais sempre que requerido pelo Gestor do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6). Assumir inteira responsabilidade técnica e administrativa em relação ao objeto contratado, não podendo, sob qualquer hipótese, transferir a outras empresas a responsabilidade por problemas na prestação dos serviços; Manter sigilo relativamente ao objeto contratado, bem como sobre dados, documentos, especificações técnicas ou comerciais, não tornadas públicas pelo BNDES, de que venha a ter conhecimento em virtude da contratação, bem como a respeito da execução e resultados obtidos na prestação de serviços, inclusive após o término do prazo de vigência do CONTRATO, sendo vedada a divulgação dos referidos resultados a terceiros em geral, e em especial a quaisquer meios de comunicação públicos e/ou privados; 44').
annex_source_unit('doc_ocs_313_2024',1,'page_45',[45],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET Apresentar, quando da assinatura do CONTRATO, Termo de Confidencialidade – Modelo A (Representante), conforme minuta constante do Edital, assinado por seus representantes legais; Adotar medidas de segurança adequadas, no âmbito das atividades sob seu controle, para a manutenção do sigilo referido no subitem anterior; Não efetuar a compilação reversa, montagem reversa ou engenharia reversa de qualquer programa aplicativo do BNDES ou de terceiros a que venha ter acesso por força do serviço; Devolver, impreterivelmente, ao término do CONTRATO, ou a qualquer tempo a pedido do BNDES, todos os documentos que o BNDES tenha lhe fornecido; Indicar seus dados de endereço, telefone e endereço de correio eletrônico, mantendo-os atualizados perante o BNDES durante toda a vigência do CONTRATO (chamado com Prioridade Baixa, conforme a tabela do subitem 7.6); Notificar ao BNDES, por escrito, quaisquer fatos que possam pôr em risco a execução do presente objeto. Além das obrigações usualmente aplicadas à CONTRATADA, permitir ao Banco Central do Brasil acesso a termos firmados, documentos e informações atinentes aos serviços prestados, bem como às suas dependências, nos termos do § 1º do artigo 33 da Resolução CMN nº 4.557/2017. 17. VALOR ESTIMADO DA CONTRATAÇÃO O valor global máximo estimado para a contratação referente ao certame licitatório ora proposto é de R$ 2.323.619,54 (dois milhões, trezentos e vinte e três mil, seiscentos e dezenove reais e cinquenta e quatro centavos), conforme detalhado no Anexo III – Pesquisa de Preços, sendo: Até R$ 2.053.854,00 (dois milhões, cinquenta e três mil e oitocentos e cinquenta e quatro reais) referentes ao serviço de suporte técnico e atualização; Até R$ 257.825,54 (duzentos e cinquenta e sete mil, oitocentos e vinte e cinco reais e cinquenta e quatro centavos), referentes à aquisição de 8 (oito) licenças para novos firewalls e 2 (duas) licenças para expansão da capacidade de log; e Até R$ 11.940,00 (onze mil, novecentos e quarenta reais) referentes ao serviço de mentoria de atualização tecnológica, com pagamento sob demanda. 45').
annex_document_status('contrato_ocs_313_2024',2,'executed_contract_annex').
annex_source_unit('doc_ocs_313_2024',2,'page_46',[46],'Classificação: Documento Controlado – Lei nº 13.303/2016 Prazo da Restrição: Até a data de publicação do Edital. Restrição de Acesso: Empresas do Sistema BNDES. Unidade gestora: ATI/DESET ANEXO II – PROPOSTA 46').
annex_source_unit('doc_ocs_313_2024',2,'page_47',[47],'a0 BANCO NACIONAL DE DESENVOLVIMENTO ECONEMICO E SOCIAL~ BNDES COMISSAO PERMANENTE DE LICITAGAO A/C SENHOR PREGOEIRO E EQUIPE DE APOIO AVENIDA REPUBLICA DO CHILE 100 — CENTRO CEP: 20031-917 RIO DE JANEIRO/RI ESTABELECIMENTOS VINCULADOS A EXECUCKO CONTRATUAL (MATRIZ/FILIAL}: REFERENCIA: PREGAO ELETRONICO N® 018/2024 DESCRIGAO DOOBIETOOFERTADO: —_Contrataco de servigos de suporte téenico esp. “Fortinet”, jé existente no BNDES, em conjunto com a aquisiglo de licencas adicionais para aprimoramento da infraestrutura atual de seguranca do BNDES e servico de mentoria sob demanda, na modalidade Pregio Eletrénico, por menor prego global, e modo de disputa aberto e fechado, conforme as especificagées deste Edltal e de seus Anexos. ROPOSTADE PRECOS Part Number Valor Valor tam Serv da Supors pars 6O meses 7 '' - wastees SKU % Unitario Total ‘A-Servigo de suporte técnico para os appliances FC-10-FVM16-108-02-DD 2 | RS217.542,00 | R$.435.084,00 1 | Forgatevmis HA, de acordocom o em 4 destas EspecificacSes Técnicas FC-10-FVM16-248-02-DD 2 RS 217.542,00 RS 435.084,00 B -Servico de suporte técnico para os appliances| _ FC-10-FGBVM-108-02-0D 2 | R$52.650,00 | R$ 105.300,00 2 |" FortestevMoev Ha, de acordo como tem 4 FC-10-FG8VM-248-02-DD 2 R$ 52.650,00 R$ 105.300,00 C- Servico de suporte técnico para os appliances FC-10-FVM02-108-02-DD 1 R$ 49.587,00 RS 49.587,00 2 | FontiatevMoa, de acordo como tam 4 destas fspecfcacbes Tcrcas FC-10-FVM02-248-02-DD a R$ 49.587,00 R$ 49.587,00 D-Servigo de suporte técnico para os appliances| _£C-10.FG1VM-108.02-DD 6 | RS7.381,00 R$ 44.286,00 4. | ForigatevMOnv Ha, de acord como em 4 stesas Enea Tesncas reaoreamassozo0 | 6 | _né7aei00 | _neaaze600 Servi de suporte técnico para os appliances | FC-10-FVMo1-108-02-00 3 | n$20.852,00 | s62.556,00 5 |" Fortdatevot HA, de acordo com oem estes species Tenis FC-10-FVM01-248-02-DD 3 R$ 20.852,00 R$ 62.556,00 F - Servigo de suporte técnico para os appliances 6 [Fortinaler HA de acordo com oem.das! sex soivovm24eaz.00 | 2 | né31995000 | Ré639:90000 G - Servico de suporte técnico para os appliances 7 |FortiManager HA, de acordo com o jtem 4destas|__ FC1-10-M3004-248-02-60 2 | R$10.164,00 R$ 20.328,00 ‘Ti Valor Global do Servigo de Suporte para 60 meses RS 2.053.854,00 SETOR BANCARIO SUL - QUADRA 2 - EDIFICIO JOAO CARLOS SAAD - 8° ANDAR - CEP 70.070-120 - ASA SUL- BRASILIA/DF www.net.com.br').
annex_source_unit('doc_ocs_313_2024',2,'page_48',[48],'H—Fornecimento de licencas para atualizago do {1xFAZ-VM-GB25 2 | R$31.600,00 RS 63.200,00 FortiAnalyzer HA de 3 GB/Dia para 30 GB/Dia ou 8 mats, de acordo com item 6 destas EspecificacBes 2xFAZ-VM-GB1. 2 | R$11.000,00 RS 22.000,00 |1—Fornecimento de licencas para cluster 9 | FortiGate-VM01-V HA, de acordo com item 6 FG-VMO1V 6 | R$8.200,00 RS .49.200,00 destas Especficagbes Técnicas J—Fornecimento de licencas para cluster 10 | FortiGate-VMO8-V HA, de acordo com item 6 FG-vMogv 2 | R$49.773,00 RS 99.546,00 destas EspecificacSes Técnicas ‘T2= Valor Global do Fornecimento de licencas RS 233,946,00 J—Servigo de mentoria com carga hordria de 21 11. | horas, sob demanda, conforme item 5 destas Net 2 | R§s.100,00 R$ 10.200,00 = ses 3 - Valor Global do Servigo de Mentoria/Treinamento RS 10.200,00 ‘TF~Valor Global da Proposta (Ti +12 +3) 2.298.000,00 Valor total da proposta: R$ 2.298.000,00 (Dois milhdes, duzentos e noventa e oito mil reais.) 1 CONDICGES DA PROPOSTA 1.1. Aempresa NCT INFORMATICA LTDA declara ter ciéncia e aceitar todas as exigénclas do Edital do Prego em referéncia, bem como todas as condides de execucSo do objeto, propondo sua execucdo pelo valor global de R$ 2.298.000,00 (Dois milhdes, duzentos e noventa e oito mil reais.), observados 0s valores unitérios cotados na planilha acima. 1.2. _Declara ainda, conforme disposto no Anexo | da Instruc3o Normativa SGD/ME n® 01/2019, baseada no Acdrdo n® 2.569/2018 do Plenério do TCU, a no ocorréncia de registro de oportunidade, em atenco 8 garantia dos principios da isonomia e da selego da proposta mais vantajosa 1.3. _Declara que no valor proposto inclul todas as despesas e custos, tals como: custos diretos e indiretos, tributos incidentes, insumos necessérlos 4 execugSo do contrato, materials, servigos, transporte, frete, lucro e outros necessérios ao cumprimento integral do objeto desta lcitago, sendo que valor informado jé inclul todos os custos Inerentes & prestagSo dos servigos listados. 1.4, Esta proposta é valida por 60 (sessenta) dias, a contar da data de sua apresentacio; 1.5. _Declaramos de que cumpriremos todos os prazos estabelecidos no Termo de Referéncia e seus Anexos e que cumpre todas as cexigéncias técnicas e legais descritas neste Termo; 1.6. Entrega e pagamento conforme item 8. “PRAZOS E CONDICGES DE ENTREGA E RECEBIMENTO” do Edital de Prego Eletrdnico N° 018/2024; 1.7. Nao se enquadra em nenhuma das restriges previstas no item 2.3 e subitens deste edital; 1.8. ANCT Informatica declara ter ciéncia e aceita todas as exig&ncias do Edital do Prego em referéncia, bem como todas as condigées de execucio do objeto; SETOR BANCARIO SUL - QUADRA 2 - EDIFICIO JOAO CARLOS SAAD - 8° ANDAR - CEP 70.070-120 - ASA SUL- BRASILIA/DF www.net.com.br').
annex_source_unit('doc_ocs_313_2024',2,'page_49',[49],'1.9. _Declaramos que atendemos a0s requisitos de habilitaco, e responderemos pela veracidade das informagGes prestadas, na forma da {ei (art. 63,1, da Lei n® 14.133/2021). 1.10. Declaramos para os devidos fins, que a lictante no se enquadra no disposto no art. 93 da Lei n® 8.213, de 24 de julho de 1991, sem direito do beneficio previsto no art. 60, § 12, da Lei n® 14.133/2021. 1.11. Declaramos que no estamos sob pena de interdico de direitos previstos na Lei .605, de 12.02.98 (Lei de Crimes Ambientais), € quea Fortinet esté de acordo com a E.U Directive on Restriction of Hazardous Substances (RoHS) e E.U. Waste Electrical and Electronic Equipment (WEEE), disponivel em https://www._fortinet.com/corporate/about-us/corporate-social-responsibility html. 1.12. Declaramos que a Fortinet trabalha com sistema de assist€ncia técnica autorizada e a garantla e o suporte para todos os equipamentos contemplam ° FORTICARE, detalhes disponivels em https://www.fortinet.com/content/dam/fortinet/assets/brochures/FortiCare-Services.pdf e https://www. fortinet.com/br/support.html em que se destacam as melhores priticas do fabricante; 1.12.1, Declaramos que somos revenda Fortinet, e que estamos habilitados a comercializar, instalar e prestar servicos de garantia a seus produtos conforme carta do fabricant 1.12.2. Declaramos que contamos com técnicos certificados na solugo e instrutores qualificados e que somos centro de treinamento autorizado pelo fabricante. 2. DADOS DA NOSSA EMPRESA SAO: 2.1, Raz Social da Empresa: NCT INFORMATICA LTDA; 22. CNP)/N®.:08.017.428/0001-35; 23. InserigSo Estadual/Distrital 07.398.916/001-52; 2.4. Inscrigo Municipal: No ze Aplica; 25. Endereco: SBS - Quadra 02, Lote 03, Bloco Q, 8° Andar, Sala 801 - Centro Empresarial Joo Carlos Saad, Brasilia/DF - CEP: 70070- 120. E-mail: comercial@net.com.br; contratos@net.com.br; 2.6. _Telefone: (61) 3201-0000, Celular: N/A; 27. Sanco QED: Acéncia QUIEB Conta Corrente (> 28. INscRAoNosiMPLes 2.9. Representante da Empresa para assinaro contrato (ED 2.10. Cargo: Diretora Executiva FC i. <7 211. ol 2.12. E-mail para envio de documentos e contrato: comercial@nct.com.br; contratos@net.com.br; Brasilia/DF, 04 de setembro de 2024. \\ssinado de forma fiital por CRYSTINE JRANHEZON )DRIGUES dos: 2024.09.08 5:37:04-0300 CRYSTINE JORANHEZON RODRIGUES Pr Diretora Comercl NCT INFORMATICA LTDA SETOR BANCARIO SUL - QUADRA 2 - EDIFICIO JOAO CARLOS SAAD - 8° ANDAR - CEP 70.070-120 - ASA SUL- BRASILIA/DF www.net.com.br').
annex_document_status('contrato_ocs_313_2024',3,'executed_contract_annex').
annex_source_unit('doc_ocs_313_2024',3,'page_50',[50],'ANEXO III - MATRIZ DE RISCOS Categoria do ones ant Medidas Alocacao . Descri: n: ni ery . Risco escrigao omega Mitigadoras do Risco Atraso na troca Atraso na | de tia 7 . Diligéncia_na execuciio do | equipamentos ~ | Contratada na objeto. contratual | e degradacio ta Contratada =" | execugao por culpa da | na__prestacdo contratual Contratada. de servico de . tecnologia. Fatos retardadores " Atraso na troca ou impeditivos da de execugao do . Contratoproprios | CAMPAMENLOS |b aneiamento rato” prop e degradacao Jame Contratada do risco ordinario 20 | empresarial. a na prestacao da atividade ; de servico de empresarial ou da ‘ i tecnologia. execucao. Atraso na troca | Cumprimento Atraso na | de pelo BNDES. execuciio do | equipamentos | das atividades Risco objeto contratual | e degradacao | necessdrias a | BNDES Atinente Ao | por culpa do | na__prestacdo | regular Tempo da | BNDES de servico de | execugao Execugao tecnologia. contratual. Fatos retardadores ou impeditivos da execucaio do Contrato que nao estejam na sua dlea ordinaria, tais como fatos do principe, caso | Aumento do fortuito ou de | custo do | Revisao de fe . BNDES orca maior, bem | produto e/ou | preco. como o | do servico. retardamento determinado pelo BNDES, que comprovadamente repercuta no preco contratado, observada a 50').
annex_source_unit('doc_ocs_313_2024',3,'page_51',[51],'disciplina Risco. Atividade Empresarial da contratual. Alteracao de enquadramento tributario, em razao do resultado ou de mudanga da atividade Aumento ou diminuigao do Planejamento empresarial, bem | 1.4 da | tributario. Contratada como por erro da Cc d . Contratada na ontratada. avalia¢ao da hipotese de incidéncia tributaria. Aumento do Instrumentos Variagao da taxa | custo do financeiros ~ de cambio produto e/ou de wes? Contratada do servico. thea! 3). Elevagao dos custos operacionais para o desenvolvimento da atividade empresarial — em execugao do | custo do | Reajuste anual BNDES - produto e/ou | de prego. objeto em a ._ | do servico. particular, tais como aumento de preco de insumos, prestadores de servico e mao de obra. Elevagao dos custos operacionais definidos na linha | Aumento do | Planejamento | Contratada anterior, quando | custo do | empresarial. superior ao indice | produto e/ou de reajuste | do servico. previsto na Clausula de 51').
annex_source_unit('doc_ocs_313_2024',3,'page_52',[52],'Equilibrio Econémico- Financeiro do Contrato. Responsabilizacao do BNDES por verbas trabalhistas Geragao de custos trabalhistas e/ou previdenciarios Ressarcimento, pela Contratada, ou retencdo de Riscos e previdencidrias agamento e . P S| para o BNDES, | P28 . Trabalhista e | dos _ profissionais - compensagao, Contratada A Aaa além de Previdencidrio | da Contratada . com valores a eventuais . alocados na P esta devidos, ~ honorarios . execucao do a da quantia advocaticios, 4 objeto contratual. despendida multas e verbas =? | pelo BNDES. sucumbenciais. ae Ressarcimento, Responsabilizagao ela do BNDES por Pp . Contratada, recolhimento ~ ‘ ou retengao de indevido em valor ahi . i" Débito ou pagamento e Risco, menor ou maior adi ~ Tenis crédito compensagao Tributario que o necessario, a " x tributario com valores a Contratada e Fiscal (nao ou ainda de x i" ares n ou fiscal (nao esta devidos, tributario). auséncia de a tributario). da recolhimento, quando devido, sem que haja culpa do BNDES. quantia despendida pelo BNDES. 52').
annex_document_status('contrato_ocs_313_2024',4,'signed_representative_term_as_indicated_in_pdf').
annex_source_unit('doc_ocs_313_2024',4,'page_53',[53],'ANEXO IV – TERMO DE CONFIDENCIALIDADE NCT INFORMÁTICA LTDA, por intermédio de seu representante legal, doravante designado simplesmente RESPONSÁVEL, se compromete, por intermédio do presente TERMO DE CONFIDENCIALIDADE E TRATAMENTO DE DADOS PESSOAIS, a tratar adequadamente os dados pessoais e a não divulgar sem autorização quaisquer informações de propriedade do Banco Nacional de Desenvolvimento Econômico e Social - BNDES e de suas Subsidiárias BNDES Participações S.A. - BNDESPAR e Agência Especial de Financiamento Industrial S.A. FINAME, doravante simplesmente designados como EMPRESAS DO SISTEMA BNDES, em conformidade com as seguintes cláusulas e condições: CLÁUSULA PRIMEIRA O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 313/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido. CLÁUSULA SEGUNDA As informações a serem tratadas confidencialmente são aquelas assim consideradas no âmbito das EMPRESAS DO SISTEMA BNDES e que, por sua natureza, não são ou não deveriam ser de conhecimento de terceiros, tais como: I. Listagens e documentações com informações sigilosas ou confidenciais a que venha a ter acesso; II. Documentos relativos a estratégias econômicas, financeiras, de investimentos, de captações de recursos, de marketing, de clientes e respectivas informações, armazenadas sob qualquer forma, inclusive informatizadas; 53').
annex_source_unit('doc_ocs_313_2024',4,'page_54',[54],'III. Metodologias e ferramentas de desenvolvimento de produtos e serviços elaborados pelas EMPRESAS DO SISTEMA BNDES ou por terceiros para as EMPRESAS DO SISTEMA BNDES; IV. Valores e informações de natureza operacional, financeira, administrativa, contábil e jurídica; V. Documentos e informações utilizados na execução dos serviços do contrato OCS nº 313/2024. CLÁUSULA TERCEIRA O RESPONSÁVEL reconhece que as referências dos incisos I a V da Cláusula Segunda deste Termo são meramente exemplificativas, e que outras hipóteses de confidencialidade que já existam ou venham ser como tal definidas no futuro devem ser mantidas sob sigilo. Parágrafo Único Em caso de dúvida acerca da natureza confidencial de determinada informação, o RESPONSÁVEL deverá mantê-la sob sigilo até que venha a ser autorizado expressamente pelo representante legal das EMPRESAS DO SISTEMA BNDES, signatário do Contrato OCS nº 313/2024, a tratá-la diferentemente. Em hipótese alguma a ausência de manifestação expressa das EMPRESAS DO SISTEMA BNDES poderá ser interpretada como liberação de qualquer dos compromissos ora assumidos. CLÁUSULA QUARTA O RESPONSÁVEL recolherá, ao término do Contrato OCS nº 313/2024, para imediata devolução às EMPRESAS DO SISTEMA BNDES, todo e qualquer material de propriedade deste, inclusive notas pessoais envolvendo matéria sigilosa a este relacionada, dados pessoais, registro de documentos de qualquer natureza que tenham sido criados, usados ou mantidos sob seu controle ou posse seja de seus empregados, prepostos, prestadores de serviço seja de fornecedores, com vínculo empregatício ou eventual com o RESPONSÁVEL, assumindo o compromisso de não utilizar qualquer informação sigilosa ou confidencial, dado pessoal a que teve acesso enquanto contratado pelas EMPRESAS DO SISTEMA BNDES. 54').
annex_source_unit('doc_ocs_313_2024',4,'page_55',[55],'Parágrafo Único O RESPONSÁVEL determinará a todos os seus empregados, prepostos e prestadores de serviço que estejam, direta ou indiretamente, envolvidos com a prestação de serviços objeto do Contrato OCS nº 313/2024, a observância do presente Termo, adotando todas as precauções e medidas para que as obrigações oriundas do presente instrumento sejam efetivamente observadas. CLÁUSULA QUINTA O RESPONSÁVEL obriga-se a informar imediatamente às EMPRESAS DO SISTEMA BNDES qualquer violação das regras de sigilo ora estabelecidas que tenha ocorrido por sua ação ou omissão, independentemente da existência de dolo, bem como de seus empregados, prepostos e prestadores de serviço. CLÁUSULA SEXTA O RESPONSÁVEL obriga-se a tratar os dados pessoais que tiver acesso em razão de seu relacionamento com as EMPRESAS DO SISTEMA BNDES unicamente para as finalidades informadas e/ou autorizadas e se o tratamento fundamentar-se em uma das situações previstas no art. 7º ou 11 da LGPD, observando a Política Corporativa de Proteção de Dados Pessoais do Sistema BNDES (PCPD) e a Politica Corporativa de Segurança da Informação do Sistema BNDES (PCSI), ambas das EMPRESAS DO SISTEMA BNDES, bem como o seguinte: a) Os dados pessoais sensíveis só poderão ser compartilhados com terceiros nas hipóteses previstas na legislação de proteção de dados pessoais, quando houver, por exemplo, o consentimento específico do titular de dados pessoais, quando necessário ao cumprimento de obrigação legal ou regulatória, à execução de política pública, ao exercício regular de direito e para garantia da prevenção à fraude e da segurança do titular de dados pessoais. a.1) São entendidos como dados pessoais sensíveis, nos termos do inciso III do artigo 7º da LGPD, os dados pessoais sobre origem racial ou étnica, convicção religiosa, opinião política, filiação a sindicato ou a organização de caráter religioso, filosófico ou político, dado referente à saúde ou à vida sexual, dado genético ou biométrico; e 55').
annex_source_unit('doc_ocs_313_2024',4,'page_56',[56],'b) O RESPONSÁVEL deve comunicar, sem prejuízo de tomar outras medidas indicadas na PCSI, prontamente, sobre qualquer incidente com dados pessoais, aos quais teve acesso em razão da assinatura deste Termo, inclusive sobre o vazamento de dados pessoais. CLÁUSULA SÉTIMA O descumprimento de quaisquer das cláusulas do presente Termo acarretará responsabilização civil e criminal dos que, comprovadamente, estiverem envolvidos no descumprimento ou violação, bem como do RESPONSÁVEL, no que for cabível. CLÁUSULA OITAVA As obrigações a que alude este instrumento perdurarão inclusive após a cessação do vínculo contratual entre o RESPONSÁVEL e as EMPRESAS DO SISTEMA BNDES e abrangem as informações presentes e futuras. CLÁUSULA NONA O RESPONSÁVEL se compromete no âmbito do Contrato objeto do presente Termo, a apresentar às EMPRESAS DO BNDES declaração individual de adesão e aceitação das cláusulas do Termo de Confidencialidade para Profissionais Terceirizados, de cada integrante ou participante da equipe que prestar ou vier a prestar os serviços especificados no Contrato OCS nº 313/2024. DE ACORDO, RESPONSÁVEL 56').
annex_source_unit('doc_ocs_313_2024',4,'clausula_primeira',[53],'O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 313/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
annex_documentary_assertion('contrato_ocs_313_2024',4,'clausula_primeira','c313_2024_provider','acknowledges_contact_with_bndes_system_private_information').
contract_clause('contrato_ocs_313_2024','c313_2024_norm_0017','ANEXO IV / CLÁUSULA PRIMEIRA','O RESPONSÁVEL reconhece que, em razão da sua prestação de serviços às EMPRESAS DO SISTEMA BNDES – Contrato OCS nº 313/2024, estabelece contato com informações privadas das EMPRESAS DO SISTEMA BNDES, que podem e devem ser conceituadas como segredo de indústria ou de negócio. Estas informações devem ser tratadas confidencialmente sob qualquer condição e não podem ser divulgadas a terceiros não autorizados, aí se incluindo os próprios empregados das EMPRESAS DO SISTEMA BNDES e do RESPONSÁVEL, sem a expressa e escrita autorização do representante legal signatário do Contrato ora referido.').
clause_of('c313_2024_norm_0017','contrato_ocs_313_2024').
annex_provenance('c313_2024_norm_0017','doc_ocs_313_2024',4,'clausula_primeira',[53]).
action_type('maintain_confidentiality_of_private_bndes_system_information').
action_label('maintain_confidentiality_of_private_bndes_system_information','maintain confidentiality of private bndes system information').
annex_legal_relation('c313_2024_norm_0017','duty_to_act','c313_2024_provider','maintain_confidentiality_of_private_bndes_system_information','none','general').
annex_action_target('c313_2024_norm_0017','maintain_confidentiality_of_private_bndes_system_information','bndes_system_private_information').
legal_relation_instance('c313_2024_norm_0017','duty_to_act','c313_2024_provider','maintain_confidentiality_of_private_bndes_system_information').
instance_of('c313_2024_lm_0017','duty_to_act').
instance_of('c313_2024_lm_0017','hsp_burden_or_lack').
legal_moment_source('c313_2024_lm_0017','c313_2024_norm_0017').
legal_moment_bearer('c313_2024_lm_0017','c313_2024_provider').
legal_moment_action('c313_2024_lm_0017','maintain_confidentiality_of_private_bndes_system_information').
legal_moment_condition('c313_2024_lm_0017','none').
legal_moment_part_of_agreement('c313_2024_lm_0017','contrato_ocs_313_2024').
